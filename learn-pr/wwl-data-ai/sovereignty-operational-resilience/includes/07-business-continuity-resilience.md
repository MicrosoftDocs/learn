::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b1522550-758b-4f97-94bf-cc715fe157cb]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define continuity requirements for sovereign workloads

- Design resilience patterns that preserve sovereignty controls during disruption

- Distinguish availability recovery from sovereign-operating continuity

- Build a continuity testing and improvement cycle

## Why this unit matters

In sovereign environments, continuity is not only about restoring service. You must also preserve residency constraints, access governance, key-control posture, and auditability while operating in degraded or disrupted conditions.

## Continuity requirements to define first

For each critical workload, define:

- Required recovery time and recovery point objectives

- Acceptable degraded operating mode

- Dependencies that can fail without violating sovereign obligations

- Jurisdiction and data-handling constraints during failover or recovery

- Emergency access and approval model during continuity events

## Sovereign resilience design principles

- **Continuity by workload class:** higher-sensitivity workloads need stricter recovery controls and stronger evidence requirements

- **Control-preserving failover:** recovery paths must enforce the same core sovereignty guardrails

- **Dependency clarity:** identify control-plane, identity, key, network, and data dependencies explicitly

- **Evidence by design:** continuity actions must be logged and attributable for assurance review

![Diagram of sovereignty requirements guiding public, private, disconnected, and national partner cloud deployment decisions.](../media/sovereignty-deployment-decision-framework.png)

## Practical continuity operating model

1. Map critical workloads and dependencies

1. Define normal, degraded, and disruption operating modes

1. Build runbooks with scoped emergency actions and approval boundaries

1. Test technical recovery and sovereign-control integrity together

1. Track findings, close gaps, and retest on a fixed cadence

## Common gaps to avoid

- Recovery plans that restore availability but bypass key or access controls

- Untested failover paths for high-impact workloads

- No ownership for continuity evidence and post-event assurance

- Ambiguous criteria for when to escalate from connected to stricter operating models

## Recommended documentation

- Sovereign CAF guidance:<br>[/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- Sovereign controls and principles:<br>[/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Implement controls in SLZ:<br>[/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Azure Local disconnected operations (for continuity patterns):<br>[/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610](/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610)

## Key takeaway

Business continuity in sovereign cloud means recovering service **and** preserving sovereign controls under stress; resilient designs must include dependency-aware runbooks, tested degraded modes, and auditable evidence from every continuity event.

## Knowledge check

A critical sovereign workload fails over successfully, but the recovery path temporarily disables key governance controls and lacks approval records. What is the best assessment?

- **A.** Continuity succeeded because uptime was restored
- **B.** Only logging failed; continuity objective was met
- **C.** The event is acceptable if it happened during emergency mode
- **D.** Continuity is incomplete because sovereign control integrity and auditability were not maintained

::: zone-end
