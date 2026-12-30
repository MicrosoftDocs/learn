::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=af4ba793-3f1f-4407-bc4b-6a0da608d6b0]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Deploying Azure SRE Agent requires readiness in identity, permissions, and connectivity. Existing telemetry in Azure Monitor and Application Insights helps the agent produce richer diagnostics. This unit outlines a practical setup path for first deployment.

## Prerequisites

To deploy Azure SRE Agent, the following prerequisites must be in place before you begin the creation process:

- An **active Azure subscription** with sufficient permissions to create resources and assign roles.
- Permissions to assign RBAC roles at the subscription or resource group level (`Microsoft.Authorization/roleAssignments/write`). This is typically held by users with the **Owner** or **User Access Administrator** role.
- Network access to the `*.azuresre.ai` domain. If your organization uses network security groups, firewalls, or proxy servers, ensure that outbound connectivity to this domain is allowed. The agent communicates with Microsoft-hosted services over this endpoint.
- Deployment in a **supported region**. At the time of writing, Azure SRE Agent is available in a limited set of regions. Examples include **Sweden Central**, **East US 2**, and **Australia East**.

> [!NOTE]
> Azure SRE Agent has built-in access to Azure Monitor, Application Insights, and Log Analytics through its managed identity and Azure RBAC, so you don't need connectors to start investigating. Application-level telemetry from Application Insights (request traces, dependency tracking, and exceptions) gives the agent more evidence for its diagnostics. For details, see [Diagnose with Azure observability in Azure SRE Agent](/azure/sre-agent/diagnose-azure-observability).

## Creating an Azure SRE Agent

The deployment process is straightforward and takes place entirely within the Azure portal:

1. In the **Azure portal**, search for **Azure SRE Agent** in the top search bar.
2. Select **Create Agent** from the service landing page.
3. Create or select a **dedicated Resource Group** for the agent itself. It is a best practice to keep the agent's own resources separate from the application resources it monitors. This separation simplifies RBAC management and prevents accidental deletion of the agent during application resource group cleanup operations.
4. Choose a **supported region**. The agent's region doesn't need to match the region of the resources it monitors.
5. **Associate one or more Resource Groups to monitor.** The agent automatically gains visibility into all resources within the associated Resource Groups. You can associate more Resource Groups after initial deployment.
6. Complete the deployment and wait for the agent to initialize. Initialization typically takes a few minutes as the agent establishes connections to telemetry sources and builds its initial understanding of resource topology.

Once deployed, the agent's **chat interface** becomes available directly in the Azure portal. You can begin interacting with the agent immediately by asking diagnostic questions, investigating recent alerts, or reviewing the health of monitored resources.

## Connecting a code repository

Azure SRE Agent can be linked to source code repositories to enable **code-aware diagnosis** and **automated work item creation**. Repository connection transforms the agent from a purely infrastructure-focused tool into one that understands the relationship between code changes and production behavior. It also helps meet the requirements of DevOps teams within the broader organization's SRE scope.

Both **GitHub** (Cloud) and **Azure DevOps Organizations** are supported.

## Connecting to other sources

Apart from source code integration, **Azure SRE Agent Connectors** are available to extend reach to external systems, such as Kusto clusters, collaboration tools, custom APIs, and MCP Servers. Connectors give your agent access to data and actions, such as querying logs, sending notifications, and reading code.

Some common examples for SRE teams:

- Database queries to Azure Data Explorer
- Integration with GitHub MCP Server tools to reach wiki knowledge and documentation
- Collaboration connectors to Outlook or Teams for sending notifications
- Generic MCP Server support to connect your agent to any system (for example your on-premises databases, multicloud application information, third-party platforms such as DataDog, Splunk, and Grafana)

## Identity, permissions, and security

When you create an agent, Azure provisions two managed identities. The **user-assigned managed identity (UAMI)** is the identity you manage: you assign Azure RBAC roles to it and select it when you set up connectors, and the agent uses it by default for Azure resource operations. The **system-assigned managed identity** is used internally by the agent's infrastructure. Because the agent uses managed identity and Azure RBAC for Azure resource access, you don't manage secrets or credentials for it. Some integrations use other authentication methods. For example, GitHub connections use OAuth, an Azure DevOps wiki connector can use a personal access token (PAT), and custom MCP connectors use credentials such as an API key, Bearer token, or OAuth. For details, see [Agent identity in Azure SRE Agent](/azure/sre-agent/agent-identity).

Key considerations for configuring the agent's identity:

- **Grant least privilege by default.** Start with read-only permissions (`Reader`, `Monitoring Reader`, `Log Analytics Reader`) and only add write permissions (`Contributor`, `Website Contributor`) when you're ready to enable approval-gated remediation actions.
- **Separate read and write permissions explicitly.** Diagnostic capabilities (querying logs, examining configuration) require read access. Remediation capabilities (slot swaps, restarts, scaling) require write access. Granting these permissions separately gives you fine-grained control over the agent's operational scope.
- **Scope permissions to specific resource groups or resources.** Avoid granting subscription-level write permissions. Scope the agent's UAMI role assignments to the specific resource groups it monitors, following the principle of least privilege.
- **Apply the human-equivalence rule:** If a human engineer would need manager approval for an action (for example, modifying production configuration), the agent should require the same approval. In Review mode, Azure SRE Agent asks for approval before it runs Azure infrastructure write operations. Because new incident response plans and scheduled tasks default to Autonomous mode, set them to Review mode for production workloads. For details, see [Run modes in Azure SRE Agent](/azure/sre-agent/run-modes).
- **Review permissions regularly.** As more resource groups are onboarded or removed from the agent's monitoring scope, review and update RBAC assignments to prevent permission creep.

::: zone-end
