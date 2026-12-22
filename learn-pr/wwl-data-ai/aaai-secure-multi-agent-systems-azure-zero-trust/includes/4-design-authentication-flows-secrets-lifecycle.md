::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=560bd213-9480-4505-b2e9-62e210aacf38]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

This unit compares four authentication patterns for multi-agent scenarios:
- managed identity
- delegated on-behalf-of access
- interactive OAuth2 with PKCE
- API-key fallback

These are scenario patterns, not an exhaustive list of Microsoft Entra ID protocols; third-party API keys aren't Entra authentication flows. Azure Key Vault manages the secrets, certificates, and cryptographic keys these patterns might require.

## Agent authentication flow taxonomy

The following four patterns provide a decision framework for common agent-to-resource relationships. Choose a flow supported by the actual client, identity provider, and downstream API; don't assume Microsoft Entra Agent ID natively supports every third-party interactive flow described here.

### Service-to-service: managed identity

Managed identity is the baseline pattern for supported agent-to-Azure-service connections. Token acquisition depends on the host: Azure VMs use IMDS; Container Apps exposes a local identity endpoint using `IDENTITY_ENDPOINT` and `IDENTITY_HEADER`; AKS workload identity exchanges a projected Kubernetes service account token through a federated credential, typically for a user-assigned managed identity. Use the supported Azure Identity SDK to select the host mechanism and cache and refresh access tokens. Not every host assigns a system identity or uses IMDS.

You already configured identity separation in Unit 2. Prefer managed identity where both host and target support it, and grant the required resource permissions explicitly. Authentication doesn't replace authorization or tenant-boundary checks.

For service-to-service scenarios, the agent's identity is the *service identity*, not any individual user's identity. This is appropriate for:
- Agent connections to internal Azure resources (databases, AI endpoints, storage).
- Agent-to-agent calls within the same Azure trust boundary.
- Background processing with no user context (nightly analysis jobs, batch enrichment).

**When managed identity is insufficient:** When the agent must access a resource on behalf of a specific user and respecting that user's access permissions matters—for example, reading a user's SharePoint documents or accessing their Azure DevOps repositories—managed identity grants the agent's service-level access, which may be broader than the user's permissions. This creates a privilege escalation risk if you use service identity where user-delegated identity is required.

### Service-to-user-resource: on-behalf-of (OBO)

The on-behalf-of token exchange enables an agent to act as a specific user when accessing downstream resources. The flow:

1. User authenticates to the calling application and receives an access token (`token_A`) scoped to your application.
2. Your orchestrator agent exchanges `token_A` for a new token (`token_B`) scoped to the downstream resource (for example, Microsoft Graph), using the Entra ID OBO flow.
3. The agent uses `token_B` to call the downstream resource. The token represents delegated access by the application for the user; the API enforces the application's delegated permissions and the user's access.

Validate `token_A` for this middle-tier API before exchange, including signature, issuer, audience, expiry, and authorization for the requested operation. An app-only token isn't a user assertion for OBO. Preconfigure downstream delegated permissions and required consent.

```python
from azure.identity import OnBehalfOfCredential
import os

def get_obo_credential(user_assertion: str, downstream_scope: str):
    """Exchange a user assertion token for an OBO token for a downstream resource."""
    credential = OnBehalfOfCredential(
        tenant_id=os.environ["AZURE_TENANT_ID"],
        client_id=os.environ["AZURE_CLIENT_ID"],
        client_secret=os.environ["AZURE_CLIENT_SECRET"],
        user_assertion=user_assertion
    )
    # Request a token for the downstream resource scope
    token = credential.get_token(downstream_scope)
    return token.token

# Usage: agent accesses developer's Azure DevOps as the developer
# user_assertion comes from the incoming request's Authorization header
obo_token = get_obo_credential(
    user_assertion=incoming_request_token,
    downstream_scope="499b84ac-1321-427f-aa17-267ca6975798/.default"  # Azure DevOps scope
)
```

OBO requires your application to be registered with the delegated permissions for the downstream resource. The user must have granted consent (either at sign-in or through admin preconsent). OBO is appropriate for:
- Agents that access user-specific cloud resources (SharePoint, OneDrive, Azure DevOps, Exchange).
- Scenarios where audit logs must show the *user* as the actor, not the service.
- Compliance requirements that demand user-level permission enforcement on downstream resources.

