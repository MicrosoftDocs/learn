::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f4a41b5e-d109-4d5e-b0a7-e23bd0377584]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define operational sovereignty as an operating model, not just an architecture choice

- Apply workload-based operational controls across access, governance, continuity, and evidence

- Distinguish platform availability from sovereign operational readiness

- Build a practical operating cadence for resilience and compliance

## What operational sovereignty means in day-to-day operations

Operational sovereignty is the ability to control and prove how critical cloud operations are performed. In practice, this means you can answer: who accessed what, under which approvals, from which jurisdictional context, with what audit evidence, and with what continuity behaviour during disruption.

Operational sovereignty becomes real only when controls are embedded into runbooks, incident handling, change management, and review cycles. Architecture enables this, but operations sustain it.

:::image type="content" source="../media/sovereignty-deployment-decision-framework.png" alt-text="Diagram of sovereignty requirements guiding public, private, disconnected, and national partner cloud deployment decisions." lightbox="../media/sovereignty-deployment-decision-framework.png":::

## The five operational control domains

- **Access governance**<br>Privileged operations are role-scoped, approved, time-bound, and fully logged.

- **Operational transparency**<br>Sensitive operational actions are traceable and reviewable for internal governance and external assurance.

- **Policy enforcement**<br>Platform and workload controls are codified and inherited through policy, not managed manually.

- **Continuity under constraint**<br>Teams can run in normal, degraded, and disruption modes while preserving sovereign controls.

- **Evidence and assurance**<br>Compliance proof is continuously produced as part of operations, not assembled only during audits.

![Diagram of the Sovereign Landing Zone hierarchy with residency, encryption, confidential computing, and connectivity policies.](../media/sovereign-landing-zone-policy-hierarchy.svg)

## Operating model in practice

Use this practical loop for each in-scope workload:

1. Classify operational criticality and sovereignty obligations

1. Define mandatory controls and decision thresholds

1. Implement controls through guardrails and runbooks

1. Exercise incident and continuity scenarios

1. Review control performance and evidence outputs

1. Remediate gaps with accountable owners and due dates

This loop should run on a fixed cadence (for example, weekly operational review and monthly governance review).

## Common implementation pitfalls

- Treating sovereignty as a one-time design decision

- Prioritizing uptime while bypassing control integrity during incidents

- Relying on undocumented human process instead of policy-enforced guardrails

- Lacking clear ownership for evidence quality and retention

- Testing recovery without testing sovereign control behaviour

## Recommended documentation

- Sovereign CAF decision and operating guidance:<br>[/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- Sovereign controls and principles:<br>[/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Implement controls in SLZ:<br>[/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Data Guardian overview (operational oversight pattern):<br>[/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- Purview Compliance Manager (assurance tracking):<br>[/purview/compliance-manager](/purview/compliance-manager)

## Key takeaway

Operational sovereignty is sustained through disciplined operations: governed access, enforceable policy, continuity-ready runbooks, and continuous evidence production that proves controls work under real conditions.

## Knowledge check

A workload meets architecture standards, but during incidents privileged access is granted informally and evidence is inconsistent. What is the primary gap?

- **A.** Need for a different cloud deployment model
- **B.** Missing operational sovereignty controls and runbook governance
- **C.** Insufficient network bandwidth
- **D.** Overly strict data classification

::: zone-end
