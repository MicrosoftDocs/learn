::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a1cf6c7b-fdd2-4944-8ed3-ebbdc82ea74d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose you assess a manufacturer whose sensitive research service needs auditable provider access. Its plant systems also need continuity during connectivity loss. Keeping data local doesn't establish who operates either environment or what happens during disruption.

## Build the operational control chain

As with least-privilege administration, start by defining who can request, approve, and perform operations. **Operational sovereignty** adds verifiable authority, oversight, evidence, policy enforcement, and continuity.

:::image type="content" source="../media/03-operational-sovereignty-chain.png" alt-text="Diagram linking requirements to access governance, monitoring, evidence, posture measurement, control enforcement, and continuity." lightbox="../media/03-operational-sovereignty-chain.png":::

Treat this chain as connected responsibilities. Approval without activity evidence leaves audit gaps; logs without approval records don't establish authorization.

## Govern, monitor, and record access

Just-in-time (JIT) access limits elevated permissions in duration and scope. [Customer Lockbox](/azure/security/fundamentals/customer-lockbox-overview) adds customer approval for applicable requests to access customer data. It doesn't cover every operation, emergency scenario, or external legal demand.

[Data Guardian](/azure/azure-sovereign-clouds/public/data-guardian) adds European-resident oversight for qualifying Microsoft engineer remote access to in-scope production systems. Production Touch Ledger records qualifying access and actions in tamper-evident form.

:::image type="content" source="../media/04-govern-monitor-record.png" alt-text="Diagram separating JIT and Customer Lockbox approval, Data Guardian oversight during access, and Production Touch Ledger evidence." lightbox="../media/04-govern-monitor-record.png":::

The diagram distinguishes functions; it isn't a universal workflow for every service. Microsoft's [October 2026 announcement](https://blogs.microsoft.com/blog/2026/10/20/advancing-digital-sovereignty-with-greater-control-and-choice/) describes phased EU/EFTA rollout for Data Guardian and Production Touch Ledger. Verify availability and scope before making workload-specific claims. European-resident oversight doesn't mean every accessing engineer resides in Europe.

## Enforce and verify controls

Use role-based access control (RBAC) for authorization and Azure Policy for supported configuration controls. The [Sovereign Landing Zone](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone) extends an Azure landing zone with sovereignty-oriented guardrails. Review compliance signals, exceptions, and remediation; a dashboard alone isn't audit evidence.

For the research service, correlate approval decisions with protected activity records. For plant systems, define recovery objectives and test identity, key, and management dependencies during connectivity loss. Permanent disconnection isn't automatically necessary.

Before continuing, decide which evidence demonstrates both authorization and the actions performed during a support session. Retain that evidence under defined access and retention policies, then rehearse continuity procedures for workloads that require them.

::: zone-end
