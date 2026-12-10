::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=854b6fea-e64e-47bd-bbcc-4b61c022cd1d]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define operator access governance requirements for sovereign workloads

- Design approval and access workflows for privileged operations

- Implement auditability practices that produce regulator-ready evidence

- Identify and remediate common access-governance failure modes

## Why this unit matters

In sovereign environments, operator access is one of the highest-risk control areas. Even when architecture is compliant, uncontrolled privileged access can invalidate sovereignty assurances. Strong governance means every sensitive operation is authorized, constrained, traceable, and reviewable.

## Core operator access governance model

Use a four-part model for privileged operations:

- **Authorize**<br>Access is role-based, least-privilege, and approved through defined authority.

- **Constrain**<br>Access is just-in-time, time-bound, and scoped to specific resources/actions.

- **Observe**<br>Sessions and critical actions are logged with sufficient context for reconstruction.

- **Review**<br>Periodic and event-driven reviews verify necessity, appropriateness, and control effectiveness.

## Access workflow design

A practical sovereign workflow should include:

- Request with business and regulatory justification

- Approval by authorized approver(s) with separation of duties

- Time-limited activation of privileged role

- Session/activity logging and correlation

- Automatic expiration and post-action review for high-impact operations

For higher-sensitivity workloads, include enhanced oversight patterns such as monitored operational sessions and tamper-evident records where applicable.

The features of Data Guardian:

![Screenshot of Data Guardian features: regional oversight, access approval, tamper-evident logging, and accountability.](../media/data-guardian-features.png)

## Auditability requirements

For sovereign assurance, logs must be useful evidence, not just telemetry. Capture:

- Who requested, approved, and executed access

- What scope and permissions were granted

- When access started/ended

- What sensitive actions were performed

- Why access was needed (ticket/change linkage)

- Whether exceptions were used and who authorized them

Auditability should support both routine compliance reporting and incident forensics.

## Common failure patterns

- Standing privileged access instead of just-in-time access

- Shared admin accounts and unclear accountability

- Missing approval evidence for emergency access

- Logs present but not correlated to change/incident records

- Exceptions that are open-ended and never reviewed

## Recommended documentation

- Data Guardian overview (operational oversight patterns):<br>[/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- Sovereign Public Cloud controls and principles:<br>[/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Implement controls in SLZ:<br>[/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Sovereign CAF executive strategy:<br>[/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Key takeaway

Operator access governance in sovereign environments requires controlled privileged access end to end: explicit authorization, constrained activation, complete traceability, and structured review that continuously proves operational integrity.

## Knowledge check

A team uses strong RBAC roles, but admins keep permanent elevated access and emergency changes are only documented in chat messages. What is the primary governance gap?

- **A.** Need for more network segmentation
- **B.** Missing just-in-time control and auditable approval/evidence workflow
- **C.** Need to move workload to private cloud immediately
- **D.** Insufficient encryption at rest

<br>

::: zone-end
