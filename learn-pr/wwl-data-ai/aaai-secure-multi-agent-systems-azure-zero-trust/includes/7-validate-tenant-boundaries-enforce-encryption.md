::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7f587121-fe3d-48d9-9e8b-c9b86940e4cc]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Azure Key Vault customer-managed keys and Microsoft Sentinel complement application tenant authorization with encryption controls and monitoring. They don't replace correct application authorization. In this unit, you implement boundary validation, configure account-level customer-managed encryption, and monitor for cross-tenant access attempts.

## Validate tenant boundaries at every API boundary

Every inter-agent API call must validate that the tenant context in the request matches the tenant context in the operation. Agent A serving Customer X should never make a request on behalf of Customer Y—even accidentally.

The following decorator illustrates validation for synchronous methods. Register it on the protected operation and keep the repository's authorized partition scoping from the preceding unit:

```python
# agents/shared/tenant_validation.py
from functools import wraps
import logging
from fastapi import HTTPException
from agents.shared.tenant_context import current_tenant

logger = logging.getLogger("agents.tenant_validation")

def require_tenant_match(extract_tenant_from_args):
    """
    Decorator that validates tenant ID in operation matches current tenant context.
    
    Args:
        extract_tenant_from_args: Function that extracts tenant ID from operation arguments
    """
    def decorator(func):
        @wraps(func)
        def wrapper(*args, **kwargs):
            # Get current tenant from request context
            request_tenant = current_tenant.get()
            if not request_tenant:
                logger.warning("Tenant context missing at protected operation")
                raise HTTPException(status_code=403, detail="No tenant context")
            
            # Extract tenant from operation arguments
            operation_tenant = extract_tenant_from_args(*args, **kwargs)
            
            # Validate match
            if request_tenant != operation_tenant:
                logger.error(
                    "TenantBoundaryViolation",
                    extra={
                        "EventType": "TenantBoundaryViolation",
                        "SourceTenantId": request_tenant,
                        "TargetTenantId": operation_tenant,
                        "AgentName": type(args[0]).__name__,
                    },
                )
                raise HTTPException(status_code=403, detail="Cross-tenant access denied")
            
            return func(*args, **kwargs)
        return wrapper
    return decorator

# Usage in agent endpoint
class OrchestatorAgent:
    
    @require_tenant_match(lambda self, review_id, **kw: self._extract_tenant_from_review_id(review_id))
    def get_review_result(self, review_id: str):
        """Retrieve review result with tenant boundary validation."""
        
        # Repository still scopes the read to the authorized customer partition.
        return self.repository.get_review(review_id)
    
    def _extract_tenant_from_review_id(self, review_id: str) -> str:
        """Parse tenant ID from review ID format tenant_timestamp_uuid."""
        return review_id.split("_")[0]
```

In this example, a missing context raises HTTP 403; a mismatched tenant raises HTTP 403 and emits a security log only when the protected method runs. It doesn't intercept unprotected routes or direct database calls. The `tenant_timestamp_uuid` identifier format is a local convention, not an Azure standard, and assumes tenant IDs contain no underscores. Never treat a caller-controlled identifier prefix as proof of ownership: preserve tenant-scoped repository access or check an authoritative ownership record.

## Use customer-managed encryption keys for maximum isolation

For customers requiring independent key control, use a separate Cosmos DB account per customer with its own CMK in Azure Key Vault. Cosmos DB CMK configuration is account-level, not a different key for each logical partition. The service uses the authorized key to protect account encryption keys; data access authorization remains separate. Staff or agents with data-plane access can still read data while the account has key access.

For a same-directory example, first prepare a supported Key Vault key with the required soft-delete, purge-protection, and network settings. Create a user-assigned managed identity and authorize it before creating the Cosmos DB account. The caller needs permission to create the identity and role assignment. Allow time for permission propagation:

```azurecli
az identity create \
  --name fabrikam-cosmos-customer-a \
  --resource-group fabrikam-production

identityId=$(az identity show \
  --name fabrikam-cosmos-customer-a \
  --resource-group fabrikam-production --query id -o tsv)
principalId=$(az identity show \
  --name fabrikam-cosmos-customer-a \
  --resource-group fabrikam-production --query principalId -o tsv)
vaultId=$(az keyvault show --name customer-a-kv --query id -o tsv)

# Assumes the vault uses Azure RBAC authorization
az role assignment create \
  --assignee-object-id "$principalId" \
  --assignee-principal-type ServicePrincipal \
  --role "Key Vault Crypto Service Encryption User" \
  --scope "$vaultId"

az cosmosdb create \
  --name fabrikam-reviews-customer-a \
  --resource-group fabrikam-production \
  --key-uri https://customer-a-kv.vault.azure.net/keys/cosmos-encryption-key \
  --assign-identity "$identityId" \
  --default-identity "UserAssignedIdentity=$identityId"
```

This sequence avoids trying to authorize a system-assigned identity that doesn't exist until after account creation. A key in another Entra directory requires the separately documented cross-tenant setup, not just this command sequence. See [configure Cosmos DB customer-managed keys](/azure/cosmos-db/how-to-setup-customer-managed-keys).

Revoking key access can make the account unavailable, subject to service-specific detection and caching. It isn't an immediate per-request authorization check or proof that all copies have been erased. Validate revocation, recovery, and customer deletion requirements separately.

## Monitor and alert on cross-tenant access attempts

Despite all defensive controls, monitor for cross-tenant access attempts as indicators of compromise or bugs. Log every operation that fails tenant boundary validation and aggregate patterns.

Configure application logging to export the validation events to your Microsoft Sentinel workspace. The following query assumes a custom `FabrikamAgentLogs_CL` table and ingestion mapping for `EventType`, `SourceTenantId`, `TargetTenantId`, `AgentName`, and `TimeGenerated`; these aren't built-in Sentinel fields for Python logs. The hourly threshold is illustrative, not a validated diagnostic cutoff:

```kusto
// Sentinel KQL query: Detect cross-tenant access patterns
FabrikamAgentLogs_CL
| where EventType == "TenantBoundaryViolation"
| summarize AttemptCount=count(), DistinctTargetTenants=dcount(TargetTenantId) by RequestTenant=SourceTenantId, AgentName, bin(TimeGenerated, 1h)
| where AttemptCount > 10  // Tune using baseline volume and investigation results
| project TimeGenerated, RequestTenant, AgentName, AttemptCount, DistinctTargetTenants
```

Generate alerts when:

- A single tenant generates many cross-tenant access attempts (possible compromise)
- A single agent generates violations for many different tenants (possible code bug)
- Violations spike suddenly (possible attack or deployment regression)

Assign severity and response targets using exposure, frequency, affected tenants, and investigation findings. Suspected active data leakage warrants urgent escalation, while an isolated denied request might need a different response. The query alone doesn't establish incident severity.

With tenant context propagation, data layer isolation, boundary validation, customer-managed encryption, and monitoring in place, you establish comprehensive multitenant isolation. The final security layer is configuring compliance controls that map regulatory requirements to agent behaviors.

## Key takeaways

- **API boundary validation** must be applied to every protected endpoint, returning HTTP 403 for missing or mismatched tenant context; it doesn't automatically intercept other code paths.
- **Customer-managed encryption keys (CMK)** give customers independent key control when backed by separate accounts and keys; they don't replace data-plane authorization or guarantee immediate erasure.
- **Cross-tenant monitoring** uses Azure Monitor alerts to detect and respond to anomalous access patterns that could indicate data leakage or compromised credentials.

::: zone-end
