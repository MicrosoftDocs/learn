::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=3ff5208a-d2c3-42f9-8358-3b3d7873be3b]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the role of certificate management in sovereign cloud security

- Design a certificate lifecycle model for regulated workloads

- Apply governance controls for issuance, rotation, revocation, and trust

- Define evidence required for compliance and audit assurance

## Why certificate management matters

Certificates underpin identity and trust for workload-to-workload, user-to-service, and service-to-service communication.

In sovereign environments, weak certificate practices can break both security and compliance—even when encryption settings are otherwise correct.

## Core certificate management domains

### 1) Issuance and trust model

Define who can issue certificates, which CAs are trusted, and where roots/intermediates are governed.

### 2) Storage and protection

Protect private keys using appropriate controls (for example Key Vault / Managed HSM-backed patterns where required).

### 3) Rotation and renewal

Enforce renewal windows and automated rotation to avoid outages and stale trust.

### 4) Revocation and incident response

Define rapid revocation paths and validation behavior for compromised certificates.

### 5) Scope and policy

Apply certificate policy by workload class (internal, confidential, restricted) and environment (prod/non-prod).

![Diagram of an application using the Key Vault REST API to access certificate metadata, keys, and secrets.](../media/key-vault-certificate-components.png)

## Sovereign-specific considerations

For sovereign workloads, certificate management should explicitly cover:

- Jurisdictional constraints on trust providers and operations

- Separation of duties for PKI administration

- Auditability of issuance/approval events

- Continuity behavior if trust services are degraded or unavailable

- Alignment with key custody choices (CMK, Managed HSM, EKM where mandated)

## Practical implementation pattern

1. Define enterprise trust policy and approved CA hierarchy

1. Standardize certificate profiles (algorithms, key sizes, validity periods, SAN rules)

1. Automate issuance and renewal through platform workflows

1. Monitor certificate health and expiry risk continuously

1. Enforce revocation and incident procedures

1. Archive evidence for audits and regulator reviews

## Evidence to retain

- Certificate inventory and ownership

- Issuance and approval logs

- Renewal/rotation history

- Revocation events and incident records

- Policy exceptions and compensating controls

## Key documentation

- [Azure Key Vault certificates overview](/azure/key-vault/certificates/about-certificates)

- [Azure Key Vault documentation hub](/azure/key-vault/general/)

- [Managed HSM overview](/azure/key-vault/managed-hsm/overview)

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

Certificate management in sovereign environments is a governance discipline: define trusted issuance, protect keys, automate lifecycle, enforce revocation, and maintain auditable evidence end to end.

## Knowledge check

Which certificate management practice most improves both security and compliance posture for sovereign workloads?

- A. Long-lived certificates with manual renewal
- **B. Automated lifecycle management with governed issuance, rotation, revocation, and auditable logs**
- C. One shared certificate across all environments
- D. Certificate policy only for production

::: zone-end
