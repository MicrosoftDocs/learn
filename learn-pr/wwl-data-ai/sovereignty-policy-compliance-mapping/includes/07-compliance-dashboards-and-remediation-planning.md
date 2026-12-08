::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=93250bd9-1428-46c3-b5cb-16863647eb6d]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define what a sovereign compliance dashboard must show
- Use dashboard signals to prioritize remediation by risk and impact
- Build a practical remediation plan with ownership, timelines, and evidence outputs
- Operate a continuous review cycle for control drift and compliance posture

## Why dashboards and remediation matter

Controls are never static. Even strong sovereign designs drift over time as workloads change, teams deploy new services, and policies evolve.  
Compliance dashboards provide current posture visibility; remediation planning turns that visibility into action.

## What a sovereign compliance dashboard should include

A useful dashboard should track four categories:

- **Control coverage**
  - Which required controls are implemented vs missing
  - Coverage by workload class (Public/Internal/Confidential/Secret)
- **Control effectiveness**
  - Compliant vs noncompliant policy states
  - Failed checks, recurring drift patterns, and trend direction
- **Regulatory mapping status**
  - Which obligations are fully covered
  - Which obligations are partially covered or unsupported
- **Evidence readiness**
  - Availability of required logs, approvals, test records, and exception documentation

## Data sources for dashboard signals

Use a combination of:

- **Azure Policy compliance results** (enforcement posture)
- **SLZ management-group scope posture** (inheritance and governance structure)
- **Microsoft Purview Compliance Manager** (assessment and improvement-action tracking)
- **Operational evidence systems** (audit logs, approvals, exceptions, continuity test outputs)

## Remediation prioritization model

Prioritize fixes using a simple risk matrix:

- **Critical:** Regulatory breach risk, high-impact workload, no compensating control
- **High:** Required control missing on confidential workload
- **Medium:** Partial control with compensating control in place
- **Low:** Improvement opportunity with low immediate risk

Also score by:

- Workload criticality
- Data classification
- Blast radius
- Time-to-fix effort

## Remediation plan structure

For each gap, define:

- **Issue statement** (what failed and where)
- **Regulatory/control impact** (which obligation is affected)
- **Root cause** (policy, architecture, process, ownership, tooling)
- **Remediation action**
- **Owner**
- **Due date**
- **Validation method** (how success is measured)
- **Evidence artifact** (what gets stored for audit)

This keeps remediation auditable, not just operational.

## Operating cadence

Run a recurring cycle:

1. Review dashboard posture
1. Triage new and persistent gaps
1. Execute prioritized remediation
1. Revalidate policy/compliance state
1. Archive evidence and update compliance narrative

Monthly governance review + weekly operational triage works well for most teams.

## Key documentation

- Azure Policy overview:  
  [Azure Policy overview](/azure/governance/policy/overview)
- Sovereign CAF guidance:  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [Implement Sovereign Landing Zone controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Microsoft Purview Compliance Manager:  
  [Microsoft Purview Compliance Manager overview](/purview/compliance-manager)
- Compliance Manager assessments:  
  [Microsoft Purview Compliance Manager assessments](/purview/compliance-manager-assessments)

## Key takeaway

Compliance dashboards create visibility, but sovereign assurance comes from disciplined remediation: risk-based prioritization, accountable execution, validated control restoration, and complete evidence capture.

## Knowledge check

What is the best indicator that remediation planning is effective?

- **A.** Number of dashboard widgets
- **B.** Volume of open tickets
- **C.** Reduction of high-risk compliance gaps with validated fixes and auditable evidence
- **D.** Frequency of status meetings

::: zone-end
