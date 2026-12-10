::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=964f9af4-cbca-4ecc-a540-1fbdc491ee57]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define sovereign risk posture options for a workload
- Apply tiering logic using impact and likelihood scores
- Translate scored risk into a defensible response decision
- Document decision rationale, ownership, and residual risk

## Why this unit matters

Scoring risk is useful, but not sufficient. Teams need a repeatable method to convert scores into clear action posture and governance decisions that leadership can approve and auditors can understand.

## Risk posture model

Use four response postures:

- **Bunker**  
  Apply maximum feasible isolation and control; used when impact is catastrophic and tolerance is near zero.
- **Mitigate strongly**  
  Keep workload operational but add strong controls and rapid remediation; used for high risk where business continuity is still required.
- **Tolerate (with controls)**  
  Accept bounded risk with compensating controls and active monitoring; used for moderate risk with manageable consequences.
- **Manage and monitor**  
  Maintain baseline controls and watch indicators; used for lower-risk scenarios.

## Tiering model

Define workload risk tier from scoring output:

- **Tier 1 (Critical):** high impact/high consequence scenarios
- **Tier 2 (High):** serious but not catastrophic exposure
- **Tier 3 (Moderate):** manageable exposure with compensating controls
- **Tier 4 (Low):** routine governance and monitoring

Use impact × likelihood thresholds consistently across workloads so decisions are comparable.

## Decision framework: from score to posture

For each scenario and workload:

1. Confirm impact and likelihood score
1. Assign risk tier
1. Select posture (Bunker / Mitigate strongly / Tolerate / Manage-monitor)
1. Define mandatory controls for that posture
1. Define prohibited exceptions for that posture
1. Set review cadence and trigger conditions for posture change

This creates a defensible chain: **score → tier → posture → controls → residual risk decision**.

## Defensible decision package

Each decision record should include:

- Scenario and workload ID
- Score and tier rationale
- Selected posture and why alternatives were rejected
- Control actions, owners, deadlines
- Residual risk statement and approving authority
- Reassessment date and escalation triggers

## Common decision errors

- Choosing posture by preference instead of score/tier
- Using “bunker” by default for all critical workloads
- Accepting residual risk without named approver
- Failing to define posture-change triggers after new events

## Recommended references

- Sovereign CAF executive strategy:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

## Key takeaway

A strong sovereign risk program does not stop at scoring; it assigns a clear response posture by tier, links that posture to specific controls, and records residual-risk decisions with explicit accountability.

## Knowledge check

A Tier 1 workload has high-impact jurisdiction and operator-access risks, but continuity requirements prevent full isolation. Which posture is typically most defensible first choice?

- **A.** Manage and monitor  
- **B.** Tolerate with controls  
- **C.** Bunker always, regardless of continuity impact  
- **D.** Mitigate strongly, with explicit control hardening and time-bound residual-risk governance

::: zone-end
