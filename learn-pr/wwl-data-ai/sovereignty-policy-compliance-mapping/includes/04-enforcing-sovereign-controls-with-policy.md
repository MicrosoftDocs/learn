::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=46518e05-1cb6-4cd4-a167-6f3949b12cfe]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Translate sovereignty requirements into enforceable policy controls
- Apply the right Azure Policy effects for prevention, detection, and remediation
- Implement policy enforcement across management group, subscription, and workload scopes
- Operate exception handling without weakening sovereign posture

## Why policy enforcement is critical

Sovereignty requirements are only reliable when they are **enforced by platform controls**, not manual process.  
Azure Policy is the core enforcement mechanism used to keep sovereign controls consistent over time.

## Step 1: Translate requirements into policy rules

Start with control statements, then convert to policy logic.

Examples:

- “Workloads must deploy only to approved regions” → allowed locations policy
- “Sensitive data services must use customer-managed keys” → encryption/key policy controls
- “Restricted workloads require confidential compute-capable SKUs” → allowed SKUs policy
- “Required governance tags must be present” → tag policy enforcement

SLZ differs from Azure landing zone in specific design areas to meet sovereign requirements. The following tables show the key differences relative to the [design areas](/azure/cloud-adoption-framework/ready/landing-zone/design-areas).

![Diagram of landing zone design areas, from platform automation and resource organization to management, security, and governance.](../media/sovereign-landing-zone-design-areas.png)

## Step 2: Choose the correct policy effect

Use effects intentionally:

- **Deny** for non-negotiable guardrails (prevents drift at creation time)
- **Audit / AuditIfNotExists** for detection and gap visibility
- **DeployIfNotExists** for automatic baseline deployment patterns
- **Modify** for controlled auto-correction where appropriate

A common pattern is: audit first to understand impact, then move critical controls to deny.

## Step 3: Apply enforcement at the right scope

Use layered scope:

- **Management group** — organization/domain baseline controls
- **Subscription** — environment-specific tightening
- **Resource group** — workload-level specialization (and tightly governed exceptions)

This supports inheritance and consistent enforcement.

The SLZ architecture is based on the [Azure landing zone architecture](/azure/cloud-adoption-framework/ready/landing-zone/), which provides a scalable and secure foundation for deploying and managing workloads in Azure. SLZ applies the same underlying [design principles](/azure/cloud-adoption-framework/ready/landing-zone/design-principles) and [design areas](/azure/cloud-adoption-framework/ready/landing-zone/design-areas), while also incorporating additional [controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles) to address specific sovereign requirements in the Sovereign Public Cloud.

![Diagram of Sovereign Landing Zone policy inheritance for residency, encryption at rest and in transit, and protection in use.](../media/sovereign-landing-zone-architecture.png)

## Step 4: Enforce by workload class (L1/L2/L3 mapping)

Map control depth by sensitivity:

- **L1:** residency/location controls
- **L2:** encryption at rest/in transit + key requirements
- **L3:** confidential computing / in-use protection where required

Policy assignments should reflect this class-based model, not one-size-fits-all control sets.

## Step 5: Govern exceptions safely

Exceptions are valid but must be controlled:

- Time-bound
- Explicit risk acceptance
- Compensating controls
- Review and expiry workflow

Unbounded exemptions are one of the fastest ways to erode sovereign compliance.

## Step 6: Prove enforcement continuously

For compliance mapping and audit readiness, collect:

- Policy assignment inventory
- Compliance posture and drift reports
- Remediation records
- Exemption decisions and approvals

This evidence links policy enforcement to sovereign obligations.

## Key documentation

- Azure Policy overview:  
  [Azure Policy overview](/azure/governance/policy/overview)
- Azure Policy effects:  
  [Azure Policy effects](/azure/governance/policy/concepts/effect-basics)
- Policy initiative structure:  
  [Azure Policy initiative definition structure](/azure/governance/policy/concepts/initiative-definition-structure)
- Sovereign controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [Implement Sovereign Landing Zone controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

## Key takeaway

Enforcing sovereign controls with policy means converting requirements into scoped, class-based guardrails with the right effects, governed exceptions, and continuous evidence collection.

## Knowledge check

Which enforcement approach is best for a mandatory sovereignty guardrail?

- **A.** Audit only
- **B.** Manual review after deployment
- **C.** Deny at creation scope with governed exceptions
- **D.** No policy, rely on architecture standards document

::: zone-end
