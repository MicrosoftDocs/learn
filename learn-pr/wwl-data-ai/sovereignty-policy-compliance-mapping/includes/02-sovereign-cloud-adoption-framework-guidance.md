::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=89ecc307-87e5-453e-bf75-7f167bbe519b]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

**By the end of this unit, you’ll be able to:**

- **Explain what the Sovereign Cloud Adoption Framework (CAF) guidance is for**
- **Use the Sovereign CAF decision flow to choose the right deployment model**
- **Translate sovereignty requirements into actionable governance and control decisions**
- **Define the minimum policy and evidence baseline needed before onboarding workloads**

## What this guidance is

The Sovereign CAF guidance gives organizations a structured path to adopt Microsoft Sovereign Cloud without over-restricting everything by default.  
It emphasizes workload-based decisions, shared responsibility, and long-term operational governance.

![Diagram of the cloud value curve, comparing scalability, innovation, and resilience with increasing sovereignty control.](../media/sovereign-caf-guidance.png)

**Primary guidance:**

- [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Core principle

Use the least restrictive model that still satisfies mandatory sovereignty requirements.  
This preserves cloud value (speed, resilience, innovation) while meeting legal and operational obligations.

![Flowchart for selecting a sovereign deployment model based on workload requirements, infrastructure control, and connectivity.](../media/sovereign-caf-decision-flow.png)

## Sovereign CAF decision flow (practical summary)

1. **Define sovereignty requirements**  
   Identify obligations for data residency, confidentiality, key control, operator oversight, and continuity.
1. **Assess whether standard Azure controls are sufficient**  
   If yes, use standard Azure governance/security patterns.
1. **Apply Sovereign Public Cloud controls when stronger controls are needed**  
   Use policy, guardrails, and sovereignty capabilities.
1. **Escalate to Sovereign Private Cloud only when local infrastructure control is required**  
   Choose connected or disconnected depending on dependency tolerance.
1. **Use National Partner Cloud where national/local operator independence is mandated**

## What “adoption guidance” means in practice

Before onboarding workloads, define:

- Architecture baseline (target deployment model per workload class)
- Governance baseline (policy scopes, exceptions, ownership)
- Operational baseline (incident and continuity model)
- Evidence baseline (what proof is required for audit/regulator review)

Without these four baselines, sovereignty becomes inconsistent and hard to sustain.

## How this links to Azure Policy and compliance mapping

Sovereign CAF tells you what decisions to make.  
Azure Policy and compliance mapping implement how those decisions are enforced and proven.

So in this module flow:

- Decision and adoption guidance
- Policy enforcement patterns and compliance mapping execution

## Recommended reference set

- Sovereign CAF executive strategy (decision tree + adoption model):  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Microsoft Sovereign Cloud overview:  
  [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- Sovereign Public Cloud controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Sovereign Landing Zone overview:  
  [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

## Key takeaway

Sovereign CAF guidance is a decision framework: define workload requirements first, choose the minimum sufficient deployment/control model, and establish governance and evidence standards before workload onboarding.

## Knowledge check

A workload has residency and operator-audit requirements, but no mandate for customer-owned infrastructure. Which path is most aligned to Sovereign CAF guidance?

- **A.** Move all workloads to disconnected private cloud
- **B.** Start with Sovereign Public Cloud controls and escalate only if requirements can’t be met
- **C.** Use National Partner Cloud by default
- **D.** Delay governance decisions until after deployment

::: zone-end
