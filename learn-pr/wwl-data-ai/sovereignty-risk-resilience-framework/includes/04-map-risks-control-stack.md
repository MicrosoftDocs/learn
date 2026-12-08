::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=1beffcef-8061-487a-af8d-d36c3b43061a]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Map sovereignty risk scenarios to the five control domains
- Select control depth by workload criticality and risk severity
- Identify control gaps and compensating controls
- Produce a traceable risk-to-control mapping artifact

## Why this unit matters

Risk identification alone does not improve resilience. The practical value comes from mapping each material risk to enforceable controls, clear owners, and verifiable evidence. This unit defines that translation method.

## The sovereignty control stack

Use these five domains:

- **Residency**
- **Confidentiality**
- **Operator oversight**
- **Governance**
- **Continuity**

Each risk scenario should map to one primary domain and, where needed, one or more secondary domains.

## Step-by-step mapping method

1. **Take one risk scenario** from your scenario register
1. **Assign primary control domain** (the domain that most directly mitigates the risk)
1. **Assign supporting domains** (additional controls needed to close exposure)
1. **Set control depth** (baseline / strengthened / strict) by workload criticality
1. **Define control owner** (platform, security, ops, compliance, product)
1. **Define evidence signal** (policy state, logs, approvals, tests, assessment outputs)
1. **Rate residual risk** after control implementation

## Example mappings

- **Cross-border data movement risk**  
  Primary: Residency  
  Supporting: Governance, continuity  
  Typical controls: region restrictions, service usage constraints, exception governance, failover boundary checks
- **Privileged operator misuse risk**  
  Primary: Operator oversight  
  Supporting: Governance, confidentiality  
  Typical controls: JIT access, approval workflow, tamper-evident logging, post-event review
- **Sensitive data processing exposure risk**  
  Primary: Confidentiality  
  Supporting: Governance  
  Typical controls: CMK/Managed HSM/EKM as required, confidential computing, policy enforcement
- **Control drift risk**  
  Primary: Governance  
  Supporting: Operator oversight  
  Typical controls: policy initiatives, compliance dashboards, remediation SLAs, exception expiry
- **Disruption and recovery failure risk**  
  Primary: Continuity  
  Supporting: Residency, governance  
  Typical controls: degraded-mode runbooks, dependency failover tests, control-preserving recovery criteria

## Control depth guidance

Use workload criticality and risk score to set depth:

- **Tier 1 / critical-high risk:** strict controls in all relevant domains
- **Tier 2 / medium-high risk:** strengthened controls with compensating measures
- **Tier 3 / moderate-low risk:** baseline controls with monitoring

Avoid maximum controls everywhere; use minimum sufficient controls that demonstrably reduce risk.

## Mapping artifact to produce

Create a “Risk-to-Control Stack Matrix” with columns:

- Scenario ID
- Workload tier
- Primary domain
- Supporting domains
- Selected controls
- Owner
- Evidence source
- Residual risk rating
- Target remediation date

This matrix becomes the backbone for governance reviews and audit narrative.

## Recommended references

- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Sovereign CAF decision guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Data Guardian (operator oversight reference):  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)
- External Key Management (confidentiality depth reference):  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/external-key-management](/azure/azure-sovereign-clouds/public/external-key-management)

## Key takeaway

Effective sovereignty resilience comes from explicit risk-to-control mapping across residency, confidentiality, operator oversight, governance, and continuity, with defined ownership and verifiable evidence for each control decision.

## Knowledge check

A team mapped a high-risk operator access scenario only to governance dashboards, without access workflow controls or session-level evidence. What is the key issue?

- **A.** Correct mapping; dashboards are sufficient for high-risk scenarios  
- **B.** The scenario should map primarily to operator oversight with supporting governance controls and audit evidence  
- **C.** The scenario should map only to residency controls  
- **D.** The mapping should be deferred until annual audit

::: zone-end
