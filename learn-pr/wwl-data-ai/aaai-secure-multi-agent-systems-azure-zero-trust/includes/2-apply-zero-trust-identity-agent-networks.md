::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=44307d88-faf6-42cf-9766-ef695880ce17]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Microsoft Entra ID managed identities let agent services authenticate without stored credentials, enabling granular RBAC scoping and independent access lifecycle management. In this unit, you separate identities by agent function, scope role assignments, and distinguish workload identity federation from delegated user-context operations.

| Security Layer | Traditional Perimeter | Zero-Trust Architecture |
|----------------|----------------------|------------------------|
| Network access | Trusted within virtual network | Explicit allowlist per agent |
| Identity | Shared service accounts | Per-agent managed identities |
| Authorization | Network-based | Identity + RBAC + context-based |
| Data access | Database credentials | Token-based with scoped permissions |

## Assign unique managed identities to each agent

Separate identities for agents with different privilege requirements so that one agent doesn't inherit the combined permissions of unrelated agents. This is a least-privilege design choice, not a requirement to use system-assigned identities everywhere. Azure supports both system-assigned and user-assigned managed identities. A user-assigned identity can be shared by replicas with the same access needs, but sharing also shares its permissions and audit identity. See [managed identity types](/entra/identity/managed-identities-azure-resources/overview).

When Fabrikam's security scanner agent needs to access Azure OpenAI to analyze code patterns, it uses its own managed identity to request an API token. When the reporting agent needs to write results to Azure Blob Storage, it uses a different managed identity with Storage Blob Data Contributor permissions. If the security scanner is compromised, the attacker gains access to Azure OpenAI but not to storage—the managed identity doesn't have storage permissions.

For an Azure Container Apps agent, enable a system-assigned identity on the container app:

```azurecli
# Create system-assigned managed identity for each agent container
az containerapp create \
  --name fabrikam-security-scanner-prod \
  --resource-group fabrikam-agents-production \
  --image fabrikam.azurecr.io/security-scanner:latest \
  --system-assigned
```

The system-assigned identity belongs to the container app resource, not an individual container replica. Deleting the container app deletes that identity. Container Apps also supports user-assigned identities. For AKS pods, use Microsoft Entra Workload ID with a user-assigned identity and a federated Kubernetes service account, as shown in the next unit.

## Microsoft Foundry-hosted agents: native agent identity model

When you host agents in Microsoft Foundry, the platform automatically provisions and manages agent identities through Microsoft Entra Agent ID—no manual `az containerapp create --system-assigned` step required. Understanding the Foundry identity lifecycle is essential because it determines which identity receives RBAC role assignments at each stage of development.

**Current identity model:** Creating an agent provisions a unique agent identity blueprint and a default agent instance identity. New versions of that agent preserve its identity; publishing isn't the step that first creates a distinct identity. The shared project agent identity applies to legacy agents, not all unpublished agents in the current model. See [Foundry agent identity](/azure/foundry/agents/concepts/agent-identity).

**Downstream authorization:** An agent identity doesn't automatically receive access to Cosmos DB, Storage, Key Vault, or Azure OpenAI. Assign each resource's required roles explicitly to the principal used by that agent.

> [!IMPORTANT]
> When migrating a legacy agent or changing identities, recheck every downstream role assignment. Permissions granted to an old project or agent identity don't automatically authorize a different principal.

For a hosted agent, retrieve the agent details with the REST API or SDK and read `instance_identity.principal_id`. In the Python SDK, retrieve the agent with `project_client.agents.get(agent_name="my-agent")` and read `agent.instance_identity["principal_id"]`. Use the instance principal ID, not the blueprint ID, or a project-level portal property. See [manage hosted agents](/azure/foundry/agents/how-to/manage-hosted-agent).

Use the authorization system appropriate to the target resource. Cosmos DB for NoSQL data-plane roles are separate from Azure RBAC. For an existing database and container, assign the built-in data contributor role at the required container scope:

```azurecli
# Assign Cosmos DB for NoSQL data access to the agent instance
az cosmosdb sql role assignment create \
  --resource-group "<resource-group>" \
  --account-name fabrikam-cosmos \
  --principal-id "<agent-instance-principal-id>" \
  --role-definition-id "00000000-0000-0000-0000-000000000002" \
  --scope "/dbs/<database-name>/colls/<container-name>"
```

