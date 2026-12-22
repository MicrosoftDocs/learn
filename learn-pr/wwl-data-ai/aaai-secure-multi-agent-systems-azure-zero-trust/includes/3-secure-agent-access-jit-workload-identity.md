::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=cdb8dba7-7988-4270-b868-cf458c85b74d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Microsoft Entra Privileged Identity Management (PIM) limits human administrative access, while application approval workflows and AKS workload identity federation help constrain agent operations and credentials. In this unit, you design just-in-time approval for sensitive operations, bind Kubernetes service accounts to managed identities, and validate caller identity in agent-to-agent requests.

## Implement just-in-time access for sensitive operations

For highly sensitive operations, such as accessing production customer data or modifying security configurations, avoid broad standing access. For human administrators, use PIM eligible Azure resource role assignments with approval and time-limited activation. The configured maximum activation duration can range from 1 to 24 hours.

> [!IMPORTANT]
> Azure resource PIM eligible assignments support users, not applications, service principals, or managed identities. Don't make an agent identity eligible and instruct it to activate an Azure RBAC role through PIM. See [PIM integration with Azure RBAC](/azure/role-based-access-control/pim-integration).

For agent actions, implement a separate application-enforced approval workflow:

1. Keep the requesting agent's ordinary identity unable to perform the sensitive action directly.
2. Record a request specifying the tenant, resource, action, justification, and expiration.
3. Require an authorized human approver to approve that exact request.
4. Have a separate, least-privileged execution service validate the approval, scope, expiration, and one-time use before performing the action.
5. Deny expired or reused approvals and log requests, decisions, and execution outcomes.

This is an application architecture, not a built-in PIM activation API for agents. The execution service and approval store are security boundaries: the requesting agent must not be able to modify approvals or bypass validation. Audit and test these controls independently.

## Configure workload identity for containerized agents

When agents run in Azure Kubernetes Service (AKS), use Microsoft Entra Workload ID to federate Kubernetes service accounts to user-assigned managed identities. This avoids stored client secrets in pod configuration.

Enable workload identity on the AKS cluster:

```azurecli
az aks create \
  --resource-group fabrikam-agents-production \
  --name fabrikam-aks-cluster \
  --enable-oidc-issuer \
  --enable-workload-identity
```

First create the user-assigned identity `fabrikam-security-scanner-identity` and grant it the required downstream resource roles. Create a federated identity credential linking the Kubernetes service account to that identity; the issuer, namespace, and service account must match exactly:

```azurecli
az identity federated-credential create \
  --name fabrikam-security-scanner-federated \
  --identity-name fabrikam-security-scanner-identity \
  --resource-group fabrikam-agents-production \
  --issuer $(az aks show -n fabrikam-aks-cluster -g fabrikam-agents-production --query "oidcIssuerProfile.issuerUrl" -o tsv) \
  --subject system:serviceaccount:agents:security-scanner \
  --audience api://AzureADTokenExchange
```

In the Kubernetes deployment manifest, annotate the service account:

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: security-scanner
  namespace: agents
  annotations:
    azure.workload.identity/client-id: <security-scanner-managed-identity-client-id>
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: security-scanner
  namespace: agents
spec:
  template:
    metadata:
      labels:
        azure.workload.identity/use: "true"
    spec:
      serviceAccountName: security-scanner
      containers:
      - name: scanner
        image: fabrikam.azurecr.io/security-scanner:latest
```

The annotated service account alone isn't sufficient. The cluster needs its OIDC issuer and workload identity enabled, the federated credential must match, and the pod template must include `azure.workload.identity/use: "true"` as shown. The webhook injects the projected token and configuration used by a compatible Azure Identity SDK (`azure-identity` 1.13.0 or later for Python). With these prerequisites, `DefaultAzureCredential` can use workload identity:

```python
# agents/security_scanner/client.py
from azure.identity import DefaultAzureCredential
from azure.ai.agents import AgentsClient
import os

# DefaultAzureCredential automatically detects workload identity
credential = DefaultAzureCredential()

