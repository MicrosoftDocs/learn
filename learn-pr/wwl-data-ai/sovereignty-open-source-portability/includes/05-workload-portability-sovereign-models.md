::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=72900240-3c67-4972-8124-47bb75b78167]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain how workloads move across Sovereign Public, Sovereign Private, and partner-operated models

- Identify design choices that minimize redesign during model transitions

- Plan portability for application, data, identity, and operations layers together

- Define migration triggers, readiness checks, and residual risks

## Why this unit matters

Sovereign requirements can change over time due to regulation, risk posture shifts, or continuity constraints. Workloads designed for portability can move across sovereign models with controlled effort, while preserving governance and compliance outcomes.

## Portability across the sovereignty continuum

Treat deployment models as workload options, not one-way destinations:

- **Sovereign Public Cloud**

- **Sovereign Private Cloud (connected/disconnected patterns)**

- **Partner-operated sovereign models**

Portability means moving between these options without rebuilding core business logic each time.

## Portability layers to design together

- **Application layer**<br>
  Service boundaries, runtime abstraction, API version discipline.

- **Data layer**<br>
  Portable schemas, migration tooling, lineage/classification continuity.

- **Identity and access layer**<br>
  Federated identity patterns, role/entitlement mapping, approval workflow portability.

- **Operations layer**<br>
  Policy controls, observability, incident runbooks, evidence workflows.

- **Security and key layer**<br>
  Key/certificate lifecycle portability and control-equivalence validation.

A transition succeeds only if all five layers are migration-ready.

## Minimal-redesign architecture patterns

- Contract-first API design

- Platform adapters for provider-specific capabilities

- Externalized policy and configuration

- Workload packaging that supports alternate targets

- Dependency inventory with portability ratings

These patterns reduce refactoring when moving across models.

## Migration trigger examples

Typical triggers for moving a workload:

- New jurisdictional or regulatory requirement

- Increased risk score in critical domains

- Dependency concentration/failure domain concerns

- Continuity requirements requiring stricter operating pattern

Trigger criteria should be pre-defined, not decided ad hoc during incidents.

## Readiness checks before transition

Before moving workloads, verify:

- Data portability and reconciliation path tested

- Identity and access model mapped and validated

- Policy/control equivalence confirmed in target model

- Operational runbooks updated for target environment

- Evidence and audit mappings preserved post-move

## Common portability failures

- Assuming infrastructure portability means workload portability

- Moving compute without moving governance/evidence processes

- Ignoring hidden identity and key dependencies

- Treating partner-operated models as identical to public/private controls

## Recommended references

- [Sovereign CAF decision tree](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)

- [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)

- [National Partner Clouds overview](/azure/azure-sovereign-clouds/partner/overview-national-partner-clouds)

## Key takeaway

Workload portability across sovereign models is achieved by design, not migration tooling alone: portability must cover application, data, identity, operations, and security controls so model transitions preserve both service continuity and sovereign assurance.

## Knowledge check

A team can redeploy app containers to a private sovereign environment, but identity approvals, key-governance workflows, and evidence processes are still tied to the previous model. What is the best conclusion?

- A. Portability is complete because runtime redeployment succeeded<br>
- B. Portability is incomplete because control and governance layers were not made portable with the workload<br>
- C. The issue is only documentation formatting<br>
- D. This is acceptable if migration was performed quickly

::: zone-end
