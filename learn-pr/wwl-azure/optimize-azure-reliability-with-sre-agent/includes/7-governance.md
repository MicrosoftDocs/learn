::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=ad82ea70-95b4-4c6b-b37b-463281d32761]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

As autonomy increases, risks do increase as well. An AI agent with the ability to read production telemetry and execute remediation actions against live (production) Azure resources represents both a powerful operational capability and a significant responsibility. Trust in agentic systems must be **designed and engineered** through technical controls. This section establishes the governance foundation that makes agentic operations acceptable in real enterprises, which could also include regulated industries where compliance, auditability, and human oversight are non-negotiable requirements.

## Safety by design

Azure SRE Agent enforces safety through multiple layers of technical mechanisms that operate independently and reinforce each other:

- **Run modes**: In Review mode, the default agent-level run mode, the agent asks for human approval before it runs Azure infrastructure write operations such as slot swaps, restarts, scaling operations, and configuration changes. The agent presents its proposed action, and an SRE Agent Administrator approves or denies it. In Autonomous mode, the agent executes actions without waiting for approval. Incident response plans and scheduled tasks have their own run mode, which defaults to Autonomous, so review these settings before you use them with production workloads. For details, see [Run modes in Azure SRE Agent](/azure/sre-agent/run-modes).
- **Scoped identity**: The agent uses a user-assigned managed identity with explicitly scoped RBAC permissions. You can configure the identity with read-only access for diagnostics, and later switch to limited write permissions scoped to specific resource types or resource groups. Unless an SRE Agent Administrator authorizes temporary access through the on-behalf-of flow, the agent can't exceed the permissions granted to its identity, regardless of what it recommends.
- **Visible reasoning**: In chat, the agent shows its reasoning for complex problems in a collapsible **Thinking** section and adjusts the depth of its reasoning to the problem. Engineers can review the information it gathered, the logic it applied, and its recommendation, and verify the analysis against their own understanding before making an approval decision.
- **Audit logging**: The agent logs its actions, including tool calls, model invocations, incident handling, and approval decisions, to your Application Insights resource, with timestamps and correlation IDs. This data follows the retention settings of that Application Insights resource. If you need a tamper-proof audit trail, export the data to an [immutable storage solution](/azure/azure-monitor/fundamentals/best-practices-security#log-ingestion-and-storage). For details, see [Audit agent actions in Azure SRE Agent](/azure/sre-agent/audit-agent-actions).

## Identity and access management for agents

Agents are **identities in the Azure security model**. They must be governed with the same logic and governance oversight as human engineering teams. A few concepts:

- **Least privilege by default**: Only grant permissions the agent requires for its current monitoring and remediation scope. Start with read-only roles (`Reader`, `Monitoring Reader`, `Log Analytics Reader`) and add write permissions incrementally as the team builds confidence.
- **Read and write permissions separated**: Diagnostic capabilities (querying logs, examining resource configuration, viewing deployment history) require only read access. Remediation capabilities (slot swaps, restarts, configuration changes) require write access. Separating these allows organizations to deploy the agent in a diagnosis-only mode initially, with remediation capabilities enabled later.
- **Scoped to specific resources**: Assign RBAC at the resource group level to limit the agent's operational scope.
- **Regular access reviews**: Treat the agent's managed identity like any other privileged account. Conduct regular access reviews to ensure permissions remain aligned with the agent's current scope. Remove stale assignments when resource groups are decommissioned or monitoring scope changes.
- **The human-equivalence rule**: If a human engineer would need manager approval, a change review board's approval, or an elevated access request to perform an action, the agent should require equivalent oversight.

## Data safety and boundary control

Here are a few **critical governance questions** that every organization must answer before deploying an agentic system such as Azure SRE Agent:

- What telemetry data can the agent read? Can it access secrets, encryption keys, or customer data stored in Key Vault or databases?
- Can the agent cross environment boundaries, for example accessing production resources from an agent deployed for non-production monitoring?
- How does the agent handle sensitive data in its reasoning pipeline? Does it expose personally identifiable information (PII) or secret values in reasoning logs or chat history?

In summary, apply the same logic to agents as you do for your human engineering team. Don't overexpose permissions, because there's usually no need to do so. Rely on the knowledge and documentation you already have in place. Validate the responses from agents instead of just accepting and trusting them. Remember that AI agents are great assistants, not human replacements.

::: zone-end