agents_client = AgentsClient(
    endpoint=os.environ["PROJECT_ENDPOINT"],
    credential=credential,
)
```

## Validate caller identity in agent-to-agent calls

When one agent receives a request from another agent, validate that the caller's identity matches the expected agent service principal. This prevents a compromised external service from impersonating a legitimate agent.

Implement identity validation middleware:

```python
# agents/shared/auth_middleware.py
from azure.identity import DefaultAzureCredential
from azure.core.credentials import TokenCredential
import jwt
from jwt import PyJWKClient
from typing import Optional

class AgentAuthMiddleware:
    """Validate caller identity for agent-to-agent communication."""
    
    def __init__(self, expected_caller_ids: list[str], audience: str, issuer: str):
        """
        Args:
            expected_caller_ids: List of allowed caller managed identity object IDs
            audience: Expected token audience (app ID URI of this agent service)
            issuer: Expected token issuer (https://login.microsoftonline.com/<tenant-id>/v2.0)
        """
        self.expected_caller_ids = expected_caller_ids
        self.audience = audience
        self.issuer = issuer
        self.credential = DefaultAzureCredential()
        # Cache Azure AD public keys; auto-rotates when Azure publishes new signing keys
        self.jwks_client = PyJWKClient(
            "https://login.microsoftonline.com/common/discovery/v2.0/keys",
            cache_keys=True,
        )
    
    def validate_caller(self, authorization_header: str) -> Optional[str]:
        """
        Validate that the bearer token belongs to an expected agent identity.
        
        Returns:
            Caller's object ID if valid, None if invalid
        """
        if not authorization_header.startswith("Bearer "):
            return None
        
        token = authorization_header.split("Bearer ")[1]
        
        try:
            # Fetch the matching public key from Azure AD's JWKS endpoint.
            # This verifies the token was signed by Azure AD, not a forged key.
            signing_key = self.jwks_client.get_signing_key_from_jwt(token)
            
            # Verify signature, issuer, audience, and expiry in a single call.
            # Skipping any of these checks would allow forged or expired tokens.
            decoded = jwt.decode(
                token,
                signing_key.key,
                algorithms=["RS256"],
                audience=self.audience,
                issuer=self.issuer,
            )
            
            caller_oid = decoded.get("oid")  # Object ID of caller identity
            
            if caller_oid in self.expected_caller_ids:
                return caller_oid
            else:
                return None
                
        except jwt.InvalidTokenError:
            return None

# Usage in orchestrator agent that accepts calls from specialist agents
auth = AgentAuthMiddleware(
    expected_caller_ids=[
        "<security-scanner-identity-oid>",
        "<style-checker-identity-oid>",
        "<syntax-analyzer-identity-oid>",
    ],
    audience="api://<code-review-orchestrator-app-id>",
    issuer="https://login.microsoftonline.com/<tenant-id>/v2.0",
)

@app.post("/analyze")
def handle_analysis_request(request: Request):
    caller_id = auth.validate_caller(request.headers.get("Authorization"))
    
    if not caller_id:
        raise HTTPException(status_code=403, detail="Unauthorized agent caller")
    
    # Process request from verified agent
    return process_analysis(request.body)
```

This validation ensures that only legitimate agents in Fabrikam's system can invoke other agents—external attackers can't call agent APIs even if they breach the network perimeter.

With separated identities, least-privilege RBAC, delegated user access, approval-gated sensitive actions, and workload identity, you establish zero-trust identity foundations. The next layer is network controls that prevent lateral movement between agents.

## Key takeaways

- **Time-limited access** uses PIM for eligible human Azure administrators and separately enforced approval workflows for agent actions; managed identities can't self-activate eligible Azure resource roles.
- **Workload identity for AKS** replaces static Kubernetes secrets with Azure identity federation, enabling containerized agents to authenticate using managed identities without storing credentials in pods.
- **Caller identity validation** in agent-to-agent calls uses JWT token verification to ensure only legitimate agents can invoke other agents—critical for preventing unauthorized lateral access across the agent network.

::: zone-end
