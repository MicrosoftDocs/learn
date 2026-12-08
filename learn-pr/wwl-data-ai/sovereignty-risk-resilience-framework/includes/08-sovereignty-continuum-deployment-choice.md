::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=89b21961-d0aa-47e5-b46e-fdd5889ac684]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the sovereignty continuum as a workload-level decision model
- Connect risk outcomes to deployment model selection
- Distinguish when to use Sovereign Public, Sovereign Private, and disconnected patterns
- Document deployment decisions with residual-risk rationale

## Why this unit matters

Sovereignty architecture is not a one-time platform choice for the whole organization. It is a workload-level decision on a continuum, based on risk, criticality, and continuity requirements. The same enterprise can legitimately use multiple models at once.

## The continuum model

![Diagram of Microsoft Sovereign Cloud public, private, and partner capabilities across the sovereignty continuum.](../media/microsoft-sovereign-cloud-continuum.jpeg)

Use the continuum in this order of consideration:

1. **Sovereign Public Cloud**  
   Default starting point when required controls can be enforced with policy, governance, key management, and operational oversight.
1. **Sovereign Private Cloud (connected)**  
   Use when stronger local infrastructure and operations control is required, while maintaining connected management capabilities.
1. **Sovereign Private Cloud (disconnected pattern)**  
   Use when regulatory/security/operational conditions require sustained operation without public-cloud dependency.

The decision is not “most restrictive wins.” It is “minimum sufficient model that satisfies mandatory risk and control outcomes.”

## Risk-to-model decision logic

For each workload:

1. Confirm risk tier and posture from Unit 6
1. Validate whether mandatory controls are achievable in Sovereign Public Cloud
1. If not, test connected Sovereign Private Cloud against unmet controls
1. If continuity/isolation mandates still remain unmet, evaluate disconnected pattern
1. Record residual risks and escalation triggers

## Practical mapping examples

- **Tier 2 with strong residency + operator oversight needs, no isolation mandate**  
  Typical choice: **Sovereign Public Cloud** with strengthened controls.
- **Tier 1 with strict infrastructure sovereignty and local operations requirements**  
  Typical choice: **Sovereign Private Cloud (connected)**.
- **Tier 1 with persistent no-connectivity operational requirement**  
  Typical choice: **Disconnected Sovereign Private pattern**.

## Decision criteria to make explicit

Document these for every deployment decision:

- Workload criticality and data sensitivity
- Jurisdictional/legal constraints
- Operator access governance requirements
- Key/certificate custody requirements
- Dependency tolerance and degraded-mode expectations
- Evidence obligations (audit/regulator)

## Common mistakes

- Selecting one model for all workloads
- Jumping directly to disconnected patterns without proving need
- Choosing model before risk scoring and posture selection
- Failing to define triggers for future model escalation/de-escalation

## Recommended references

- Sovereign CAF decision tree and guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Microsoft Sovereign Cloud overview:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/microsoft-sovereign-cloud](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- Sovereign Private Cloud overview:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- Azure Local disconnected operations overview:  
  [https://learn.microsoft.com/en-us/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610](/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610)

## Key takeaway

Deployment choice must be a risk-driven workload decision on the sovereignty continuum: start with Sovereign Public, escalate to Sovereign Private or disconnected patterns only when scored risks and mandatory control requirements require it.

## Knowledge check

A workload is Tier 1, requires local operational control, but does not require full disconnection from public cloud. Which choice is most defensible first?

- **A.** Sovereign Public Cloud only  
- **B.** Disconnected pattern immediately  
- **C.** National Partner Cloud by default  
- **D.** Sovereign Private Cloud (connected), with defined triggers for further escalation if needed

::: zone-end
