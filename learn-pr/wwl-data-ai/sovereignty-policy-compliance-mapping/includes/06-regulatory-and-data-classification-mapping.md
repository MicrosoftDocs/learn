::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=534573a7-6f86-4158-a1bd-f299ddf4a07c]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Map regulatory obligations to data classification levels
- Translate classifications into sovereignty control requirements
- Link control requirements to enforceable policy and governance artifacts
- Produce a traceable mapping model for audit and assurance

## Why this mapping matters

Most compliance failures happen in the gap between regulation language and technical implementation.  
Regulatory and data classification mapping closes that gap by turning obligations into enforceable workload controls.

The following diagram shows where regulatory mapping connects to landing zones, workloads, and enterprise systems.

![Diagram of sovereign deployment models connecting landing zones, workloads, enterprise systems, and data sources.](../media/regulatory-control-mapping.png)

## Step 1: Build the regulatory obligation catalogue

Start by listing the obligations that affect your workloads, for example:

- Residency/jurisdiction requirements
- Confidentiality and encryption requirements
- Access control and auditability requirements
- Retention, deletion, and evidence obligations
- Continuity and resilience obligations

This becomes your control requirement source of truth.

## Step 2: Define your data classification model

Use a practical model (for example):

- **Public**
- **Internal**
- **Confidential**
- **Secret / Highly Restricted**

For each class, define impact and handling expectations (confidentiality, availability, jurisdiction sensitivity, operational restrictions).

## Step 3: Map obligations to data classes

Create a mapping matrix:

- Which obligations apply to each class?
- Which are mandatory vs conditional?
- Which require additional approval if unmet?

Example pattern:

- **Public:** baseline controls, minimal sovereignty constraints
- **Internal:** baseline + selected residency/governance controls
- **Confidential:** strict residency + stronger encryption + tighter operator controls
- **Secret:** highest control depth including stronger in-use protections and strict evidence requirements

## Step 4: Map classes to sovereign control layers

Translate each class into required control depth across:

- Data residency
- Data confidentiality (at rest/in transit/in use)
- Operator access and auditing
- Policy and governance
- Business continuity

This is your class-to-control contract.

## Step 5: Map controls to enforcement mechanisms

For each required control, define:

- **How it is enforced** (policy initiative/guardrail/operational process)
- **Where it is enforced** (management group, subscription, workload scope)
- **How it is evidenced** (logs, policy status, assessments, approvals)

This is where Sovereign CAF decisions and Azure Policy meet compliance execution.

## Step 6: Maintain traceability

Your mapping should support bidirectional traceability:

- Regulation → data class → control → policy/process → evidence
- Evidence gap → missing control → affected class → affected regulation

This makes audits faster and improves remediation quality.

## Recommended artifacts

Produce and maintain:

- Regulatory obligations register
- Data classification policy
- Class-to-control mapping matrix
- Control-to-policy mapping register
- Evidence catalogue and ownership model

## Key documentation

- Sovereign CAF guidance:  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [Implement Sovereign Landing Zone controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Azure Policy overview:  
  [Azure Policy overview](/azure/governance/policy/overview)
- Well-Architected data classification guidance:  
  [Well-Architected data classification guidance](/azure/well-architected/security/data-classification)
- Purview Compliance Manager:  
  [Microsoft Purview Compliance Manager overview](/purview/compliance-manager)

## Key takeaway

Regulatory and data classification mapping is the backbone of sovereign compliance: it converts obligations into class-based controls, enforces them through policy and governance, and proves them with traceable evidence.

## Knowledge check

What is the most important output of regulatory and data classification mapping?

- **A.** A list of Azure services
- **B.** A traceable chain from regulation requirements to enforceable controls and evidence
- **C.** A single global policy applied to all workloads
- **D.** A one-time assessment report

## Key takeaway

Regulatory and data classification mapping is the backbone of sovereign compliance: it converts obligations into class-based controls, enforces them through policy and governance, and proves them with traceable evidence.

::: zone-end
