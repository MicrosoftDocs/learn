::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8fe7d7f9-3585-4797-bb6e-c95ba5db060f]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define an operational response governance model for sovereign incidents
- Specify the minimum evidence pack for audit-ready sovereign assurance
- Measure control effectiveness and update residual risk decisions over time

## Why this unit matters

Architecture and policy are necessary, but sovereign resilience is proven in operations. During incidents and recovery events, teams must demonstrate that decisions were governed, controls remained effective, and evidence is complete enough for internal and external assurance.

## Operational response governance model

Define governance before incidents happen:

- **Decision rights**  
  Who can declare incident levels, approve emergency actions, and authorize exceptions.
- **Escalation paths**  
  Technical escalation and sovereignty/compliance escalation must run together.
- **Exception controls**  
  Emergency deviations must be time-bound, justified, approved, and reviewable.
- **Closure criteria**  
  Incident closure requires both service recovery and sovereign control verification.

## Minimum sovereign evidence pack

For each major incident or resilience event, capture:

- Incident timeline with decision checkpoints
- Approval records for privileged and emergency actions
- Access/session traces for sensitive operations
- Policy/compliance state snapshots before and after remediation
- Exception records with rationale and expiry
- Recovery validation results
- Residual risk statement and action plan

If one of these is missing, assurance quality is incomplete.

## Control-effectiveness model

Move from “control implemented” to “control effective” using a recurring test loop:

1. Define test objective and pass/fail criteria per control
1. Execute technical and operational tests (including degraded-mode scenarios)
1. Record outcomes and evidence quality
1. Score effectiveness (effective / partially effective / ineffective)
1. Assign remediation owners and due dates
1. Re-test and update residual risk register

This creates measurable confidence instead of one-time compliance claims.

## Assurance cadence

Use a simple operating rhythm:

- **Weekly:** incident and exception evidence quality checks
- **Monthly:** control-effectiveness review and remediation tracking
- **Quarterly:** resilience scenario exercise and residual-risk recalibration

Tie all three to leadership governance reviews so risk acceptance remains explicit.

## Recommended references

- Sovereign CAF guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Data Guardian (operational oversight pattern):  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)
- Purview Compliance Manager (assurance tracking):  
  [https://learn.microsoft.com/en-us/purview/compliance-manager](/purview/compliance-manager)

## Key takeaway

Operational sovereignty is demonstrated, not declared: governed response actions, complete evidence packs, and recurring control-effectiveness testing are what turn resilience intent into audit-ready assurance.

## Knowledge check

A team resolves a high-impact incident and restores all services, but approval records and privileged-access traces are incomplete. What is the best conclusion?

- **A.** Incident is fully closed because uptime is restored  
- **B.** Assurance is incomplete because operational governance and evidence requirements were not fully met  
- **C.** No action is needed if technical root cause is fixed  
- **D.** This is acceptable for first-time incidents only

::: zone-end
