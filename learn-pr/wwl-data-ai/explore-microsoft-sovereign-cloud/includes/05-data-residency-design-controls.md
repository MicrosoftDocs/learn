::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8fa0f010-6d09-4a1b-8231-4f0d91d6ae55]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

Your application runs in an approved region. Does that mean all its data stays there? Backups might follow a different replication path, diagnostic data might flow elsewhere, and a supporting service might handle metadata globally.

Designing residency controls means tracing primary storage, replication, backups, operational data, and cross-service dependencies rather than checking a deployment location. Regional and non-regional service behavior can change which controls are sufficient for a workload. Explicit decisions and evidence help auditors and regulators understand the boundaries, exceptions, and safeguards you've chosen.

Residency is one pillar of sovereignty, not a substitute for control over operators, keys, or continuity.

## What data residency means (and what it doesn’t)

**Data residency** means constraining in-scope data to approved geographic or jurisdictional boundaries. It addresses location, but it doesn't automatically provide operator sovereignty, key sovereignty, full jurisdictional immunity, or continuity under every disruption scenario.

For that reason, a residency decision needs two parts: a clear account of which data must stay within the boundary, and an assessment of which other sovereignty controls the workload requires.

## Make residency decisions for each workload

Use the following questions to move from a location requirement to an implementable design. Record the decisions as you go so that the reasoning is available for architecture reviews and audits.

### 1. Which data classes are in scope?

Start with your organization's classification scheme, such as public, internal, confidential, or secret. Classification helps determine whether residency is optional, required, or mandatory alongside additional controls.

### 2. Which data types must remain within the boundary?

Don't stop at the application's primary content. Explicitly identify whether the requirement covers:

- Primary content and derived or analytics data.
- Backups and snapshots.
- Logs, telemetry, and support artifacts.
- Machine learning and AI training or inference artifacts, where applicable.

This inventory makes it possible to trace the complete data path rather than relying on the location of the main database.

### 3. Do the required services behave regionally?

Check each required service for regional, global, or other non-regional behavior. A supporting service might handle metadata differently from the primary application, so validate its data-handling characteristics rather than assuming the same boundary applies.

If a non-regional dependency conflicts with the requirement, make an explicit decision: replace it with a residency-compatible architecture, or seek approval for a documented exception where the workload's obligations allow one.

### 4. Is residency alone sufficient?

Return to the broader sovereignty obligations. The workload might also need stronger operator-access controls, customer-managed or externalized keys, confidential computing, or a private or disconnected operating model. Keeping data in an approved region doesn't remove those requirements.

### 5. What is the minimum sufficient control set?

Evaluate Sovereign Public Cloud controls and Sovereign Landing Zone (SLZ) policy guardrails first. Add controls to address the gaps identified in the previous questions, and escalate the deployment model only where mandatory requirements can't otherwise be met.

### 6. What evidence will demonstrate compliance?

Before production, define how you'll show that the design operates within its approved boundaries. An evidence pack should include:

- Policy assignments and compliance state.
- Region restrictions and deployment controls.
- Data-flow documentation and exception approvals.
- Audit logs and the schedule for reviewing them.

The Cloud Adoption Framework (CAF) decision tree connects these workload-level decisions to the wider choice of sovereignty controls and deployment models.

:::image type="content" source="../media/sovereignty-decision-tree.png" alt-text="Diagram of the Cloud Adoption Framework decision tree for sovereignty requirements and connected or disconnected deployment options." lightbox="../media/sovereignty-decision-tree.png":::

## Put the decisions into practice

For most workloads, begin with a Sovereign Public Cloud baseline and SLZ policy-as-code guardrails. Use residency-focused Azure Policy initiatives and allowed-region controls to enforce the supported location restrictions.

Policy enforcement is only part of the implementation. Validate data handling service by service, establish an exception process for non-regional dependencies, and maintain the evidence pack for ongoing assurance. This combines the decision-tree approach with the Sovereign Public Cloud controls-and-principles guidance.

The most common gaps appear when teams equate "deployed in region" with "all data remains in region." Ignoring telemetry and support pathways, leaving non-regional dependencies undocumented, or designing controls without an evidence model can undermine the residency decision. Applying maximum restrictions universally isn't the answer either; the controls still need to match each workload.

## Apply the framework to a case-management application

Consider a customer that requires EU residency for sensitive case records. The team identifies case content, backups, and core processing data as in scope, then traces the services that handle them.

Where a dependency is non-regional, the team either redesigns that part of the application or obtains an approved exception with the necessary safeguards and evidence. SLZ and policy controls enforce allowed regions and residency guardrails, while separate operator-oversight and key controls address any additional obligations.

Before go-live, the team assembles the data-flow documentation, policy evidence, and exception records for audit review. The result is more than a region setting: it's an explicit account of the data scope, service behavior, controls, and evidence that support the residency requirement.

Treat residency as a design-and-evidence discipline. Make the boundaries clear, resolve exceptions deliberately, and retain proof that the controls continue to operate.

::: zone-end
