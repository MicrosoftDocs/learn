::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=e1cec838-1a2e-462b-a734-b3c236896e4a]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Identify the core sovereign control domains for AI systems
- Map controls to AI lifecycle stages (design, build, deploy, operate, retire)
- Apply control depth proportionate to workload risk and obligations
- Define measurable control evidence for technical and executive assurance

## Why AI systems need a distinct sovereign control model

AI systems introduce control surfaces that are broader than traditional application stacks: model provenance, inference behaviour, retrieval boundaries, output handling, and operator interventions. Sovereign posture is achieved only when these surfaces are controlled as one system, with explicit accountability and evidence.

In practice, this means combining platform controls, security controls, governance controls, and operational controls into a single workload-level control baseline.

## Sovereign control domains for AI workloads

Use six domains to structure controls consistently:

- **Jurisdiction and legal enforceability**

  Ensure operating model, support paths, and contractual controls align with required legal boundaries.
- **Data boundary and governance**

  Govern prompts, grounding data, outputs, telemetry, and model artifacts with explicit movement rules.
- **Security and confidentiality**

  Apply identity controls, least privilege, encryption/key authority, network isolation, and runtime hardening.
- **Cloud and platform governance**

  Enforce policy baselines, configuration standards, exception workflows, and continuous compliance at scale.
- **Operations, continuity, and resilience**

  Validate degraded-mode operation, dependency-aware recovery, incident response, and failover constraints.
- **AI lifecycle and model governance**

  Control model selection, validation, release approvals, drift monitoring, rollback, and retirement evidence.

## Control implementation by lifecycle stage

Apply controls where they are most effective:

1. **Design**

   Define risk tier, data classes, prohibited flows, and required deployment posture before architecture finalization.
2. **Build**

   Enforce secure supply chain, dependency governance, reproducible artifacts, and policy-compliant environments.
3. **Deploy**

   Gate release on control checks: identity, network, key authority, logging, and approved model/version state.
4. **Operate**

   Monitor runtime behaviour, safety events, privileged actions, and policy drift with clear escalation thresholds.
5. **Retire or replace**

   Revoke access, archive mandatory evidence, enforce deletion/retention policies, and document residual risks closed.

## Control-depth model (right-size by risk)

Not every workload needs the same depth. Use a tiered model:

- **Baseline controls** for low-impact internal assistants
- **Enhanced controls** for regulated or customer-impacting AI decisions
- **Maximum controls** for mission-critical, legally constrained, or high-harm scenarios

This avoids over-engineering low-risk workloads while ensuring defensible rigor where it matters most.

## Common control gaps in sovereign AI programs

- Strong platform policy with weak model governance
- Good security posture but poor output-control and downstream-use governance
- Runtime monitoring without clear operator accountability
- Compliance mapping without incident-time evidence quality
- Continuity plans that ignore AI-specific dependencies (model endpoint, retrieval index, safety service)

## Minimum control evidence set

For each production AI workload, maintain:

- Approved control baseline and risk tier record
- Policy assignments and compliance status trends
- Access and privileged-operation audit trail
- Model provenance and release approval history
- Runtime safety/security event records
- Continuity test results and remediation actions
- Residual-risk decision with accountable approver

## Recommended references

- [Sovereign CAF executive strategy (decision framework)](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)
- [Foundry Local on Azure Local (AI runtime governance context)](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- [Purview Compliance Manager assessments](/purview/compliance-manager-assessments)

## Key takeaway

Sovereign AI control is not a single setting—it is a coordinated control baseline across legal boundaries, data governance, security, platform governance, operations resilience, and model lifecycle management, proven continuously with evidence.

## Knowledge check

Which statement best describes an effective sovereign control strategy for AI systems?

A. Apply one static control set to all AI workloads to simplify operations

B. Use a risk-tiered control baseline across sovereign domains and lifecycle stages, with measurable evidence for each control objective

C. Prioritize model accuracy first and defer governance controls until after launch

D. Focus on jurisdiction and data residency only, since other controls are standard cloud practices

**Answer: B.** Control depth follows workload risk and obligations. Controls span sovereign domains and lifecycle stages and need measurable evidence.

::: zone-end
