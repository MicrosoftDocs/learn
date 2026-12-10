::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=19639844-4797-4ed6-9b21-23c947c78846]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what External Key Management (EKM) is in Microsoft Sovereign Public Cloud

- Distinguish **CMK**, **Managed Hardware Security Module (HSM)**, and **EKM** options

- Identify when EKM is required versus when it adds unnecessary complexity

- Describe key operational and governance considerations for EKM deployments

## What external key management is

**External Key Management (EKM)** is a model where encryption key material is generated, stored, and controlled outside standard cloud key custody, while still being used to protect cloud workloads.

In Microsoft Sovereign Public Cloud, EKM is used for scenarios where legal, regulatory, or contractual requirements mandate stronger separation of cloud operations from key control.

Primary reference:

[External key management](/azure/azure-sovereign-clouds/public/external-key-management)

## Where EKM fits in the key sovereignty spectrum

Use key options by required control depth:

- **CMK (customer-managed keys)**
  Customer controls key lifecycle in supported services. Suitable for many regulated workloads.

- **Managed HSM (mHSM)**
  Stronger assurance and dedicated HSM-backed custody model.

- **EKM (with Managed HSM integration pattern)**
  Highest separation model for hard mandates around external key control/custody.

**Guiding principle:** Start with the least restrictive option that meets requirements. Use EKM when explicitly mandated.

## When to use EKM

Use EKM when one or more of these are true:

- Regulation requires key material custody outside standard cloud boundary patterns

- Contractual terms mandate externally controlled key operations

- Sovereignty policy requires strict cryptographic separation from platform operations

If these conditions are absent, CMK or Managed HSM is usually the better balance of control, resilience, and operational overhead.

## EKM implementation considerations (overview)

Design areas to address before adoption:

- **Availability and performance trade-offs**
  Externalized key operations can add latency and dependency complexity.

- **Operational ownership**
  Clear ownership for external HSM operations, lifecycle, rotation, incident response.

- **Resilience and continuity**
  Define failure modes and recovery paths for key-access dependencies.

- **Governance and evidence**
  Maintain auditable records for key operations, approvals, and exception handling.

- **Service compatibility**
  Validate workload service support and architecture fit before committing.

## Decision workflow for architects

For each workload:

1. Classify data sensitivity and sovereignty obligations

1. Determine required key custody depth

1. Validate whether CMK satisfies the requirement

1. If not, evaluate Managed HSM

1. Adopt EKM only where hard requirements remain unmet

1. Document residual risk, continuity model, and evidence plan

## Common mistakes to avoid

- Choosing EKM as a default “most secure” option for all workloads

- Ignoring latency/availability impact of external key dependencies

- Skipping operational readiness for key lifecycle and incident handling

- Implementing EKM without clear audit/evidence ownership

## Key takeaway

External Key Management is a specialized sovereignty control for workloads with **explicit external key custody mandates**. It should be adopted deliberately, with clear justification, operational readiness, and evidence governance.

## Knowledge check

A workload has strict encryption requirements, but no explicit legal or contractual mandate for external key custody. What is the best starting choice?

- A. EKM for all services
- B. Managed HSM or CMK based on required assurance, escalating to EKM only if mandated
- C. Platform-managed keys only
- D. Delay key strategy until post-production

**Correct answer: B**

::: zone-end