View and govern all agent identities in your tenant through the Microsoft Entra admin center at **Entra ID > Agent ID > All agent identities**. From this inventory you can apply Conditional Access policies, enable identity protection monitoring, and configure governance controls (expiration, owners, sponsors) for each agent identity.

For agents outside Microsoft Foundry, use the identity mechanism supported by the host: a system-assigned or user-assigned identity for Container Apps, or workload identity federation for AKS pods.

## Scope privileges by agent function with RBAC

Apply the principle of least privilege: grant each agent only the minimum permissions required for its specific function. The ingestion agent needs Blob Storage Contributor to write customer code to temporary storage. The analysis agent needs only Storage Blob Data Reader to read that code. The report agent needs Storage Blob Data Contributor only for the output container, not the input container.

Define role assignments at the most specific scope possible. Instead of granting storage permissions at the subscription or resource group level, grant them per storage account or even per container:

```azurecli
# Grant ingestion agent write access to input container only
az role assignment create \
  --assignee <ingestion-agent-managed-identity-id> \
  --role "Storage Blob Data Contributor" \
  --scope /subscriptions/<sub-id>/resourceGroups/<rg>/providers/Microsoft.Storage/storageAccounts/fabrikaminput/blobServices/default/containers/code-uploads

# Grant analysis agent read access to input container only
az role assignment create \
  --assignee <analysis-agent-managed-identity-id> \
  --role "Storage Blob Data Reader" \
  --scope /subscriptions/<sub-id>/resourceGroups/<rg>/providers/Microsoft.Storage/storageAccounts/fabrikaminput/blobServices/default/containers/code-uploads

# Grant report agent write access to output container only
az role assignment create \
  --assignee <report-agent-managed-identity-id> \
  --role "Storage Blob Data Contributor" \
  --scope /subscriptions/<sub-id>/resourceGroups/<rg>/providers/Microsoft.Storage/storageAccounts/fabrikamoutput/blobServices/default/containers/reports
```

This granular scoping means a compromised agent can't access resources outside its designated function. The analysis agent can't write to storage. The report agent can't read input code. Each agent sees only the resources it legitimately needs.

## Distinguish workload federation from user delegation

Some agent operations need delegated user permissions rather than application-only permissions. For example, an agent might read the signed-in user's Microsoft Graph profile. Workload identity federation authenticates an application using a trusted external workload token; a federated identity credential doesn't by itself delegate a user's permissions.

For an Entra-protected downstream API that supports delegated permissions, use the [OAuth on-behalf-of flow](/entra/identity-platform/v2-oauth2-on-behalf-of-flow). The middle-tier application must first validate the incoming user access token's signature, issuer, audience, expiry, and authorization for the operation. Its audience must be this middle tier, not Microsoft Graph. Configure the downstream delegated permissions and obtain required consent before this noninteractive exchange:

```python
# agents/ingestion/federated_access.py
import os
from azure.identity import OnBehalfOfCredential
from azure.core.credentials import AccessToken

def get_graph_token(validated_user_assertion: str) -> AccessToken:
    """Request a Graph token using a previously validated user access token."""
    with OnBehalfOfCredential(
        tenant_id=os.environ["AZURE_TENANT_ID"],
        client_id=os.environ["AZURE_CLIENT_ID"],
        client_secret=os.environ["AZURE_CLIENT_SECRET"],
        user_assertion=validated_user_assertion,
    ) as credential:
        return credential.get_token("https://graph.microsoft.com/.default")
```

The example assumes the application has only the required delegated Graph permissions, such as `User.Read` for a profile request. The downstream API enforces the intersection of the application's delegated permissions and the user's access. Protect the client credential with the secrets lifecycle described later; the environment variable illustrates configuration supplied securely at runtime, not a secret committed to deployment files.

GitHub uses its own authorization system. An Entra OBO request for `https://github.com/.default` doesn't obtain a GitHub API token. Use GitHub's supported OAuth or app authorization separately, with explicit customer permission and secure token storage.

## Key takeaways

- **Identity separation** follows privilege boundaries using host-supported system-assigned, user-assigned, workload, or Foundry agent identities.
- **RBAC scoping by function** restricts each agent to only the Azure resources it needs—the market analysis agent accesses OpenAI but not key vault secrets; the compliance agent accesses document storage but not model deployments.
- **Workload federation and OBO are different controls**: federation authenticates a workload; OBO delegates user permissions to supported downstream APIs after token validation and consent.

::: zone-end
