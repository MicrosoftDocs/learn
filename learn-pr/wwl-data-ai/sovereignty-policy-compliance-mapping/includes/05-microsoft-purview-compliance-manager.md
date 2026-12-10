::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=79644093-cf92-462a-9a9e-fb63714e05e1]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the role of Microsoft Purview Compliance Manager in a sovereign program
- Position Compliance Manager alongside Sovereign CAF and Azure Policy
- Use Compliance Manager outputs to support control evidence and audit readiness

## What role it plays in sovereign compliance

In a sovereign program, **Microsoft Purview Compliance Manager** is primarily an **assurance and evidence orchestration layer**—not the control enforcement engine.

- **Sovereign CAF** helps decide which controls are required.
- **Azure Policy / platform guardrails** enforce those controls.
- **Compliance Manager** helps map, track, and evidence compliance obligations and improvement actions.

The following diagram shows where regulatory mapping connects to landing zones, workloads, and enterprise systems.

![Diagram of sovereign deployment models connecting landing zones, workloads, enterprise systems, and data sources.](../media/regulatory-control-mapping.png)

## Where it fits in the control lifecycle

1. **Define obligations** (laws, regulations, contractual controls)
1. **Map controls** to technical/operational implementations
1. **Enforce controls** via policy and platform guardrails
1. **Assess and track** implementation status in Compliance Manager
1. **Produce evidence** for internal reviews, audits, and regulator conversations

This makes Compliance Manager a key bridge between engineering controls and compliance reporting.

## Sovereign-specific value

For sovereign use cases, Compliance Manager helps teams:

- Organize controls by assessment framework and obligation set
- Track implementation progress and ownership across teams
- Record test outcomes and improvement actions
- Maintain a structured evidence trail over time
- Improve repeatability for periodic audits and assurance reviews

## What it does not replace

Compliance Manager does **not** replace:

- Azure Policy enforcement
- SLZ/landing-zone governance design
- Workload-level architecture decisions
- Incident and continuity operating controls

It complements these by making compliance status measurable and explainable.

## Practical adoption pattern

Use Compliance Manager to:

- Create/align assessments to your sovereign obligations
- Link required controls to implemented policy/operational controls
- Assign owners and due dates for improvement actions
- Collect and maintain evidence references for each control
- Report posture trends to governance boards and auditors

## Key documentation

- Microsoft Purview Compliance Manager overview:  
  [Microsoft Purview Compliance Manager overview](/purview/compliance-manager)
- Compliance Manager assessments:  
  [Microsoft Purview Compliance Manager assessments](/purview/compliance-manager-assessments)
- Sovereign CAF guidance:  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

In sovereign compliance, Microsoft Purview Compliance Manager is the **governance evidence layer**: it tracks and demonstrates how required controls are implemented and sustained, while enforcement remains with platform guardrails and policy.

## Knowledge check

Which statement best describes Microsoft Purview Compliance Manager in sovereign compliance?

- **A.** It replaces Azure Policy and SLZ guardrails
- **B.** It is mainly used to enforce runtime resource deployment constraints
- **C.** It helps map obligations, track control implementation, and organize evidence for assurance and audit
- **D.** It is only for post-audit reporting

::: zone-end
