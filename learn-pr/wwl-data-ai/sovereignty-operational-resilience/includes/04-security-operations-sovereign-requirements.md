::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=4b8bd358-df02-424c-be87-f98637d5102f]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Adapt security operations to sovereign requirements

- Integrate detection, response, and recovery with sovereignty controls

- Preserve control integrity during high-pressure incidents

- Produce security-operation evidence suitable for compliance and regulatory review

## Why sovereign security operations are different

Standard SecOps focuses on speed, containment, and recovery. Sovereign SecOps must do that **and** preserve jurisdiction, operator governance, data-handling constraints, and auditability. If response actions bypass sovereignty controls, you may restore service but still fail compliance.

## Sovereign SecOps control priorities

- **Jurisdiction-aware handling**<br>Incident workflows must respect location, transfer, and access constraints for sensitive data and telemetry.

- **Privileged response governance**<br>Emergency access still requires approval, time bounds, and post-incident review.

- **Evidence-first operations**<br>Every high-impact action must be traceable and attributable.

- **Policy-consistent containment**<br>Isolation and remediation actions should align with codified guardrails, not ad hoc changes.

- **Continuity with control integrity**<br>Degraded-mode operations must retain critical governance controls.

## Incident lifecycle under sovereign constraints

Use this lifecycle:

1. **Prepare**<br>Define sovereign incident classifications and response playbooks per workload class.

1. **Detect and triage**<br>Include sovereignty impact in triage, not only technical severity.

1. **Contain and eradicate**<br>Execute approved response actions with governed privileged access.

1. **Recover**<br>Restore services while maintaining residency, key, and access-control requirements.

1. **Review and improve**<br>Perform both security and sovereignty post-incident reviews.

## Operational practices to implement

- Separate incident severity from sovereignty impact rating

- Preapprove tightly scoped emergency workflows for critical scenarios

- Correlate SOC actions with policy, change, and approval records

- Validate that containment actions don’t violate residency or key-custody rules

- Run regular sovereign incident exercises (tabletop + technical)

## Common failure modes

- “Break-glass” access with no auditable approval chain

- Security tooling changes that bypass policy governance

- Cross-border telemetry/data handling without explicit control checks

- Post-incident reports missing evidence of sovereignty control adherence

- Recovery plans tested for uptime only, not sovereign control continuity

## Recommended documentation

- Sovereign CAF executive strategy:<br>[/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- Sovereign controls and principles:<br>[/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Implement controls in SLZ:<br>[/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Data Guardian overview:<br>[/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- Microsoft Purview Compliance Manager:<br>[/purview/compliance-manager](/purview/compliance-manager)

## Key takeaway

Sovereign security operations require dual success criteria: restore and protect services quickly **and** maintain provable adherence to sovereignty controls throughout the incident lifecycle.

## Knowledge check

During a major incident, a team restores service quickly but uses undocumented privileged access and can’t prove where sensitive telemetry was processed. What is the main issue?

- **A.** Recovery took too long
- **B.** Security operations succeeded technically but failed sovereign control integrity and auditability
- **C.** Need for more encryption at rest
- **D.** Need to change cloud provider

<br>

::: zone-end
