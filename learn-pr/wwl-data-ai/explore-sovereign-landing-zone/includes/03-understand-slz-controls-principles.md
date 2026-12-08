::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=0ba1a17e-50fe-4a7b-9ca5-5898f88137c9]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain SLZ controls and principles in Sovereign Public Cloud

- Apply the **L1/L2/L3** control framework to workload classes

- Understand how SLZ enforces controls through management groups and policy

- Use Microsoft documentation to guide implementation decisions

## Why controls and principles matter in SLZ

Sovereign Landing Zone (SLZ) applies sovereignty requirements as **codified guardrails**, not ad hoc settings.\
It extends Azure Landing Zone with policy-driven control layers so workloads can be governed consistently by sensitivity.

Primary references:

- SLZ overview:\
  [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- Controls and principles:\
  [Controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Implement controls in SLZ:\
  [Implement controls in SLZ](/azure/azure-sovereign-clouds/public/implement-controls-principles)

## SLZ foundational control principles

SLZ centers on three sovereignty control pillars:

- **Data residency**\
  Constrain data and deployments to approved geographies where required.

- **Encryption**\
  Enforce encryption at rest/in transit, with stronger key-control patterns where needed.

- **Confidential computing**\
  Protect data in use for higher-sensitivity workloads.

These are enforced with Azure Policy and management-group scoping.

## L1/L2/L3 control framework

Use this model to set control depth by workload sensitivity:

### L1 — Data residency

- Region/location restrictions

- Service residency validation

- Non-regional service exception handling

### L2 — Encryption at rest and in transit

- Baseline encryption enforcement

- CMK requirements for in-scope services

- Key governance and audit controls

### L3 — Encryption in use (confidential computing)

- Confidential compute-capable services/SKUs

- In-memory protection for high-sensitivity processing

- Highest control depth for restricted workloads

## How L1/L2/L3 maps to workload classes

Typical pattern:

- **Public / low sensitivity**: baseline controls, selective L1

- **Internal / confidential**: L1 + L2

- **Highly confidential / secret**: L1 + L2 + L3

SLZ enables this through management-group segmentation (for example Public, Confidential Online, Confidential Corp) and policy assignments scoped to each group.

## Control enforcement in SLZ

SLZ implementation translates principles into:

- Policy definitions and initiatives

- Management-group scoped assignments

- Compliance monitoring and remediation workflows

- Exception governance for justified deviations

This ensures controls are repeatable, auditable, and aligned to workload classification.

## Related docs (implementation and capability depth)

- Sovereign Public Cloud capabilities:\
  [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

- Data Guardian:\
  [Data Guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- External Key Management:\
  [External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)

- CAF sovereignty decision framework:\
  [CAF sovereignty decision framework](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Key takeaway

SLZ controls and principles are a **tiered enforcement model**: L1 (residency), L2 (encryption at rest/in transit), and L3 (confidential computing). The right combination is applied per workload class through policy-driven management-group governance.

## Knowledge check

A workload is classified as highly confidential and must protect data in-region, at rest, and while being processed in memory. Which SLZ control pattern is correct?

- A. L1 only
- B. L1 + L2
- **C. L1 + L2 + L3**
- D. L2 only

::: zone-end
