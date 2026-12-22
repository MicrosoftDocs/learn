::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=07550efd-76b6-418b-bc24-06bcc471130a]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Azure Cosmos DB partition keys group data into logical partitions; they aren't physical tenant security boundaries. Shared agents must authorize the customer context and scope every data operation explicitly. In this unit, you propagate validated tenant context and enforce isolation in the application's data access layer.

| Isolation Model | Security Level | Cost Efficiency | Update Complexity |
|-----------------|----------------|----------------|-------------------|
| Per-tenant agents | Stronger deployment separation; depends on dedicated resources at each tier | Low (duplicate deployments) | High (coordinate N deployments) |
| Shared agents + logical isolation | High (requires rigorous implementation) | High (shared infrastructure) | Low (single deployment) |
| Hybrid (shared generic + per-tenant sensitive) | High (isolation where it matters most) | Medium (selective duplication) | Medium (partial coordination) |

## Select tenant isolation architecture for your threat model

Three isolation models offer different trade-offs between security, cost, and operational complexity.

**Per-tenant agents** deploy separate agent instances for each customer. For example, Fabrikam can place each customer's orchestrator in a separate Container Apps environment. This doesn't automatically dedicate physical hosts, storage, network paths, or downstream services. Choose and verify isolation separately at each tier, including identities, network connectivity, databases, and keys. Shared dependencies can still allow cross-tenant impact. Duplicate deployments increase cost, and updating 50 customers requires coordinating 50 deployments.

**Shared agents with logical isolation** run one set of agents that serve all customers. All tenants' requests flow through the same orchestrator instance. Security depends entirely on correct implementation of tenant context validation: the code must verify that every data access belongs to the requesting tenant. This model is cost-efficient (one infrastructure deployment) and simplifies updates (one deployment update reaches all customers), but requires rigorous security engineering.

**Hybrid architectures** combine both approaches strategically. Generic operations—syntax analysis, style checking—run on shared agents because the risk of cross-tenant leakage is lower. Sensitive operations—accessing customer source code repositories, storing analysis results—use per-tenant agents or per-tenant resources. Fabrikam uses hybrid isolation: shared specialist agents for analysis, per-tenant storage accounts for customer code and reports.

Evaluate your threat model:

- If you handle highly regulated data (healthcare PHI, personal financial data), use per-tenant agents or hybrid with per-tenant storage for sensitive data
- If you handle less sensitive data and cost efficiency is critical, use shared agents with strict logical isolation
- If you have a small number of high-value customers, consider per-tenant infrastructure for premium isolation

## Propagate tenant context through every operation

In the shared agent model, every request carries a tenant identifier. All downstream operations—database queries, storage access, calls to other agents—must propagate this tenant context. Breaking the context chain creates cross-tenant leakage vulnerabilities.

Establish customer context from validated authentication and an authorization mapping. Entra's `tid` identifies the directory tenant, not necessarily a customer in your SaaS application. A custom `tenant_id` claim exists only if your issuer explicitly supplies it. Neither an unvalidated claim nor a caller-supplied header establishes customer authorization.

The following user-ingress example trusts one configured Entra directory and maps its validated `(tid, oid)` user identity to an authorized application customer. Replace the illustrative mapping with your server-controlled membership store. For several trusted directories, implement tenant-specific issuer validation and customer membership checks; don't disable issuer validation to accept arbitrary tenants.

```python
# agents/shared/tenant_context.py
from contextvars import ContextVar
from fastapi import Request, HTTPException
from starlette.responses import JSONResponse
import logging
import jwt
from jwt import PyJWKClient

logger = logging.getLogger("agents.tenant_context")
EXPECTED_DIRECTORY_ID = "<trusted-directory-id>"
EXPECTED_AUDIENCE = "<your-api-client-id>"
EXPECTED_ISSUER = f"https://login.microsoftonline.com/{EXPECTED_DIRECTORY_ID}/v2.0"
_jwks_client = PyJWKClient(
    f"https://login.microsoftonline.com/{EXPECTED_DIRECTORY_ID}/discovery/v2.0/keys",
    cache_keys=True,
)
AUTHORIZED_CUSTOMERS = {
    (EXPECTED_DIRECTORY_ID, "<authorized-user-object-id>"): "customer-a",
}
current_tenant: ContextVar[str | None] = ContextVar("current_tenant", default=None)

def extract_tenant_from_token(authorization_header: str) -> str:
    """Validate a v2 user access token and authorize its application customer."""
    if not authorization_header.startswith("Bearer "):
        raise HTTPException(status_code=401, detail="Missing authorization token")
    
    token = authorization_header.removeprefix("Bearer ").strip()
    if not token:
        raise HTTPException(status_code=401, detail="Missing authorization token")
    
    try:
        # Fetch the matching public key from Azure AD's JWKS endpoint.
        # Verifying the signature prevents forged tokens from injecting arbitrary tenant IDs.
        signing_key = _jwks_client.get_signing_key_from_jwt(token)
        
        # Verify signature, issuer, audience, and expiry before extracting any claims.
        decoded = jwt.decode(
            token,
            signing_key.key,
            algorithms=["RS256"],
            audience=EXPECTED_AUDIENCE,
            issuer=EXPECTED_ISSUER,
            options={"require": ["exp", "iss", "aud", "tid", "oid"]},
        )
    except jwt.InvalidTokenError as exc:
        logger.warning("Rejected invalid tenant-context token")
        raise HTTPException(status_code=401, detail="Invalid token") from exc
    except jwt.PyJWKClientError as exc:
        logger.error("Unable to resolve token signing key")
        raise HTTPException(status_code=503, detail="Token validation unavailable") from exc

    if decoded["tid"] != EXPECTED_DIRECTORY_ID:
        raise HTTPException(status_code=403, detail="Directory not authorized")
    if "access_as_user" not in decoded.get("scp", "").split():
        raise HTTPException(status_code=403, detail="Required delegated scope missing")
    customer_id = AUTHORIZED_CUSTOMERS.get((decoded["tid"], decoded["oid"]))
    if customer_id is None:
        raise HTTPException(status_code=403, detail="Customer access not authorized")
    return customer_id

class TenantContextMiddleware:
    """Middleware to extract and store tenant context for all requests."""
    
    def __init__(self, app):
        self.app = app
    
    async def __call__(self, scope, receive, send):
        if scope["type"] == "http":
            request = Request(scope, receive)
            try:
                tenant_id = extract_tenant_from_token(
                    request.headers.get("Authorization", "")
                )
            except HTTPException as exc:
                logger.warning("Tenant-context request denied: status %s", exc.status_code)
                response = JSONResponse(
                    status_code=exc.status_code,
                    content={"detail": exc.detail},
                )
                await response(scope, receive, send)
                return
            
            # Store in context-local variable
            token = current_tenant.set(tenant_id)
            
            try:
                await self.app(scope, receive, send)
            finally:
                current_tenant.reset(token)
        else:
            await self.app(scope, receive, send)

# Usage: Add to FastAPI app
from fastapi import FastAPI
app = FastAPI()
app.add_middleware(TenantContextMiddleware)
```

