::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=441e454b-ce41-4ef7-828a-287e870f5bca]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

After completing this unit, you can:

- Explain the implementation flow for workloads in Sovereign Public Cloud

- Classify workload data by sovereignty risk

- Evaluate Azure services against sovereignty control requirements

- Use a service capability matrix to make explicit control decisions

## Overview

Implementing workloads in Sovereign Public Cloud is a **classification + service-evaluation + policy-enforcement** process.

You don’t apply every control to every workload. You apply the right controls based on data risk, service behavior, and regulatory obligations.

This unit is an overview only; hands-on implementation steps follow in the next unit.

Primary reference:

[Implement workloads in Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/overview-implement-workloads)

### Classify data for sovereignty

Start by classifying workload data by impact/risk sensitivity:

- **Low**: limited adverse effect if confidentiality/integrity/availability is lost

- **Moderate**: serious adverse effect

- **High**: severe or catastrophic adverse effect

Many organizations map these impact levels into four labels: **Public, Internal, Confidential, Secret**.

#### Explicit decision to record

For each workload, document:

- Data classification level

- Regulatory obligations tied to that data

- Required sovereignty control depth

Reference:

[Data classification](/azure/well-architected/security/data-classification)

### Evaluate Azure services for sovereignty controls

Each Azure service behaves differently. Before designing controls, assess each service used in the workload.

Evaluate:

- Does the service store customer data?

- Does it support **customer-managed keys (CMK)** and **Managed Hardware Security Module (HSM)**?

- Is **confidential computing** relevant/applicable?

- Where is data stored/processed (residency behavior)?

- Is the service handling sensitive content or only operational metadata?

This service assessment avoids over-controlling low-risk metadata services and under-controlling high-risk data services.

### Use a workload service capability matrix

Build a service matrix per workload architecture with columns like:

- Service residency (where service runs)

- Data residency (where data is stored)

- Data in-transit encryption

- Data at-rest encryption (Platform, CMK, Managed HSM)

- ACC/confidential computing applicability

This matrix becomes the control design artifact for architecture, security, and compliance review.

### Establish governance policies for consistency

Translate decisions into enforceable policy guardrails:

- Require CMK for persistent-data services where mandated

- Enforce regional affinity for services that may replicate/cache globally

- Restrict services lacking required residency/encryption features for sensitive workloads

- Require service offerings that support confidential computing where in-use protection is needed

Key references:

- Controls and principles:
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Sovereign Landing Zone:
  [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- Implement controls in Sovereign Landing Zone:
  [Implement controls and principles in Sovereign Landing Zone](/azure/azure-sovereign-clouds/public/implement-controls-principles)

### Apply control depth by workload class

- **Public/Internal workloads**: baseline residency and policy controls may be sufficient

- **Confidential workloads**: stronger CMK/residency/policy controls

- **Secret/high-impact workloads**: strongest residency assurance, key control depth, and confidential computing where applicable

#### Explicit decision to call out

For each workload, state:

**“Minimum sufficient controls selected”** and why stronger controls were or weren't required.

## Key takeaway

Implementing workloads in Sovereign Public Cloud starts with **data classification**, then **service-by-service sovereignty evaluation**, then **codified policy guardrails**. The goal is clear: enforce the right controls for each workload and document those decisions explicitly.

## Knowledge check

Why is a service capability matrix important for Sovereign Public Cloud implementation?

- A. It replaces data classification
- B. It applies the same controls to all services
- C. It maps each service’s real data-handling behaviour to the right sovereignty controls per workload
- D. It is only needed after production

**Correct answer: C**

::: zone-end
