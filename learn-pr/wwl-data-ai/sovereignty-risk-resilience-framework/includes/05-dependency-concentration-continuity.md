::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=ec17bbb2-897a-4335-802d-8b0691e6fca7]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Identify control-plane and data-plane dependencies in sovereign workloads
- Detect concentration risk and failure domains before incidents occur
- Design degraded-mode operations that preserve critical controls
- Define recovery patterns that restore service and sovereign integrity together

## Why this unit matters

Most sovereign outages are not single-component failures. They are dependency-chain failures where one constrained service causes broader control or service breakdown. Resilience design must therefore focus on dependency clarity, concentration reduction, and controlled degraded operation.

## Dependency mapping model

Map dependencies in two layers:

- **Control plane dependencies**  
  Identity, policy, management interfaces, key services, operator workflows, governance tooling.
- **Data plane dependencies**  
  Application runtime, storage, messaging, network paths, data replication/processing flows.

For each workload, document which dependencies are mandatory for normal operations and which are mandatory for safe degraded operations.

![Diagram of Foundry Local on Azure Arc-enabled Kubernetes showing control-plane APIs, inference, model downloads, and a local model cache.](../media/sovereign-workload-dependencies.svg)

![Diagram connecting sovereign cloud deployment options and landing zones with shared governance, security, data, and AI services.](../media/sovereign-cloud-conceptual-architecture.svg)

## Concentration and failure domains

Assess concentration risk across:

- Shared identity and access dependencies
- Shared key/certificate dependencies
- Shared network segments or gateways
- Shared management/control services
- Shared infrastructure clusters or regions

Define failure domains explicitly (component, cluster, region, provider/operator function). A domain is unacceptable if one failure can break both availability and sovereign controls for multiple critical workloads at once.

## Degraded-mode design

Design a deliberate degraded mode rather than improvised emergency behavior.

Degraded mode should specify:

- Which capabilities remain available
- Which noncritical features are disabled
- Which controls remain mandatory (access approval, key governance, audit logging)
- Which temporary exceptions are allowed and how they are approved and time-limited

A degraded mode that removes critical governance controls is not sovereign-resilient.

## Recovery design under sovereign constraints

Recovery plans should include:

- **Recovery objectives** (service + control objectives)
- **Dependency restoration order** (control plane and data plane)
- **Control-preserving failover criteria**
- **Validation checks before return to normal operations**
- **Post-recovery assurance evidence collection**

Success criteria should include both uptime restoration and control integrity restoration.

## Practical design workflow

1. Build dependency map (control/data plane)
1. Score concentration risk and blast radius
1. Define failure-domain scenarios
1. Design degraded-mode operating profile
1. Test recovery paths against sovereign control requirements
1. Record residual dependency risk and mitigation roadmap

## Common design gaps

- Treating control-plane services as “out of scope” for continuity design
- Testing failover for app traffic only, not governance controls
- No explicit dependency restoration sequence
- Hidden concentration in key or identity services
- Degraded mode documented, but not exercised

## Recommended references

- Sovereign CAF guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Azure Local disconnected operations (continuity context):  
  [https://learn.microsoft.com/en-us/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610](/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610)

## Key takeaway

Sovereign resilience depends on explicit control-plane/data-plane dependency mapping, reduced concentration risk, and recovery designs that maintain governance integrity as rigorously as service availability.

## Knowledge check

A workload has tested application failover, but identity and key dependencies in the recovery path are untested and share a single failure domain. What is the best assessment?

- **A.** Resilience is complete because application traffic recovered in tests  
- **B.** Only documentation is missing; technical design is sufficient  
- **C.** Concentration and control-plane dependency risk remain unresolved, so sovereign continuity design is incomplete  
- **D.** This is acceptable for Tier 1 workloads if degraded mode exists

::: zone-end
