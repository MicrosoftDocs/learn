::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=5f90552c-d6d5-46c2-87a0-d33124314014]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

**Azure SRE Agent** is an AI-powered reliability assistant designed to automate and augment Site Reliability Engineering practices for Azure workloads. It continuously observes telemetry from Azure Monitor, Log Analytics, and Application Insights, understands Azure resource topology and dependency chains, correlates incidents with recent deployments and configuration changes, and assists with—or executes—remediation actions under human governance.

## What is Azure SRE Agent
Unlike traditional monitoring dashboards that present data for humans to interpret, or static alerting rules that fire on threshold breaches without context, Azure SRE Agent operates as a full **agentic system** with the four capabilities described in the previous section:

- It **reasons** over multiple data sources simultaneously, correlating a spike in HTTP 500 errors with a deployment slot swap that happened five minutes earlier, or connecting a latency increase to a Key Vault access policy change.
- It maintains **contextual awareness** of your Azure environment's topology and change history, understanding that your App Service depends on a specific SQL database, which depends on a specific virtual network, and tracing failures across those dependency chains.
- It can **take controlled action** via Azure CLI and REST APIs—scaling a service, swapping a deployment slot, restarting a resource—within Role-Based Access Control (RBAC) boundaries and with audit logging. Depending on the [run mode](/azure/sre-agent/run-modes) you configure, the agent either waits for human approval (Review mode) or acts on its own (Autonomous mode).
- It **integrates natively** with incident management and developer workflows including GitHub Issues, Azure DevOps Work Items, ServiceNow, and PagerDuty, closing the loop between detection, resolution, and follow-up.

As such, Azure SRE Agent acts as a **virtual SRE teammate** that is always on call. It helps reduce operational toil, lower Mean Time to Resolution (MTTR), and support human oversight and accountability through run modes, approvals, and audit logs.

## What Azure SRE Agent isn't

To set appropriate expectations, it is worth clarifying what Azure SRE Agent doesn't replace:

- **It isn't a replacement for Azure Monitor or Application Insights.** The agent consumes telemetry from these systems. It doesn't generate logs. Your existing monitoring infrastructure remains the foundation. Azure SRE Agent adds a reasoning and action layer on top of that foundation. That said, it also doesn't require any change in the current observability solution stack you already have in place.
- **It isn't a general-purpose chatbot.** While the interaction model is conversational, the agent is specialized for Azure operational scenarios. It understands Azure resource types, deployment patterns, and operational primitives. It isn't designed for general knowledge queries or non-Azure workloads.
- **It isn't unsupervised automation.** In Review mode, the default run mode, the agent asks for explicit human approval before it runs Azure infrastructure write actions such as Azure CLI commands and Azure Resource Manager operations. The agent suggests actions, but the human engineer decides. You can also add controls such as tool access policies and hooks. This is a deliberate design choice that suits enterprise environments where uncontrolled automation isn't acceptable.
- **It isn't a replacement for SRE engineers.** The agent accelerates the work that SREs are doing. However, it doesn't replace the judgment, architectural understanding, and organizational context that human engineers provide. SRE teams that already adopted the agentic approach find that it frees up their engineers from repetitive toil, which means they can focus on higher-value reliability engineering work.

## Why Azure SRE Agent?

The core value proposition addresses the operational challenges outlined in previous sections. Each challenge maps to a specific capability of the agent.

Consider a concrete scenario: at 2:00 AM, an alert fires for elevated HTTP 500 errors on a production App Service. Without the SRE agent, the on-call engineer must open the Azure portal, run queries against Application Insights, check deployment history, review recent configuration changes, correlate event timelines, and finally identify that a deployment slot swap 15 minutes earlier introduced a faulty application setting. This process would take 30–60 minutes, or even longer if the on-call engineer is unfamiliar with the specific application.

By using Azure SRE Agent, the alert is automatically acknowledged, the agent performs the same multi-source correlation in seconds, and presents the engineer with a clear explanation: "HTTP 500 errors began at 1:45 AM, coinciding with a deployment slot swap that introduced the `INJECT_ERROR=1` setting. Recommended action: swap slots to roll back." In Review mode, the engineer reviews the proposal, gives approval, and the agent executes the rollback. Total time: a couple of minutes.

## Key design principle

> [!IMPORTANT]
> In Review mode, the default run mode, the agent requires explicit human approval before it runs Azure infrastructure write or remediation actions.

This principle of human oversight isn't a limitation. It's a feature that helps make Azure SRE Agent suitable for enterprise and mission-critical environments, where production changes need demonstrable human oversight. Review mode provides an approval-gated execution model while still accelerating the detection-to-resolution cycle. In Autonomous mode, the agent executes actions without waiting for approval. Review is the default mode at the agent level, but new incident response plans and scheduled tasks default to Autonomous. Review these settings, use Review mode for production workloads, and reserve Autonomous mode for nonproduction environments and trusted recurring tasks. For details, see [Run modes in Azure SRE Agent](/azure/sre-agent/run-modes).

In Review mode, the agent proposes and the human decides. Proposals include the agent's reasoning, the evidence it gathered, and the specific action it recommends, which gives the approver context to make an informed decision. The agent logs its actions and approval decisions to Application Insights, so you can [audit what happened](/azure/sre-agent/audit-agent-actions).

This design reflects a broader principle in agentic systems: **trust is earned incrementally**. Organizations start with read-only insight, progress to proposal-based workflows, and only extend autonomous execution authority to narrow, well-understood operational patterns where the risk profile justifies it.

::: zone-end
