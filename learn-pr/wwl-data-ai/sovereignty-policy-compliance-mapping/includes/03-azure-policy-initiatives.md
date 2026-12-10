::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=ecb769d0-279f-41c5-bee8-b77e63337de4]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what Azure Policy initiatives are and why they matter for sovereignty
- Map sovereignty requirements to policy initiative design
- Apply policy initiatives at the correct scope for consistent enforcement
- Use policy compliance outputs as evidence for governance and audit

## Why Azure Policy initiatives matter

Sovereign controls fail when they’re applied manually and inconsistently.  
Azure Policy initiatives let you group related policy definitions and enforce them as one governed control set across subscriptions and management groups.

In Sovereign Cloud programs, initiatives are the primary mechanism for turning control intent into repeatable enforcement.

## What an initiative is

An **Azure Policy initiative** is a collection of policy definitions that are assigned together to enforce a control baseline.

For sovereignty, initiatives typically bundle requirements across:

- Data residency
- Encryption and key control
- Service and SKU restrictions
- Network/security configuration
- Audit and monitoring requirements

## Sovereignty-aligned initiative design (practical pattern)

Design initiatives by workload class and control depth:

- **Baseline initiative**  
   Foundational controls for all in-scope workloads.
- **Confidential initiative**  
   Adds stronger controls for higher-sensitivity workloads.
- **Restricted initiative**  
   Adds strict controls (for example stronger residency/encryption/confidential compute constraints) for highest-risk workloads.

This aligns well with L1/L2/L3 control layering used in sovereign guidance.

## Assignment scope strategy

Assign initiatives at the highest practical scope, then specialize downward:

- **Management group:** enterprise or domain-wide baseline
- **Subscription:** environment-specific tightening
- **Resource group:** workload-specific exceptions (use sparingly)

Use inheritance intentionally to avoid policy drift.

![Diagram of Sovereign Landing Zone management groups and subscriptions used to inherit Azure Policy assignments.](../media/policy-assignment-scopes.png)

## Exceptions and governance

You will need exceptions. Govern them explicitly:

- Time-bound approvals
- Documented rationale and risk acceptance
- Compensating controls
- Review/expiry process

Never use broad exclusions as a shortcut; they break compliance mapping.

## Evidence and compliance mapping

Policy initiatives also produce evidence:

- Assignment state
- Compliance/noncompliance status
- Remediation actions
- Exemption records

These outputs become your control evidence for internal assurance and external audit.

## Key documentation

- Azure Policy overview:  
  [Azure Policy overview](/azure/governance/policy/overview)
- Policy initiatives:  
  [Azure Policy initiative definition structure](/azure/governance/policy/concepts/initiative-definition-structure)
- Sovereign Public Cloud controls and principles:  
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in Sovereign Landing Zone:  
  [Implement Sovereign Landing Zone controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Sovereign CAF guidance:  
  [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Key takeaway

Azure Policy initiatives are the enforcement backbone of sovereignty governance: they package controls, apply them consistently at scale, and generate the evidence needed for compliance mapping and audit readiness.

## Knowledge check

Which approach is best for sovereignty policy governance?

- **A.** Assign individual policies ad hoc per team
- **B.** Build initiatives by workload/control class, assign at management-group scope, and govern exceptions explicitly
- **C.** Apply one initiative only at resource-group scope
- **D.** Rely on manual configuration reviews

::: zone-end
