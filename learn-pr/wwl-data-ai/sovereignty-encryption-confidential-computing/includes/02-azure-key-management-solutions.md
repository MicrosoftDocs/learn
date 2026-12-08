::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b44cd86f-31af-484a-8207-3586a7255d30]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Describe Azure key management options used in sovereign architectures

- Choose between Key Vault, Managed HSM, and External Key Management (EKM)

- Apply a workload-based key control model with minimal duplication from earlier modules

- Define the key evidence required for compliance and audit

## Quick context

You already covered sovereignty dimensions, policy guardrails, and compliance mapping.

This unit focuses only on the **key management layer** that supports those controls.

![Table mapping sovereign goals to Data Guardian, External Key Management, confidential computing, and Sovereign Control Panel.](../media/sovereign-control-capabilities.png)

## Azure key management options

### 1) Azure Key Vault + CMK (customer-managed keys)

Use when you need customer control of key lifecycle for supported services and regulated workloads with standard sovereign requirements.

### 2) Azure Key Vault Managed HSM

Use when stronger key custody assurance is required (dedicated HSM-backed model, tighter cryptographic governance).

### 3) External Key Management (EKM)

Use only when legal/contractual requirements explicitly mandate key custody outside Microsoft infrastructure patterns.

Highest control separation, but highest operational complexity.

## Decision guide (practical)

- Start with workload classification and regulatory obligations.

- Use **CMK** where requirements are met.

- Move to **Managed HSM** when stronger custody/assurance is required.

- Use **EKM** only for hard external-custody mandates.

- Document residual risk, continuity impact, and evidence requirements.

Principle: **minimum sufficient key control** for each workload.

![Diagram of the Microsoft Cloud Adoption Framework decision tree for sovereign deployment, governance, and operations.](../media/sovereignty-deployment-decision-tree.png)

## Minimum implementation baseline

For any chosen option, define:

- Key ownership and governance model

- Rotation/revocation and break-glass procedures

- Access control model (least privilege, separation of duties)

- Service compatibility checks (which services support which key model)

- Logging and evidence retention for key operations

## Evidence to keep

- Key policy/access configuration

- Rotation history and approvals

- Service encryption configuration state (CMK/HSM/EKM)

- Exception decisions and compensating controls

- Test records for recovery and continuity scenarios

## Key documentation

- [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)

- [Azure Key Vault documentation hub](/azure/key-vault/general/)

- [Managed HSM overview](/azure/key-vault/managed-hsm/overview)

- [Services that support CMK](/azure/security/fundamentals/encryption-customer-managed-keys-support)

## Key takeaway

Azure key management in sovereign environments is a tiered choice: **CMK → Managed HSM → EKM (when mandated)**, selected per workload and backed by clear governance and audit evidence.

## Knowledge check

A workload has strict encryption requirements but no explicit external-custody mandate. Best starting option?

- A. EKM by default
- **B. CMK/Managed HSM based on required assurance, escalate to EKM only if mandated**
- C. Platform-managed keys only
- D. Delay key decisions until deployment

::: zone-end
