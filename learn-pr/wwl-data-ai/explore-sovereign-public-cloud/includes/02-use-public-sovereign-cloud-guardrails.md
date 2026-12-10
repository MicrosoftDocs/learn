::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=03b1ef17-39d6-4a72-af8c-c8f8ff2bb7bc]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Describe what Microsoft Sovereign Public Cloud is and when to use it

- Explain the role of sovereign **guardrails** in public cloud adoption

- Identify core Microsoft guardrail components (policy, architecture, controls, evidence)

- Apply a workload-first method to choose the right guardrail depth

## What is Microsoft Sovereign Public Cloud?

Microsoft Sovereign Public Cloud is Microsoft’s public-cloud model for governments and regulated industries that need stronger sovereignty outcomes while retaining hyperscale cloud benefits.

It is:

- Built on Azure public cloud capabilities

- Enhanced with sovereignty-focused controls and transparency features

- Designed for workload-level control decisions, not one-size-fits-all restriction

## Why guardrails are central

In Sovereign Public Cloud, guardrails convert policy intent into enforceable cloud behavior.

Without guardrails, sovereignty remains a statement.

With guardrails, sovereignty becomes operational and auditable.

Guardrails help ensure:

- Approved deployment boundaries are enforced

- Access and operational actions follow governed workflows

- Encryption and key requirements are consistently applied

- Compliance posture is continuously measured and evidenced

## Microsoft guardrail stack (practical view)

### 1. Codified architecture guardrails

Use Microsoft reference architectures and Sovereign Landing Zone patterns to establish a compliant platform baseline.

### 2. Policy-as-code guardrails

Apply Azure Policy initiatives to enforce region, configuration, and service constraints at scale.

### 3. Operational guardrails

Use governed access, approval workflows, and tamper-evident operational transparency patterns.

### 4. Cryptographic guardrails

Use customer-controlled key options (including Managed HSM and external key management where required).

### 5. Assurance guardrails

Define evidence artifacts (policy compliance state, logs, approvals, exceptions, control tests) before production.

## Workload-first guardrail decisions

For each application, make these explicit decisions:

- What sovereignty obligations apply to this workload?

- Which guardrails are mandatory vs optional?

- Can requirements be met in Sovereign Public Cloud with controls applied?

- What evidence will prove control effectiveness?

- Is model escalation needed, or is guardrail-based public cloud operation sufficient?

Use the minimum sufficient guardrails needed to satisfy obligations while preserving cloud value.

## Common mistakes to avoid

- Treating “in-region deployment” as complete sovereignty

- Applying maximum restriction to every workload

- Relying on manual compliance checks instead of codified guardrails

- Defining controls without an evidence plan

## Key takeaway

Microsoft Sovereign Public Cloud is most effective when guardrails are treated as the product: codified, enforceable, and auditable controls that let organizations meet sovereignty requirements without giving up the advantages of public cloud.

## Knowledge check

A regulated workload must stay in approved regions, restrict privileged operations, and provide audit-ready proof of control enforcement. What is the best first approach?

- A. Move immediately to disconnected private cloud
- B. Deploy in public cloud without policy controls
- C. Use Sovereign Public Cloud with codified guardrails (architecture + policy + operational + evidence)
- D. Wait to add controls after go-live

**Correct answer: C**

::: zone-end