This sample assumes your API exposes and grants the delegated scope `access_as_user`. It establishes request-local context and restores it after the request, including failures. Across process boundaries, context variables don't propagate automatically: authenticate each agent caller, transmit customer context through a trusted channel, and authorize that caller for the customer at every handoff. Application-only agent calls need their own caller and customer authorization policy, not this user-token middleware.

## Enforce tenant isolation in data access operations

When agents query databases or storage, make the authorized customer context mandatory in the data access layer. Partitioning and query validation help enforce consistent scoping, but partition keys aren't a replacement for authorization. Use stronger resource separation when the threat model requires a database-enforced customer boundary.

For an existing Cosmos DB container partitioned on `/tenant_id`, use the application customer ID as the partition-key value:

```python
# agents/orchestrator/data_access.py
from azure.cosmos import CosmosClient
from azure.cosmos.exceptions import CosmosResourceNotFoundError
from agents.shared.tenant_context import current_tenant

class CodeReviewRepository:
    """Data access layer with tenant isolation."""
    
    def __init__(self, connection_string: str):
        client = CosmosClient.from_connection_string(connection_string)
        database = client.get_database_client("fabrikam-code-review")
        
        # Container partitioned by tenant_id
        self.container = database.get_container_client("reviews")
    
    def save_review(self, review_data: dict):
        """Save code review with automatic tenant scoping."""
        
        tenant_id = current_tenant.get()
        if not tenant_id:
            raise ValueError("No tenant context available")
        
        # Inject tenant_id into document
        document = {
            "id": review_data["review_id"],
            "tenant_id": tenant_id,  # Partition key
            "code_file": review_data["code_file"],
            "findings": review_data["findings"],
            "timestamp": review_data["timestamp"]
        }
        
        self.container.create_item(body=document)
    
    def get_review(self, review_id: str) -> dict | None:
        """Read the scoped item; return None only when it isn't found."""
        
        tenant_id = current_tenant.get()
        if not tenant_id:
            raise ValueError("No tenant context available")
        
        try:
            # Query scoped to tenant partition
            item = self.container.read_item(
                item=review_id,
                partition_key=tenant_id
            )
            return item
        except CosmosResourceNotFoundError:
            return None
    
    def list_reviews(self, limit: int = 100) -> list[dict]:
        """List code reviews for current tenant only."""
        
        tenant_id = current_tenant.get()
        if not tenant_id:
            raise ValueError("No tenant context available")
        
        # Query automatically scoped to tenant partition
        query = "SELECT * FROM c ORDER BY c.timestamp DESC OFFSET 0 LIMIT @limit"
        
        items = self.container.query_items(
            query=query,
            parameters=[{"name": "@limit", "value": limit}],
            partition_key=tenant_id
        )
        
        return list(items)
```

`create_item` derives the partition key from the document's `tenant_id`; point reads and queries explicitly supply the authorized value. A query with `partition_key=tenant_id` is limited to that logical partition even without a SQL tenant predicate. Omitting that request scope can permit cross-partition queries if the identity has access. An identity authorized for the whole container can also request another customer's partition, so this pattern depends on application authorization and doesn't contain arbitrary code execution by a privileged agent. For stronger separation, evaluate separate databases or accounts and appropriately scoped identities. See [Cosmos DB multitenancy and isolation](/azure/architecture/guide/multitenant/service/cosmos-db).

## Key takeaways

- **Tenant isolation architecture** choices range from shared containers with partition keys (cost-effective) to separate accounts (maximum isolation)—select based on your threat model and compliance requirements.
- **Tenant context propagation** explicitly carries and reauthorizes the application customer identity at each handoff; an Entra directory ID isn't automatically a SaaS customer ID.
- **Data access enforcement** requires authorized logical-partition scoping on every operation. Partition keys alone don't prevent a broadly privileged identity from accessing other tenants.

::: zone-end
