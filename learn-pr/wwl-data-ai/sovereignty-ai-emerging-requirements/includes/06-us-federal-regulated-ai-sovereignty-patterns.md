::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=812c3373-700d-4139-9d86-d8980325a479]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain why US Federal and regulated sectors require stricter sovereign AI design and operating choices
- Categorize AI workloads by impact and map obligations to controls without treating compliance as architecture
- Select the right operating pattern (connected, constrained-connectivity, or isolated/disconnected) based on mission and risk
- Define a defensible obligation → pattern → control → evidence decision path

## Why this matters

US Federal and highly regulated sectors (defense, critical infrastructure, healthcare, financial services, public safety) operate under layered obligations: statutory, contractual, operational, and mission-assurance requirements. For AI systems, these obligations apply to prompts, grounding data, outputs, model operations, operator access, and runtime boundaries. “Compliant hosting” alone is not enough; you need a workload-level sovereign AI posture with auditable evidence.

## Regulated-context pressure points

- Data sensitivity and spill risk across prompts, retrieval, and outputs
- Operator trust and support-path restrictions
- System integrity and supply-chain assurance for models and dependencies
- Mission continuity under degraded or constrained connectivity
- Evidence quality for internal oversight and external audit

## Workload categorization

- Category A: Administrative productivity AI

  Lower mission impact; strong baseline controls and clear usage boundaries.
- Category B: Regulated decision-support AI

  Higher impact; enhanced controls, traceable outputs, stricter review/accountability.
- Category C: Mission-critical/high-consequence AI

  Maximum control depth, constrained operations, continuity-tested delivery patterns.

## Pattern options and when each fits

- Pattern 1: Connected sovereign AI (controlled connectivity)

  Best when obligations can be met with strong policy/governance controls and no hard disconnection requirement.
- Pattern 2: Constrained-connectivity AI (synchronized boundary)

  Best when connectivity is limited to governed pathways/windows with strict import/export and reconciliation controls.
- Pattern 3: Isolated/disconnected AI (local-first operations)

  Best when mission or policy requires sustained operation without internet dependency.

## Deployment and control implications

## Choose deployment patterns based on obligations, not preference:

- Sovereign Public patterns where required controls can be met via platform capabilities and policy enforcement
- Sovereign Private patterns where tighter environmental/operator control is required
- Constrained or disconnected patterns where continuity and boundary mandates require local autonomy

## Apply controls across six domains:

- Identity and privileged access
- AI data boundaries (prompt, grounding, output, telemetry)
- Model lifecycle governance (intake, validation, release, rollback)
- Cross-boundary transfer guardrails (import/export controls)
- Operational resilience (patching, incident response, recovery under constraint)
- Evidence and assurance (audit artifacts, residual-risk records)

## Practical decision method

1. Classify workload impact and mission consequence
2. Determine applicable obligations and connectivity constraints
3. Map obligations to control outcomes and evidence thresholds
4. Select the least restrictive viable pattern (connected/constrained/isolated)
5. Record residual risk, alternatives considered, and accountable approval

## Common anti-patterns

- Using certification/compliance inheritance as full workload assurance
- Defaulting all regulated AI to full isolation without requirement basis
- Treating compliance labels as architecture decisions
- Prioritizing model performance while under-designing operations/evidence
- Delaying residual-risk governance until after production

## Minimum evidence package

## For each regulated AI workload, maintain:

- Workload category and impact rationale
- Obligation-to-control mapping
- Pattern/deployment decision record with alternatives
- Access, key, policy, and model-governance trails
- Transfer approvals and boundary logs
- Incident/continuity test outcomes and remediation status
- Residual-risk sign-off authority

## Recommended references

- [Sovereign CAF executive strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)
- [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- [Foundry Local on Azure Local](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- [Azure Government hub](/azure/azure-government/)
- [Purview Compliance Manager assessments](/purview/compliance-manager-assessments)

## Key takeaway

US Federal and regulated AI sovereignty decisions should be workload-based: map obligations to controls, choose the least restrictive viable operating pattern, and sustain the choice with auditable evidence and explicit residual-risk governance.

## Knowledge check

Which approach is most defensible for US Federal and regulated AI sovereignty decisions?

A. Categorize workloads by impact, map obligations to controls/evidence, choose the best-fit connected/constrained/isolated pattern, and document residual risk

B. Use one maximum-control architecture for every AI workload

C. Prioritize model performance first and retrofit governance later

D. Assume platform compliance automatically satisfies workload-level AI obligations

**Answer: A.** Workload impact and obligations determine the viable operating pattern. Document control evidence, alternatives, residual risk, and accountable approval.

::: zone-end
