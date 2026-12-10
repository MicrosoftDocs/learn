::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=fdf0de44-2333-4181-b730-f731b45965cc]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain how Data Guardian supports operational sovereignty in Sovereign Public Cloud

- Identify where Data Guardian fits in a broader sovereignty control framework

- Define onboarding and operating prerequisites for Data Guardian-aligned workloads

- Design evidence outputs for audit and regulatory review

## What Data Guardian is

**Data Guardian** is a Sovereign Public Cloud capability focused on **operator access oversight**.

It introduces stronger governance for specific remote operational access scenarios by ensuring those operations are subject to approved oversight and captured in tamper-evident records.

:::image type="content" source="../media/data-guardian.png" alt-text="Screenshot of a Data Guardian features table showing regional oversight, human approval, tamper-evident logging, and transparency.":::

Treat Data Guardian as an **operational control mechanism**, not a standalone compliance solution.

Reference:

[Data Guardian](/azure/azure-sovereign-clouds/public/data-guardian)

## Why Data Guardian matters

Many sovereignty programs are strong on architecture but weak on operational transparency.

Data Guardian addresses this by improving control over *how* sensitive operations are performed and evidenced.

It helps with:

- **Operational sovereignty** (who can approve and oversee access)

- **Transparency** (clear traceability of controlled operations)

- **Auditability** (tamper-evident records for assurance)

- **Trust posture** (demonstrable governance in regulated environments)

## Where Data Guardian fits in the control stack

Data Guardian primarily maps to the dimension:

- **Operator access & auditing**

It complements, but does not replace, controls for:

- Data residency

- Data confidentiality (CMK/Managed HSM/EKM, confidential computing)

- Policy and governance (SLZ + Azure Policy)

- Business continuity

Use it as part of a **layered sovereignty design**.

Related docs:

- Sovereign Public Cloud capabilities:
  [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

- Controls and principles:
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Decision framework: when to require Data Guardian

Use this workload-level test:

- Is the workload regulated/high-impact?

- Are there explicit requirements for provider-operator oversight or local approval?

- Do auditors/regulators require immutable records of privileged operational access?

- Is operational transparency a contractual or policy obligation?

If “yes” to one or more, include Data Guardian in your control design and evidence plan.

## Implementation planning (overview, no lab)

For a Data Guardian-aligned workload, define:

- **Scope**
  Which environments/workloads require this oversight.

- **Governance model**
  Who approves, who monitors, and under what conditions.

- **Logging/evidence model**
  What records are required, where they are retained, how they are reviewed.

- **Integration with baseline guardrails**
  SLZ, policy assignments, RBAC, and incident workflows.

- **Exception handling**
  Process for out-of-pattern operational events.

## Operational run model

Teams should establish:

- Defined approval paths for sensitive operations

- Documented monitoring and review cadence

- Correlation of Data Guardian evidence with platform/activity logs

- Control testing during incident simulations

- Periodic assurance reporting for stakeholders

## Common mistakes

- Treating Data Guardian as a substitute for identity/policy controls

- Turning it on without defining review and evidence ownership

- Applying it universally without workload-based justification

- Failing to connect evidence outputs to regulatory narratives

## Key takeaway

Data Guardian is a high-value **operational sovereignty control** for workloads that require provable oversight of sensitive provider operations. It is most effective when integrated with your full control stack and evidence model.

## Knowledge check

A regulated workload already uses residency controls, CMK, and policy guardrails. Auditors now require stronger proof of oversight for provider operational access. What should you add?

- A. More region restrictions only
- B. Data Guardian-aligned operator oversight and tamper-evident operational evidence
- C. Remove policy guardrails and rely on manual reviews
- D. Move immediately to disconnected private cloud

**Correct answer: B**

::: zone-end
