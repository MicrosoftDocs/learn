::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=ae61d421-48fe-4fa2-b023-e4e7e5f996f3]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the difference between **CMK** and **EKM**

- Identify when CMK is sufficient and when EKM is required

- Understand key governance, operational, and continuity implications

- Define evidence needed for sovereign compliance and audit

## Why this unit matters

In sovereign architectures, “customer controls keys” can mean different things.

This unit clarifies the practical distinction between:

- **Customer-Managed Keys (CMK)** for most regulated workloads

- **External Key Management (EKM)** for hard external-custody mandates

## CMK: the standard sovereign baseline

With CMK, customers control key lifecycle and policy for supported services, usually through Azure Key Vault or Managed HSM-backed models.

CMK is typically the right starting point when you need:

- Strong cryptographic governance

- Customer ownership of key lifecycle decisions

- Broad compatibility across Azure services that support CMK

CMK usually provides the best balance of control, resilience, and operational simplicity.

Reference:

[Services that support customer-managed keys](/azure/security/fundamentals/encryption-customer-managed-keys-support)

## EKM: specialized control for strict mandates

EKM is for scenarios where legal/regulatory/contractual obligations require stronger externalization of key custody beyond standard cloud key patterns.

Use EKM when requirements explicitly demand:

- Key material/control boundaries outside standard cloud key custody patterns

- Additional separation between workload operations and key control path

Important trade-off: EKM increases operational complexity and can affect availability/performance characteristics, so it should be applied deliberately, not by default.

Reference:

[External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)

## CMK vs EKM decision pattern

Use this practical sequence:

1. Classify workload sensitivity and regulatory obligations

1. Test if CMK satisfies mandatory controls

1. If gaps remain, evaluate stronger Managed HSM posture

1. Adopt EKM only where hard mandates still require external custody separation

1. Document residual risk and continuity model

Decision rule: minimum sufficient control, with explicit rationale.

## Governance and operations checklist

For both CMK and EKM, define:

- Key ownership and admin separation model

- Rotation, revocation, backup, and recovery procedures

- Access approval and audit model

- Service compatibility constraints

- Incident and continuity runbooks for key-path disruption

For EKM specifically, add:

- External key-path dependency monitoring

- Failover behaviour and degraded-mode expectations

- Contracted operational responsibilities across teams/providers

## Evidence requirements

Keep auditable records of:

- Key configuration state (CMK/EKM selection and scope)

- Access and key-operation logs

- Rotation and approval history

- Exception/waiver decisions

- Continuity tests for key-related failure scenarios

## Key documentation

- [External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)

- [Managed HSM overview](/azure/key-vault/managed-hsm/overview)

- [CMK support matrix](/azure/security/fundamentals/encryption-customer-managed-keys-support)

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

CMK is the default sovereign key control pattern for most workloads; EKM is a specialized option for explicit external-custody mandates and should be chosen only when requirements require that extra separation.

## Knowledge check

A regulated workload requires customer control of encryption keys, but there is no explicit legal requirement for external key custody. Which approach is best?

- A. Use EKM by default
- **B. Start with CMK (and Managed HSM if higher assurance is needed), escalate to EKM only if mandated**
- C. Use platform-managed keys
- D. Delay key model decisions to post-production

::: zone-end
