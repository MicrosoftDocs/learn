::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=85c6b1c0-7225-43db-8bc3-30bc0a8c7285]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain when an air-gapped or disconnected architecture is required
- Design high-level patterns for identity, update flow, logging, and operations boundaries
- Identify key tradeoffs between control depth, operational complexity, and resilience
- Define evidence needed to show disconnected operations are secure and sustainable

## Why this unit matters

Disconnected architectures are used when mission, legal, or risk requirements demand operation without ongoing dependency on external cloud connectivity. These patterns can reduce certain exposure paths, but they increase operational responsibility and failure risk if identity, updates, logging, and operational boundaries are not deliberately engineered.

## When to use disconnected patterns

Use air-gapped/disconnected patterns when one or more are true:

- Workloads must continue during extended network isolation
- External connectivity is prohibited or tightly constrained
- Operational control must remain local for mission or policy reasons
- Data/control boundary requirements cannot be met with connected models alone

## Core architecture domains

### 1. Identity pattern in disconnected environments

Design principles:

- Prefer a local identity authority or local survivable identity model for critical operations
- Define break-glass access with strict approvals, time bounds, and auditability
- Separate platform admin identities from workload/operator identities
- Enforce least privilege and role scoping even when offline

Decision question: Can the environment authenticate, authorize, and recover privileged access safely during prolonged disconnection?

### 2. Update flow pattern (controlled content ingress)

Design principles:

- Use a staged update pipeline (source → validation/staging → transfer → deployment)
- Require integrity and provenance checks before promotion
- Apply explicit maintenance windows and rollback procedures
- Track version baselines across platform, security, and workload components

Decision question: Can you patch and upgrade reliably without introducing unverified content into the disconnected boundary?

### 3. Logging and evidence pattern

Design principles:

- Treat logging as a first-class mission service, not an afterthought
- Centralize logs locally with retention aligned to obligations
- Use tamper-evident controls and strict access to log stores
- Define periodic evidence export/reconciliation procedures where allowed

Decision question: Can you produce complete, trustworthy operational and security evidence during and after disconnected periods?

### 4. Operations boundary pattern

Design principles:

- Define clear boundary ownership: platform, security, workload, and incident roles
- Document what actions are allowed locally vs what requires external coordination
- Build runbooks for isolation mode, degraded mode, and reconnection mode
- Test boundary transitions regularly (disconnect, sustain, reconnect)

Decision question: Are operating responsibilities explicit enough that teams can run safely under isolation pressure?

## Reference architecture flow (high level)

1. Classify workload and disconnection requirement
1. Define identity survivability model
1. Define trusted update ingress and validation chain
1. Define local logging/evidence architecture
1. Define operational boundaries and runbooks
1. Validate through drills (isolation + recovery + reconciliation)

## Common failure modes

- Assuming disconnected equals secure without governance discipline
- Identity design that depends on unavailable external services
- Ad hoc patching without provenance validation
- Logging that cannot support audit or incident reconstruction
- Unclear decision rights during isolation and reconnection

## Minimum evidence set

Maintain these artifacts for each disconnected workload environment:

- Disconnection requirement and risk rationale
- Identity survivability and privileged access design
- Update pipeline controls and rollback evidence
- Logging/retention configuration and access records
- Isolation/reconnection runbooks and exercise outcomes
- Residual-risk sign-off and exception register

## Recommended references

- [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- [Azure Local documentation hub](/azure/azure-local/)
- [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Sovereignty operational standards](/azure/cloud-adoption-framework/sovereignty/operational-standards)

## Key takeaway

Air-gapped and disconnected architectures succeed when identity, update flow, logging, and operations boundaries are engineered as a coherent operating model—not treated as isolated technical controls.

## Knowledge check

Which design approach is most appropriate for a disconnected sovereign workload?

A. Keep identity and update dependencies external to reduce local complexity

B. Build local identity survivability, controlled update ingress with validation, local tamper-aware logging, and explicit isolation/reconnection operations boundaries

C. Disable most logging to preserve performance during isolation

D. Treat disconnection as temporary and defer runbook design until operations mature

::: zone-end
