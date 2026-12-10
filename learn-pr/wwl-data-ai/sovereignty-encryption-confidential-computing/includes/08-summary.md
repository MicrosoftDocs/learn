::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7ba09052-be2e-498e-ab27-87f851f80c7d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

In this module, you explored how key management, certificate lifecycle governance, confidential computing, and secrets management work together in sovereign architectures.

You learned to:

- Select Azure key management controls according to workload classification and mandatory custody requirements.
- Explain when customer-managed keys are sufficient and when External Key Management is required.
- Design governed certificate issuance, rotation, renewal, revocation, and evidence retention.
- Explain how confidential computing protects data in use alongside residency and encryption controls.
- Combine confidential analytics and secrets governance into an operationally ready control pattern.

Start with workload classification and mandatory obligations. Use CMK where it meets requirements, evaluate Managed HSM when stronger custody assurance is needed, and use EKM for explicit external-custody mandates. Document compatibility, residual risks, operational responsibilities, and continuity behavior rather than assuming that the strongest control is always the best fit.

Govern certificates and secrets throughout their lifecycle. Define ownership, least-privilege access, separation of duties, rotation, revocation, and incident procedures. For sensitive processing, evaluate confidential computing and attestation as an additional runtime protection layer.

Control configuration alone isn't enough for assurance. Retain access and key-operation logs, rotation and approval history, exception decisions, and tested recovery and revocation records. Connect runtime and secret-access evidence to compliance workflows so that your sovereign posture remains demonstrable over time.

## Learn more

- [Azure Key Vault documentation](/azure/key-vault/general/)
- [Managed HSM overview](/azure/key-vault/managed-hsm/overview)
- [External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)
- [Azure confidential computing overview](/azure/confidential-computing/overview)
- [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

::: zone-end
