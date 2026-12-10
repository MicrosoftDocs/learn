::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=bae78278-dc74-4700-8e55-e22ec8dee887]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain how US compliance overlays shape workload placement decisions
- Distinguish control overlays (FedRAMP, DoD IL, CJIS/ITAR-style) from core architecture choices
- Map obligations to workload controls at a high level without over-prescribing implementation
- Produce a defensible obligation → control → evidence decision record

## Why this unit matters

US public-sector and regulated workloads are not selected by cloud preference alone. They are selected by obligation fit. Compliance overlays define required control depth, evidence expectations, and operational constraints that influence where and how a workload should run.

This unit provides a high-level method to apply those overlays consistently in workload decisions.

## What “compliance overlays” means

A compliance overlay is a requirement layer applied to a workload that tightens baseline controls. In this unit, use overlays as decision inputs:

- **FedRAMP-style overlay**  
   Focuses on standardized security control baselines, assessment rigor, and continuous monitoring expectations.
- **DoD IL-style overlay**  
   Adds mission-driven control expectations tied to workload sensitivity, boundary protection, and operational assurance.
- **CJIS-style overlay**  
   Emphasizes criminal justice information safeguards, access governance, auditing discipline, and agency policy alignment.
- **ITAR-style overlay**  
   Emphasizes export-control handling, access restrictions, and operational boundaries for controlled technical data.

These overlays are not interchangeable. A workload might require one, several, or none depending on obligations.

## Workload decision method with overlays

Apply this sequence for each workload:

1. **Identify governing obligations**  
   Confirm legal, regulatory, contractual, and agency-specific requirements.
1. **Define the required control outcomes**  
   Translate obligations into high-level control outcomes (identity, boundary, encryption, logging, operations, continuity).
1. **Assess deployment-model fit**  
   Determine which cloud model can satisfy required outcomes with acceptable residual risk.
1. **Map controls to enforceable mechanisms**  
   Use policy, access control, key governance, monitoring, and operational standards appropriate to the workload.
1. **Define evidence requirements**  
   Record what proof is needed for audit/review (control status, access trails, monitoring results, exceptions, remediation).

## High-level mapping patterns (obligation → decision impact)

- **FedRAMP-style**: pushes stronger baseline standardization and continuous control evidence
- **DoD IL-style**: pushes stricter boundary/assurance decisions and mission continuity posture
- **CJIS-style**: pushes tighter identity, auditing, and procedural control alignment
- **ITAR-style**: pushes stricter data/access boundary decisions and handling controls

Use these as directional decision drivers, not as a substitute for formal compliance interpretation.

## Common mistakes to avoid

- Treating a compliance label as architecture by itself
- Applying one overlay pattern to all workloads regardless of data/mission profile
- Choosing deployment first and mapping obligations later
- Producing control statements without measurable evidence expectations
- Confusing high-level course guidance with legal/compliance determination

## Minimum decision artifacts

For each workload, capture:

- Applicable overlays and rationale
- Required control outcomes by domain
- Deployment-model fit decision with alternatives considered
- Control implementation owners (platform, security, operations)
- Evidence plan and review cadence
- Residual risk and approval authority

## Recommended references

- Sovereign CAF executive strategy (decision framing)  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereignty architecture and governance guidance  
  [Sovereignty architecture and governance guidance](/azure/cloud-adoption-framework/sovereignty/azure-landing-zone-architecture-governance)
- Sovereignty operational standards guidance  
  [Sovereignty operational standards guidance](/azure/cloud-adoption-framework/sovereignty/operational-standards)
- Microsoft Purview Compliance Manager assessments  
  [Microsoft Purview Compliance Manager assessments](/purview/compliance-manager-assessments)
- Azure Government documentation hub  
  [Azure Government documentation](/azure/azure-government/)

## Key takeaway

US compliance overlays should be used as structured decision inputs that map obligations to control outcomes, deployment fit, and auditable evidence—so workload choices are defensible, repeatable, and risk-aware.

## Knowledge check

What is the best way to use FedRAMP, DoD IL, CJIS, and ITAR-style requirements in workload decisions?

- **A.** Choose a cloud model first, then align controls later if gaps appear
- **B.** Treat overlay names as direct architecture patterns and apply them unchanged to every workload
- **C.** Translate each workload’s applicable overlays into required control outcomes, assess deployment-model fit, and define evidence before approval
- **D.** Handle overlays only during audit preparation, not during design

::: zone-end
