::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=408f2ef8-4bec-460f-84d5-74a02e2722c0]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Sovereign architectures need more than data residency and policy guardrails. They also need deliberate control over encryption keys, trusted certificates, credentials, and sensitive data during processing.

Consider a regulated analytics workload. Its team must choose an encryption key model that satisfies custody requirements without introducing unnecessary dependencies. It must govern certificate issuance and renewal, protect application secrets, and determine whether sensitive processing needs confidential computing. Each decision must be supported by operational procedures and auditable evidence.

This module focuses on the key management and runtime protection layers that support those decisions. You explore Azure Key Vault, Managed HSM, customer-managed keys (CMK), and External Key Management (EKM), then connect certificate lifecycle governance with confidential computing, confidential analytics, and secrets management.

Use the principle of **minimum sufficient control**: select controls according to workload sensitivity, regulatory obligations, service compatibility, and continuity requirements. Stronger controls can provide greater assurance, but they also introduce operational responsibilities. Confidential computing complements residency, encryption at rest and in transit, and key governance; it doesn't replace them.

## Learning objectives

By the end of this module, you'll be able to:

- Select Azure key management controls according to workload classification and mandatory custody requirements.
- Explain when customer-managed keys are sufficient and when External Key Management is required.
- Design governed certificate issuance, rotation, renewal, revocation, and evidence retention.
- Explain how confidential computing protects data in use alongside residency and encryption controls.
- Combine confidential analytics and secrets governance into an operationally ready control pattern.

::: zone-end
