::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b11944c0-6d25-4657-b0e4-41a5cbbca703]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Build operational runbooks that preserve portability under stress

- Map dependencies that can block continuity transitions

- Define recovery pathways across sovereign deployment models

- Establish a repeatable portability drill program as a resilience control

## Why this unit matters

Portability that exists only on architecture diagrams fails in real incidents. Sovereign resilience depends on operational portability: teams must be able to execute tested transitions and recovery pathways without breaking control integrity.

## Operational portability model

Treat portability as an operational capability with four pillars:

- **Runbooks**<br>
  Step-by-step procedures for transition, failover, rollback, and control verification.

- **Dependency mapping**<br>
  Current-state and target-state dependency maps across application, data, identity, keys, network, and governance tooling.

- **Recovery pathways**<br>
  Predefined pathways for normal migration, degraded-mode operation, and emergency relocation.

- **Drills and validation**<br>
  Regular exercises proving pathways work and controls remain effective.

## Runbook design essentials

Each portability runbook should include:

- Trigger conditions and decision authority

- Pre-checks (capacity, key availability, policy readiness, access approvals)

- Cutover/failover sequence

- Control verification gates (residency, key custody, access logging, policy state)

- Rollback criteria

- Post-event evidence capture requirements

## Dependency mapping for continuity

Map both control-plane and data-plane dependencies:

- Identity and access services

- Key/certificate services

- Policy and governance systems

- Data pipelines and replication paths

- Runtime/orchestration components

Assign criticality and single-point-of-failure status to each dependency and define alternatives where possible.

## Recovery pathway patterns

Define at least three tested pathways:

- **Planned transition pathway**<br>
  Controlled migration with full prevalidation.

- **Degraded-mode pathway**<br>
  Reduced functionality while preserving critical sovereign controls.

- **Emergency relocation pathway**<br>
  Time-bound move under incident pressure with strict approval/evidence controls.

Each pathway must include clear entry/exit criteria.

## Portability drill program

Run drills on a fixed cadence:

- **Monthly:** tabletop walkthroughs of runbooks and decision points

- **Quarterly:** technical drills on selected pathways

- **Semiannual:** full end-to-end portability exercise for Tier 1 workloads

Measure drill outcomes:

- Time to execute

- Control integrity pass rate

- Evidence completeness

- Number and severity of dependency failures

## Common failure patterns

- Runbooks that test uptime only, not sovereign controls

- Dependency maps that omit key and identity services

- No rollback criteria for failed transitions

- Drills performed once and never revalidated after change

## Recommended references

- [Sovereign CAF guidance](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- [Azure Local disconnected operations (continuity context)](/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610)

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

## Key takeaway

Operational portability is a resilience control, not a migration project: tested runbooks, explicit dependency maps, validated recovery pathways, and recurring drills are required to make sovereign portability real.

## Knowledge check

A team has a documented portability design but has never tested emergency relocation under degraded conditions. What is the best assessment?

- A. The capability is unproven; operational portability requires regular pathway drills with control-verification evidence<br>
- B. Documentation is sufficient for Tier 1 workloads<br>
- C. Testing can wait until a real incident occurs<br>
- D. Only application failover tests are needed

::: zone-end
