::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=3f292ddb-0075-4676-b343-89bde2d9a1ee]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the purpose of a Sovereignty Risk & Resilience Framework
- Distinguish sovereignty risk management from standard cloud risk management
- Describe the core framework components used to assess and mitigate sovereign risk
- Apply a simple workload-first method to start a sovereignty risk assessment

## Why this framework is needed

Sovereignty decisions are often treated as architecture choices only. In practice, they are ongoing risk decisions across legal exposure, operator access, dependency concentration, continuity, and evidence assurance.  
This framework helps teams move from “which cloud model?” to “which risks are we controlling, how well, and with what resilience if conditions change?”

Example:

![Diagram of a draft impact and probability matrix showing four risk response strategies with placeholder descriptions.](../media/risk-response-framework.png)

> [!NOTE]
> This figure is preserved from the source draft and contains placeholder text. Its lower-left label is "Monitor"; the risk posture unit uses "Tolerate (with controls)". Use the accompanying explanations, not the draft quadrant labels alone, to make risk decisions.

## What the framework covers

The framework should evaluate each critical workload across five domains:

- **Jurisdiction and regulatory exposure**
- **Data and key control posture**
- **Operator access and operational transparency**
- **Dependency and concentration risk**
- **Continuity and recovery under sovereign constraints**

This aligns to the sovereign control dimensions you’ve already established and provides a repeatable risk lens for all later units.

## Core operating principles

- **Workload first, not estate first**: assess risk by workload criticality and sensitivity.
- **Minimum sufficient controls**: avoid both under-control and unnecessary over-restriction.
- **Design for disruption**: assume adverse conditions and validate continuity behavior.
- **Evidence over assertion**: every control claim should map to observable proof.
- **Residual risk transparency**: unresolved risk must be explicit, owned, and time-bound.

![Diagram connecting sovereign cloud deployment options and landing zones with shared governance, security, data, and AI services.](../media/sovereign-cloud-conceptual-architecture.svg)

## Practical assessment flow (intro level)

1. Select one high-impact workload
1. Define sovereign obligations and critical dependencies
1. Score exposure across the five domains
1. Map existing controls and identify control gaps
1. Define mitigation actions and continuity tests
1. Document residual risk and decision ownership

This process becomes the baseline method for the rest of Module 11.

## Recommended reference set

- Sovereign CAF executive strategy and decision tree:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Microsoft Sovereign Cloud overview:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/microsoft-sovereign-cloud](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in Sovereign Landing Zone:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

## Key takeaway

The Sovereignty Risk & Resilience Framework is a workload-level decision method that links sovereign requirements to measurable controls, disruption readiness, and explicit residual-risk ownership.

## Knowledge check

What is the best first step when applying a Sovereignty Risk & Resilience Framework?

- **A.** Select one critical workload and assess its sovereign risks across defined domains before choosing additional controls  
- **B.** Apply maximum restriction controls to all workloads immediately  
- **C.** Start with tool selection and reporting dashboards  
- **D.** Defer risk assessment until architecture implementation is complete

::: zone-end
