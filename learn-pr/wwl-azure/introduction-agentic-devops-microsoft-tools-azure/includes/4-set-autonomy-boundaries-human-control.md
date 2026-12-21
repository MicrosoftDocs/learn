::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=e1b4a668-dd57-46a0-b72e-1276693a3709]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Identifying high-value agentic opportunities is the easier half of the problem. The harder half is deciding exactly how much autonomy to grant for each one. And also building the guardrails that keep your production environment safe when agents operate within it.

The engineers who get this concept wrong tend to fall into one of two failure modes:

- **locked-down agents**: Agents are locked so tightly, that the only value delivered is autocomplete-level suggestions. 
- **autonomous execution**: Agents run actions autonomously, without carefully analyzing impact.

Both failures undermine adoption and erode trust. The goal is a calibrated model that matches autonomy level to reversibility, blast radius, and regulatory context.

## Understand the autonomy spectrum

Not all agentic actions carry the same operational weight. A useful way to classify them is by the degree of independently executable authority you grant:

| Autonomy level | Agent behavior | Human role | Examples |
|---|---|---|---|
| **Inform** | Generates findings or recommendations without taking action | Review and decide to act | Summarize PR changes, list work items matching a query, and explain a build failure |
| **Suggest** | Proposes a specific action with justification | Approve or modify before execution | Propose a Bicep change, suggest a pipeline fix, and recommend alert threshold adjustments |
| **Execute on approval** | Prepares execution plan and waits for explicit confirmation | Review plan and authorize each step | Create a work item, update a variable group, and generate and apply IaC changes to a non-production environment |
| **Execute autonomously** | Takes action through the full sequence without per-step confirmation | Define scope, monitor outcomes, and receive summary | Assign and triage incoming bug reports, run read-only API queries, and generate unit tests for new functions |

Most of your day-to-day agentic operations will sit at **Inform** and **Suggest** for the first months. This approach is not a technical or adoption limitation. It allows your team to build up confidence and trust in agent behavior and develop the observability instrumentation to audit what agents do.

## Classify actions by reversibility and blast radius

Two dimensions determine where an action belongs on that spectrum: *reversibility* and *blast radius*.

**Reversibility** asks: if this action produces an unintended result, can you undo it completely without permanent consequence? Creating a work item is fully reversible. Deleting a Key Vault secret is not. Modifying a production pipeline variable group is reversible in theory but risky in practice because the rollback window between noticing an error and its impact may be seconds.

**Blast radius** asks: if this action goes wrong, how broad is the impact? A Bicep change that adds a tag to a resource group has a blast radius of zero outside that resource group. A pipeline modification that changes the artifact publish path may break multiple downstream release pipelines and deployment workflows.

Combine these dimensions and you get a quick classification model:

| Reversibility | Blast radius | Recommended autonomy ceiling |
|---|---|---|
| High | Low | Execute autonomously |
| High | Medium | Execute on approval |
| Low | Low | Execute on approval |
| Low | Medium or High | Suggest only — human executes |

**Never grant autonomous execution** to actions that combine low reversibility with any meaningful blast radius. Several examples fall in this quadrant, such as production deployments, and how you handle secret or credential operations. Or think of network security group modifications or role assignment changes. Regardless of how well-tested your agent instructions are, keep human oversight (*human-in-the-loop*)as guardrail.

## Define human control points for production-facing operations

Human control points are the specific moments in a workflow where agent execution pauses and human authorization is required before continuing. Designing them deliberately — rather than letting them be ad-hoc — is what makes agentic DevOps governable.

For DevOps engineers on Azure, several operations require hard human control points:

- **Production environment deployments** — any agent-initiated resource change in a production subscription must transit an approval gate. It's a change management and compliance requirement in most regulated environments.
- **Secret and credential operations** — agent actions that read from or write to Azure Key Vault should require explicit approval and create an audit log entry. Even read access to secrets should be scoped tightly.
- **Pipeline configuration changes** — modifications to pipeline YAML, variable groups, or service connections in production branches must follow your existing branch protection and PR review policies. Agents should not bypass these controls.
- **Security group and RBAC modifications** — role assignment changes and network security group rule additions must be human-authorized regardless of the principal making the change.
- **Policy exception creation** — agents should never autonomously create Azure Policy exemptions or exclusions, even temporarily.

These points aren't arbitrary restrictions. They map to the areas where audit regulators, security teams, and incident post-mortems consistently find the highest risk. Keeping humans in the loop at these points doesn't slow down your deployment frequency but rather keeps the agentic layer from becoming a liability.

## Apply least-privilege principles to agent identities

When agents invoke tools — Azure CLI, ADO REST APIs, Bicep or Terraform deployments — they authenticate with an identity. That identity must follow least-privilege: the minimum permissions needed to complete the authorized scope of the agent's work.

For GitHub Copilot agent mode, tool invocations execute in the context of your local or codespace session, using your own access. By default, Copilot in the cloud runs in a cloud sandbox on GitHub-managed infrastructure, not in your local session. Some sessions run on GitHub Actions. For an Actions-based session that uses a managed identity with federated credentials, review the role assignments granted to that identity and treat them with the same scrutiny you apply to any service principal used in your deployment workflows. For platform-managed agents like Azure Copilot agents, review the managed identity or service principal they use and audit its role assignments regularly.

For MCP-based extensions — where you explicitly give a Copilot session access to Azure CLI tools or ADO project APIs — define exactly which tools you expose. Also ensure the underlying service connection has read-only scope unless explicit write access is required for the task.

## Build agent observability into your operating model from the start

Every agentic action that writes, modifies, or invokes infrastructure should produce an auditable trail. For most Microsoft tool integrations, this means:

- **Azure Monitor** activity logs for all Azure resource operations initiated by agent-backed managed identities.
- **Azure DevOps audit logs** for work item creation, pipeline modifications, and access token activity.
- **GitHub audit logs** for coding agent pull requests and repository interactions.

Treat agent-initiated changes the same way you treat service principal-initiated changes: they should be visible in your existing security monitoring solution and reviewable during incident post-mortems.

When you build in observability from the start, you create the feedback loop that lets you responsibly expand autonomy over time — moving from Suggest to Execute on approval to Execute autonomously as your confidence in outcome quality grows and your audit evidence accumulates.

> [!IMPORTANT]
> Documenting your autonomy decisions is as important as making them. For each agentic capability you adopt, record the autonomy level assigned, the rationale, the human control points, and the review cycle. This documentation becomes the operating baseline for compliance reviews and team onboarding.

::: zone-end
