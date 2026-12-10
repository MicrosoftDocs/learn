::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=bf372f60-0325-41aa-ade1-e4e2230e320e]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain how confidential analytics supports sovereign data processing

- Design a secrets management model for regulated workloads

- Combine confidential computing and secrets governance into one control pattern

- Define operational and audit evidence for both analytics and secrets controls

## Why this unit matters

Sovereign workloads often fail at runtime, not design time.

Two high-risk areas are:

- **Analytics processing of sensitive data**

- **Secrets exposure in application and platform operations**

A strong sovereign posture requires both confidential processing and disciplined secrets governance.

## Confidential analytics in sovereign workloads

Confidential analytics applies confidential computing principles to analytics pipelines so sensitive data is protected while in use.

![Diagram comparing data protection at rest, in transit, and in use through attested trusted execution environments.](../media/encryption-data-states.png)

## Typical use cases

- Regulated BI and analytics on confidential datasets

- Multi-team data collaboration with strict runtime confidentiality

- AI-assisted analytics where data-in-use exposure must be minimized

## Design goals

- Minimize plaintext exposure in processing stages

- Restrict privileged visibility into active workloads

- Preserve auditability of processing controls

## Secrets management in sovereign workloads

Secrets include API keys, credentials, certificates, connection strings, and tokens.

In sovereign environments, secrets management must be standardized and centrally governed.

## Core controls

- Centralized secret storage and lifecycle management

- Least-privilege access and separation of duties

- Automated rotation and expiration policies

- Access logging and anomaly monitoring

- Emergency revocation and break-glass procedures

## Combined control pattern (analytics + secrets)

Use this six-part pattern:

- Classify data and workload sensitivity

- Identify analytics stages requiring confidential processing

- Externalize all secrets from code/config into managed secret stores

- Apply identity-based access to secrets and analytics services

- Enforce rotation, revocation, and policy guardrails

- Validate runtime and secret-access evidence continuously

## Common implementation mistakes

- Treating encryption at rest as sufficient for analytics workloads

- Leaving secrets in scripts, pipelines, or app settings

- Using long-lived shared credentials across environments

- Skipping secret rotation because of operational overhead

- Not linking secret-access logs to compliance evidence workflows

## Evidence and assurance

For sovereign audit readiness, capture:

- Confidential-processing control configuration and scope

- Secret inventory, owners, and rotation records

- Access logs for secret retrieval and privileged actions

- Exception decisions and compensating controls

- Test records for revocation and incident response scenarios

## Key documentation

- [Azure confidential computing overview](/azure/confidential-computing/overview)

- [Azure Key Vault overview](/azure/key-vault/general/overview)

- [Azure Key Vault secrets](/azure/key-vault/secrets/about-secrets)

- [Azure Key Vault Managed HSM](/azure/key-vault/managed-hsm/overview)

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

Confidential analytics protects sensitive data during processing, while secrets management protects the credentials and keys that enable access. Sovereign readiness requires both controls working together with continuous evidence.

## Knowledge check

A team encrypts all stored analytics data but keeps long-lived API secrets in deployment scripts. What is the key gap?

- A. Residency policy only
- B. Data classification only
- **C. Secrets governance and lifecycle control**
- D. Need to move all workloads to private cloud

::: zone-end
