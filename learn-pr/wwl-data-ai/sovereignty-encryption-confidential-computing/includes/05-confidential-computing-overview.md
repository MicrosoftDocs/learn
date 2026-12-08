::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=6c85eea6-d051-4e8d-b8b4-1ce353e6dbe8]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what confidential computing is and why it matters for sovereignty

- Distinguish encryption at rest, in transit, and in use

- Identify common confidential computing use cases in regulated workloads

- Decide when confidential computing should be included in workload control design

## What confidential computing is

Confidential computing protects **data in use** by processing it inside hardware-based trusted execution environments (TEEs).

This adds a protection layer beyond encryption at rest and in transit.

In sovereignty terms, it helps reduce exposure risk during active processing and supports higher-assurance control requirements.

![Diagram comparing data protection at rest, in transit, and in use through attested trusted execution environments.](../media/encryption-data-states.png)

## Why it matters in sovereign architectures

Many sovereignty programs are strong on residency and key custody but weaker on runtime exposure controls.

Confidential computing addresses this by limiting access to data and code while processing is happening.

This is especially relevant for workloads with:

- Sensitive personal or regulated data

- High trust and assurance requirements

- Elevated operator/insider risk concerns

- Cross-boundary data collaboration scenarios requiring stronger runtime guarantees

## Where it fits in the control framework

Use confidential computing as part of a layered control model:

- **L1:** data residency controls

- **L2:** encryption at rest/in transit + key governance

- **L3:** encryption in use via confidential computing

It does not replace L1/L2 controls; it strengthens the overall posture for high-sensitivity workloads.

![Table mapping public, internal, confidential, and secret data to access, residency, and encryption controls.](../media/classification-control-levels.png)

## Typical workload scenarios

- Regulated analytics on sensitive records

- AI inference/training scenarios requiring stronger data-in-use protection

- Multi-party or shared processing with strict confidentiality constraints

- Critical public sector workloads requiring high assurance at runtime

## Decision guide (practical)

1. Classify workload sensitivity and regulatory obligations

1. Determine whether data-in-use exposure is in scope

1. Evaluate supported confidential-compute options for target services

1. Apply only where required by risk/obligation (minimum sufficient control)

1. Validate evidence and operational readiness

## Operational considerations

Before enabling confidential computing, confirm:

- Service and SKU support alignment

- Performance and cost impact

- Attestation and trust verification requirements

- Monitoring and incident handling updates

- Policy/guardrail integration for repeatable enforcement

## Key documentation

- [Azure confidential computing overview](/azure/confidential-computing/overview)

- [Sovereign controls and principles (L1/L2/L3 context)](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

## Key takeaway

Confidential computing is the runtime protection layer in sovereign architectures: it extends traditional encryption controls by protecting sensitive data during processing, and is applied where obligations and risk justify higher assurance.

## Knowledge check

Which statement best describes confidential computing in a sovereign control stack?

- A. It replaces residency and key management controls
- **B. It protects data in use and is typically applied as a higher-assurance layer for sensitive workloads**
- C. It is required for all workloads
- D. It is only a networking feature

**Correct answer: B**

::: zone-end
