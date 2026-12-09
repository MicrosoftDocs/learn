::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=9c808c6c-85eb-41a0-886b-1c3f2a67ee11]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define capacity requirements for sovereign workloads

- Identify capacity risks that can impact security, compliance, and continuity

- Build a capacity planning model that includes normal and disruption modes

- Establish a governance cycle for capacity risk monitoring and mitigation

## Why capacity planning is a sovereignty issue

In sovereign environments, capacity shortfalls can force unsafe decisions: delayed recovery, control bypasses, or emergency architecture changes. Capacity planning therefore supports not only performance and uptime, but also sovereign control integrity and auditability.

## What to plan for

For each critical workload, plan capacity across:

- Compute (steady state, peak, failover, degraded mode)

- Storage (growth, backup, retention, recovery windows)

- Network (throughput, segmentation, latency-sensitive paths)

- Security tooling overhead (logging, monitoring, analytics pipelines)

- Control-plane and governance services needed during incidents

## Capacity risk categories

Track risks in four groups:

- **Demand risk:** workload growth outpaces planned capacity

- **Dependency risk:** upstream/downstream platform limits constrain recovery

- **Concentration risk:** too many critical workloads share the same constrained resources

- **Recovery risk:** failover targets exist but don’t have enough headroom for real events

## Practical planning approach

1. Classify workloads by criticality and sovereignty impact

1. Establish baseline and peak profiles per workload

1. Model disruption scenarios (region/service/network constraints)

1. Reserve capacity for incident operations and recovery mode

1. Define trigger thresholds and escalation actions

1. Test assumptions through drills and update forecasts regularly

The following diagram shows capacity domains (compute, storage, network) and scale limits.

![Diagram of Azure Local hyperconverged architecture with Storage Spaces Direct, Azure services, and a scale of 1 to 16 machines.](../media/azure-local-hyperconverged-architecture.png)

And this compares capacity-risk patterns for larger SAN-backed deployments.

![Diagram of Azure Local disaggregated architecture with SAN storage, Azure services, and a scale of 1 to 64 machines.](../media/azure-local-disaggregated-architecture.png)

## Capacity governance model

A strong governance rhythm includes:

- Monthly trend review (utilization, growth, hotspots)

- Quarterly scenario review (new risks, dependency changes)

- Trigger-based response playbooks (when to scale, isolate, reprioritize)

- Evidence capture for planning decisions and risk acceptances

## Common mistakes

- Planning only for average utilization, not stress conditions

- Ignoring security/monitoring overhead in sizing models

- Treating failover capacity as guaranteed without validation

- Not linking capacity triggers to operational runbooks and approvals

## Recommended documentation

- Sovereign CAF guidance:<br>[/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- Sovereign controls and principles:<br>[/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Azure Local overview (capacity context for private scenarios):<br>[/azure/azure-local/overview?view=azloc-2610](/azure/azure-local/overview?view=azloc-2610)

- Hyperconverged deployment overview:<br>[/azure/azure-local/overview/hyperconverged-overview?view=azloc-2610](/azure/azure-local/overview/hyperconverged-overview?view=azloc-2610)

- Disaggregated deployment overview:<br>[/azure/azure-local/overview/disaggregated-overview?view=azloc-2610](/azure/azure-local/overview/disaggregated-overview?view=azloc-2610)

## Key takeaway

Capacity planning in sovereign environments is risk management: you must size for continuity and control integrity under stress, not only for normal demand.

## Knowledge check

A team sized a critical sovereign workload for average demand only. During an incident, recovery succeeded partially but logging and governance controls degraded due to resource exhaustion. What is the most accurate conclusion?

- **A.** Capacity planning was incomplete because it did not include disruption-mode and control-overhead requirements
- **B.** The plan is acceptable because core application traffic recovered
- **C.** The issue is only a monitoring configuration problem
- **D.** Capacity planning is unrelated to sovereignty controls

<br>

::: zone-end