### User-delegated: OAuth2 authorization code flow with PKCE

For interactive scenarios where a user grants access to a third-party resource through that provider's authorization server, use its supported OAuth2 authorization code flow with PKCE (Proof Key for Code Exchange). A user-facing client handles the interactive steps; this isn't a claim that a native Entra agent identity implements that provider's protocol. Unlike OBO, initial authorization requires user interaction:

1. The user-facing client constructs an authorization URL and redirects the user to the provider's consent screen.
2. The user grants consent and is redirected back with an authorization code.
3. The authorized client exchanges the code and PKCE verifier for an access token.
4. If the provider issues a refresh token, the application stores it securely in Key Vault for subsequent authorized calls.

Use this pattern for providers such as GitHub, Google Workspace, or Salesforce, following their client-specific requirements. For the Microsoft identity platform, PKCE is required for single-page applications using the authorization code flow and recommended for all client types. Use PKCE wherever supported; don't treat every provider and public client as having identical requirements. See [authorization code flow and PKCE](/entra/identity-platform/v2-oauth2-auth-code-flow).

Store refresh tokens in Azure Key Vault, never in application code or environment variables. Refresh tokens are long-lived credentials equivalent in sensitivity to passwords.

### Key-based fallback

When managed identity and OAuth2 are unavailable—typically for third-party APIs or legacy systems that only accept API keys—use key-based authentication. Three disciplines make key-based authentication acceptable in a zero-trust architecture:

1. **Store keys exclusively in Azure Key Vault.** Never in environment variables, container images, configuration files, or source code. Retrieve at startup via managed identity access to Key Vault.
2. **Rotate according to risk and policy.** Set intervals using credential sensitivity, provider capabilities, organizational policy, and applicable requirements; there isn't a universal quarterly minimum. Rotate immediately on suspected compromise. Key Vault key rotation policies rotate supported cryptographic keys; rotating an external API credential stored as a secret requires provider-specific automation.
3. **Use separate keys per environment and per downstream service.** A breach of one key limits blast radius to one environment and one service, not the entire agent ecosystem.

### Authentication flow selection criteria

| Scenario | Recommended flow | Reason |
|---|---|---|
| Agent calls Azure service (Cosmos DB, Microsoft Foundry, Storage) | Managed identity | No credentials to manage; automatic rotation; zero-trust compliant |
| Agent calls agent within same Azure trust boundary | Managed identity + workload identity | Service-to-service; no user context needed |
| Agent accesses user's Microsoft 365 or Azure resources on their behalf | On-behalf-of (OBO) | Enforces user permissions; audit log shows user as actor |
| Agent accesses third-party SaaS on user's behalf (first login required) | OAuth2 authorization code + PKCE | User must grant explicit consent; refresh token stored in Key Vault |
| Agent accesses partner API that doesn't support Entra ID | Key-based fallback | Only option; mitigate with Key Vault storage + rotation policy |

## Secrets lifecycle management

Authentication flows require secrets: client secrets for OBO flows, refresh tokens for OAuth2, API keys for key-based access. Secrets lifecycle design determines whether a compromised credential causes a security incident or a catastrophic breach.

### Secrets versus certificates

Azure Key Vault stores three types of secrets objects with different lifecycle management:

- **Secrets** (strings protected at rest in the vault): API keys, connection strings, and OAuth2 client secrets. Rotate manually or through custom automation that updates both the provider and the vault; a key rotation policy doesn't rotate arbitrary secrets.
- **Keys** (cryptographic key objects): used for encryption, signing, and envelope encryption. HSM-backed keys are ordinarily nonexportable. Managed HSM also supports explicitly configured secure key release to attested confidential-computing environments; this isn't unrestricted export. Use supported key rotation policies and restrict release policies. See [HSM key management](/azure/key-vault/managed-hsm/key-management).
- **Certificates** (X.509 certificates with associated keys): used for TLS/mTLS. For integrated issuers such as DigiCert and GlobalSign, configure automatic renewal by lifetime percentage or days before expiry; the default lifetime action is at 80% of certificate lifetime, not a universal 30-90-day window. Private-key exportability depends on policy and key type.

