::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=753ada1b-1be4-4273-9db5-c707732cc46d]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain Microsoft Sovereign Public Cloud foundational controls

- Apply a decision framework to determine which controls an application needs

- Use the current five control dimensions to drive design and evidence decisions

- Map control requirements to Microsoft published guidance and implementation artifacts

## Control framework baseline for this unit

The Sovereign Product Group control framework is evolving; for current implementation, use this **five-dimension model** as the decision backbone:

- **Data residency**

- **Data confidentiality**

- **Operator access & auditing**

- **Policy & governance**

- **Business continuity**

This aligns with current Microsoft Learn Sovereign Public Cloud guidance and Cloud Architecture Framework (CAF) decision-tree patterns.

## Foundational controls and principles (by dimension)

### 1) Data residency

Define where data can be stored/processed and which services are regional vs non-regional.

#### Explicit decision to record:

- Which data classes must remain in a specific geography

- Which non-regional dependencies are accepted (with exceptions) vs redesigned

Docs:

- [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [EU Data Boundary overview](/privacy/eudb/eu-data-boundary-learn)

### 2) Data confidentiality

Apply encryption at rest/in transit/in use, and choose a key custody model.

#### Explicit decision to record:

- CMK vs Managed HSM vs External Key Management (only when mandated)

- Whether confidential computing is required for in-use protection

Docs:

- [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [External key management](/azure/azure-sovereign-clouds/public/external-key-management)

- [Confidential computing in Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/confidential-computing)

### 3) Operator access & auditing

Govern who can perform operational actions and how those actions are evidenced.

#### Explicit decision to record:

- Required human approval/oversight model for privileged operations

- Required audit evidence format and retention period

Docs:

- [Data Guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

### 4) Policy & governance

Codify controls so they’re enforceable and repeatable.

#### Explicit decision to record:

- Which policy initiatives are mandatory by workload class

- Allowed service/region/configuration baselines and exception workflow

Docs:

- [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- [Implement controls and principles in Sovereign Landing Zone](/azure/azure-sovereign-clouds/public/implement-controls-principles)

### 5) Business continuity

Ensure control integrity during incidents and disruption, not only during normal operations.

#### Explicit decision to record:

- Required operating mode under disruption (connected, degraded, alternate)

- Trigger points for escalation beyond the Sovereign Public Cloud model

Docs:

- [CAF executive strategy and decision tree](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Application control decision workflow

For each application, run this sequence:

1. Classify data/criticality/regulatory exposure

1. Score required control depth across the five dimensions

1. Apply Sovereign Public Cloud baseline controls first

1. Add advanced controls where gaps remain

1. Document exceptions and residual risk explicitly

1. Define evidence pack before production go-live

**Decision rule:** choose the **minimum sufficient controls** that satisfy mandatory obligations and are provable.

## Key takeaway

Foundational controls are effective only when turned into **explicit application decisions** across data residency, confidentiality, operator access/auditing, policy/governance, and continuity—then enforced and evidenced through Microsoft guardrails.

## Knowledge check

A workload requires in-region data, strict operator oversight, and customer-controlled key authority. Which approach is best?

- A. Apply residency only
- B. Apply all maximum controls without classification
- C. Use the five-dimension framework, document explicit decisions per dimension, and implement SLZ + policy + key + operator-audit controls with evidence
- D. Move immediately to disconnected private cloud

**Correct answer: C**

::: zone-end
