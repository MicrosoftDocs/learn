::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7599b12a-6559-4403-a233-8d98b75ec700]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Apply a domain-based sovereignty assessment structure
- Score risks consistently across six resilience domains
- Identify domain-specific control gaps and ownership
- Produce repeatable domain-level reporting for governance decisions

## Why this unit matters

Risk scoring becomes inconsistent when teams assess different concerns with different criteria. A domain model creates a repeatable structure so assessments are comparable across workloads and over time.

## The six assessment domains

- **Jurisdiction**  
  Legal authority, cross-border constraints, enforceability, and policy alignment.
- **Operations and continuity**  
  Recovery capability, degraded-mode operation, dependency restoration, and service sustainment under disruption.
- **Security**  
  Threat exposure, access control strength, monitoring, incident response integrity, and control hardening.
- **Data governance**  
  Data classification, residency handling, lifecycle controls, retention, and sensitive-data flow governance.
- **Cloud governance**  
  Policy-as-code coverage, exception discipline, ownership model, and control drift management.
- **AI**  
  Model/data handling risk, runtime safeguards, AI governance controls, and assurance for AI-enabled workloads.

## Domain scoring model

For each domain, assign:

- **Impact score (1–5)**
- **Likelihood score (1–5)**
- **Control maturity score (1–5)**

Then calculate a domain risk rating (for example, Impact × Likelihood, adjusted by maturity) and classify as Critical/High/Medium/Low.

This enables structured cross-domain comparisons and prioritization.

## Domain assessment workflow

1. Define workload and context boundary
1. Assess all six domains with consistent scoring criteria
1. Record supporting evidence for each domain score
1. Identify weakest-domain risks and cross-domain dependencies
1. Assign remediation owners by domain
1. Reassess at fixed cadence and after major incidents/changes

## Example domain interpretation

- High jurisdiction risk + medium cloud governance maturity may indicate policy and legal-control alignment gaps.
- High operations/continuity risk + high security maturity may indicate resilience design is weaker than security controls.
- High AI risk with low data governance maturity may signal unbounded model/data handling exposure.

The point is not only scoring each domain, but understanding interactions between them.

## Domain outputs to maintain

- Domain scorecard per workload
- Evidence references per score
- Domain risk heatmap
- Cross-domain dependency notes
- Remediation backlog with owners and target dates

## Recommended references

- Sovereign CAF guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Purview Compliance Manager:  
  [https://learn.microsoft.com/en-us/purview/compliance-manager](/purview/compliance-manager)

## Key takeaway

Using six fixed risk-and-resilience domains makes sovereignty scoring structured, repeatable, and decision-ready by ensuring every workload is assessed with the same lens and evidence expectations.

## Knowledge check

What is the primary advantage of using fixed risk and resilience domains for sovereignty assessments?

- **A.** It removes the need for workload classification  
- **B.** It guarantees all workloads get the same deployment model  
- **C.** It improves scoring consistency and comparability across workloads and assessment cycles  
- **D.** It replaces policy and control implementation work

::: zone-end