Choose certificate-based authentication when the protocol supports it and manage the private-key lifecycle explicitly. A certificate stored in Key Vault doesn't by itself guarantee nonrepudiation or that its private key never leaves the vault. See [certificate rotation policies](/azure/key-vault/certificates/tutorial-rotate-certificates).

### Automated key rotation

Distinguish cryptographic key rotation policies from custom rotation of external credentials stored as secrets. For a provider that supports two simultaneously valid credentials, a blue-green rotation workflow can reduce downtime:

1. Trigger a provider-specific rotation function on a schedule or Key Vault Event Grid notification.
2. Create or regenerate the inactive credential at the provider while the current credential remains valid.
3. Store the new credential as a new Key Vault secret version and validate it against the provider.
4. Switch consumers to the validated version, refresh caches explicitly, and verify successful calls.
5. Revoke the old credential at the provider after the overlap window, then disable its vault version.

Key Vault doesn't create a working external API key merely by storing a new secret version. Report provider, vault, and consumer-update failures explicitly; don't silently fall back after any exception or revoke the working credential before validating the replacement. Providers without overlapping credentials require a different coordinated procedure. See [secure secrets and rotation](/azure/key-vault/secrets/secure-secrets).

### RBAC granularity for Key Vault access

Apply least-privilege RBAC to Key Vault access at the secret level, not at the Key Vault level:

- **Key Vault Secrets User** role (read secrets)—each agent's managed identity gets this role only for the specific secrets it needs. The style-checker agent has no access to the compliance-checker's API key secret.
- **Key Vault Secrets Officer** role (manage secrets)—restricted to the CI/CD service principal that provisions secrets during deployment. Agents never hold this role.
- **Key Vault Administrator**—restricted to the platform team for break-glass scenarios. Never used in normal operations.

Use Azure RBAC (not legacy Key Vault access policies) for all permission grants—Azure RBAC provides audit logs, conditional access integration, and Just-In-Time (PIM) elevation for administrative access.

### Encryption choices

Data encryption in transit (TLS 1.2+, mTLS for inter-agent) is mandatory and covered in Unit 5. For data at rest, three encryption tiers address different regulatory requirements:

- **Microsoft-managed keys (MMK)**—Azure manages key rotation automatically. Meets most regulatory frameworks. Default for all Azure services.
- **Customer-managed keys (CMK)**: customers control key access, rotation, and revocation for supported services. Disabling a key or revoking access can make protected data unavailable, but timing depends on the service and cached key material. Evaluate service-specific behavior, backups, recovery, and retention.
- **Double encryption**: supported services encrypt data at two independent layers with separate key hierarchies. Verify which layers and key choices the service supports and whether your requirements justify the overhead. See [Azure double encryption](/azure/security/fundamentals/double-encryption).

For Fabrikam, evaluate CMK separately for Cosmos DB and Azure AI Search using customer contracts, the threat model, and each service's encryption and revocation behavior. Keep explicit deletion and retention workflows; key revocation alone doesn't establish regulatory compliance.

## Key takeaways

- **Authentication flow taxonomy** covers four patterns: managed identity (service-to-Azure-service, baseline), on-behalf-of (service accesses user's resources respecting user permissions), user-delegated OAuth2 + PKCE (third-party resource with initial user consent), and key-based fallback (APIs that don't support Entra ID—always paired with Key Vault storage and rotation).
- **Managed identity isn't sufficient** when user-level permission enforcement on downstream resources is required—OBO flow enforces user permissions and records the user as the actor in audit logs.
- **Key-based authentication** is acceptable in zero-trust architectures only when paired with Key Vault storage (never environment variables), scheduled rotation, and per-service key isolation.
- **Secrets lifecycle design** distinguishes external secret rotation, cryptographic key rotation, and configurable certificate renewal and export policies.
- **Blue-green rotation** can reduce downtime when the provider supports overlapping credentials and consumers verify the replacement before old credentials are revoked.
- **CMK and double encryption** are service-specific controls, not automatic guarantees of immediate erasure or compliance. Validate independent encryption layers, key access, caching, deletion, and recovery requirements.

::: zone-end
