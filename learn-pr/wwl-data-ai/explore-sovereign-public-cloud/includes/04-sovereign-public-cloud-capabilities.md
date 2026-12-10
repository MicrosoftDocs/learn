::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=e8a8e3a7-1b20-4f84-b163-108b496ede47]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

After completing this unit, you can:

- Describe the core Sovereign Public Cloud capability areas

- Explain how sovereign controls are applied to workloads

- Compare key management options: **customer-managed keys (CMK)**, **Managed Hardware Security Module (HSM)**, and **external key management (EKM)**

- Explain the role of **Data Guardian**

- Describe why **Sovereign Control Panel (preview)** is relevant for posture visibility

## Why these capabilities matter

Sovereign Public Cloud capabilities help organizations keep hyperscale cloud benefits while adding targeted controls for sovereignty requirements.

The goal isn't maximum restriction by default; it’s selecting the right controls per workload and proving they're operating effectively.

## Core sovereign control capabilities

### Data residency controls

Residency controls help constrain in-scope data to approved geographies and enforce deployment boundaries through policy and architecture guardrails.

### Data confidentiality controls

Confidentiality combines encryption at rest, in transit, and in use (including confidential computing where required) to reduce exposure during storage, transfer, and processing.

### Operator access and transparency controls

These controls govern and audit operational access to sensitive environments.

**Data Guardian** is key here:

- Adds stronger regional oversight for specific operational access scenarios

- Supports human approval/monitoring workflows

- Produces tamper-evident audit records for accountability

### Policy and governance controls

Policy-as-code and landing-zone patterns codify sovereignty requirements so control enforcement is repeatable and measurable across workloads.

### Continuity-aligned controls

Capabilities are applied with operational resilience in mind so workloads can maintain required control posture during incidents and disruption.

## Key management options: CMK, Managed HSM, and EKM

Key sovereignty is a control-depth decision. Use the least restrictive option that satisfies obligations:

- **CMK (Customer-Managed Keys)**
  Customer controls key lifecycle for supported services; suitable for many regulated workloads.

- **Managed HSM (mHSM)**
  Stronger key custody posture with dedicated HSM-backed control, used when higher assurance is needed.

- **EKM + Managed HSM**
  For scenarios with hard requirements to keep key material/control outside standard cloud boundary patterns; highest operational complexity and should be used when explicitly mandated.

Start with CMK. Move to Managed HSM for stronger assurance. Use EKM only when legal or contractual requirements mandate that extra separation model.

## Sovereign Control Panel

**Sovereign Control Panel (SCP)** is highly relevant for this unit because it provides a consolidated view of sovereignty posture signals.

Why it matters:

- Helps centralize visibility of sovereign control status

- Supports governance and review workflows across teams

- Improves readiness for audits by making posture gaps easier to detect and track

As preview capabilities evolve, use Sovereign Control Panel to support posture visibility and assurance alongside your policy and evidence processes.

## Applying capabilities to workloads

For each workload:

1. Define sovereignty obligations

1. Select required control depth (residency, confidentiality, operator oversight, governance, continuity)

1. Choose key management option (CMK/mHSM/EKM) based on mandate and risk

1. Implement controls through guardrails

1. Track posture and evidence (including SCP where applicable)

## Key takeaway

Sovereign Public Cloud capabilities work best as a layered control system: apply residency, confidentiality, operator transparency (including Data Guardian), policy guardrails, and right-sized key management (CMK, Managed HSM, EKM when mandated), then monitor posture through tools such as Sovereign Control Panel.

## Knowledge check

A workload requires strong auditability of provider operational access and enhanced customer key control, but has no explicit mandate for externalized key custody. Which combination is best?

- A. Data residency only
- B. Data Guardian + CMK baseline, with Managed HSM if higher key assurance is required
- C. EKM by default for all workloads
- D. Private cloud migration before applying public-cloud controls

**Correct answer: B**

::: zone-end
