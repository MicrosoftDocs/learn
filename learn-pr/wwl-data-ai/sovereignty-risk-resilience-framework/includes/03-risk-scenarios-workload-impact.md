::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=100917e3-9362-4e2c-9ba4-e317cadaeb88]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Build a practical sovereignty risk scenario taxonomy
- Classify workloads by criticality and sovereign impact
- Apply a consistent impact scoring model
- Prioritize mitigation based on risk severity and business consequences

## Why this unit matters

Sovereign resilience improves when teams stop using generic “high/medium/low risk” labels and instead define explicit scenario types with measurable workload impact. This gives a common language for architecture, operations, compliance, and leadership decisions.

## Scenario taxonomy for sovereignty risk

Use these six scenario classes:

- **Jurisdiction and legal compulsion scenarios**  
  Events where legal authority, cross-border constraints, or policy mandates affect control decisions.
- **Operator access and governance scenarios**  
  Unauthorized, weakly governed, or insufficiently auditable privileged operations.
- **Data boundary and confidentiality scenarios**  
  Data residency drift, unauthorized data movement, or in-use exposure of sensitive workloads.
- **Key and cryptographic control scenarios**  
  Key custody weaknesses, unavailable key services, or cryptographic governance failure.
- **Dependency and concentration scenarios**  
  Single points of failure across control plane, identity, networking, platform, or providers.
- **Continuity and disruption scenarios**  
  Outages, degraded connectivity, or geopolitical disruptions that challenge sovereign operating requirements.

## Workload criticality model

Score each workload across three axes:

- **Mission criticality:** business/public impact if service is degraded or unavailable
- **Sovereignty sensitivity:** legal/regulatory exposure and control strictness required
- **Recoverability pressure:** tolerance for delay, degraded mode, or control relaxation

A simple tiering model works well:

- **Tier 1:** mission-critical + high sovereignty sensitivity
- **Tier 2:** important + moderate sovereignty sensitivity
- **Tier 3:** lower criticality or lower sovereignty sensitivity

## Impact scoring model

Use a 1–5 score for each scenario against each workload in four dimensions:

- **Service impact** (availability/functional disruption)
- **Compliance impact** (regulatory/contractual breach risk)
- **Trust impact** (public/customer confidence damage)
- **Recovery complexity** (effort and time to restore with controls intact)

Then calculate:

- **Impact score** = average (or weighted average) of the four dimensions
- **Likelihood score** = 1–5 based on threat and exposure context
- **Risk rating** = Impact × Likelihood

Example thresholds:

- **16–25:** Critical
- **9–15:** High
- **4–8:** Medium
- **1–3:** Low

## Prioritization rules

Prioritize remediation in this order:

1. Tier 1 workloads with Critical/High ratings
1. Risks that can cause both service disruption and compliance breach
1. Risks with high concentration/dependency blast radius
1. Risks with weak evidence or unclear control ownership

## Outputs to produce

For each workload, create:

- Scenario register (taxonomy category + description)
- Criticality tier and rationale
- Impact and likelihood scores with owners
- Current controls, control gaps, and mitigation actions
- Residual risk statement and review date

## Recommended references

- Sovereign CAF decision model:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

A strong Sovereignty Risk & Resilience program starts with explicit scenario taxonomy and consistent workload impact scoring, so mitigation priorities are evidence-based, comparable, and actionable.

## Knowledge check

Which approach best supports sovereign risk prioritization across many workloads?

- **A.** Use one global risk score per business unit  
- **B.** Score only technical outage impact and ignore compliance exposure  
- **C.** Rate scenarios qualitatively without workload tiering  
- **D.** Use a scenario taxonomy plus workload criticality tiers and impact/likelihood scoring per workload

::: zone-end
