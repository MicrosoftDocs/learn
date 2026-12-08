::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=968207a5-0b43-404d-ad96-ef367c9c777d]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define sovereign AI as a workload-level control model, not a location-only requirement
- Identify the control surfaces unique to AI workloads (data, model, runtime, operator, evidence)
- Apply a practical decision flow for choosing sovereign AI deployment patterns
- Recognize emerging AI sovereignty requirements that should influence architecture now

## Why sovereign AI is different

AI expands sovereignty scope beyond traditional application controls. You now need to govern not only stored data, but also prompts, completions, grounding context, model artifacts, inference runtime behavior, and human/operator actions around those systems.

This means sovereign AI decisions must combine architecture, operations, and assurance evidence from day one.

## Sovereign AI scope: what must be controlled

A practical sovereign AI scope includes:

- **Input and output data**

  Prompts, completions, retrieved context, and generated content pathways.
- **Model and artifact governance**

  Model origin, versioning, registry controls, deployment approvals, and rollback integrity.
- **Runtime and inference controls**

  Where inference runs, who can operate it, how APIs are exposed, and what is logged.
- **Operator and support controls**

  Privileged access governance, approvals, and tamper-evident operational traceability.
- **Evidence and compliance outputs**

  Continuous proof that controls are effective under normal and incident conditions.

## Sovereign AI decision flow (workload-first)

Use this sequence for each AI workload:

1. Classify risk (data sensitivity, misuse impact, regulatory exposure, mission criticality)
2. Define mandatory controls (residency, confidentiality, operator oversight, continuity, model governance)
3. Start with minimum sufficient controls in Sovereign Public patterns where feasible
4. Escalate to Sovereign Private / disconnected AI patterns when obligations require stronger local control
5. Define assurance evidence before production (not after)

This aligns with current Sovereign CAF decision logic and the risk/resilience framing used across your module set.

## Emerging requirements you should design for now

- **AI regulation alignment is becoming explicit and auditable**

  Compliance Manager now highlights AI-focused templates (EU AI Act, ISO/IEC 23894:2023, ISO/IEC 42001:2023, NIST AI RMF 1.0), signaling that AI-specific assurance expectations are now first-class compliance artifacts.
- **Inference control planes are maturing quickly**

  Foundry Local on Azure Local introduces Arc-managed extension patterns, model catalog synchronization, structured evaluation jobs, multi-auth endpoint controls, and disconnected operation support—indicating sovereign AI operations are moving from concept to operational platform discipline.
- **Runtime safety is shifting left into platform controls**

  Content safety guardrails in preview, model lifecycle controls, and secured endpoint patterns show a trend toward policy-driven AI runtime governance rather than app-only guardrails.
- **Portability and reversibility are becoming sovereignty requirements, not optional architecture quality**

  AI model/runtime portability, dependency visibility, and fallback pathways are increasingly tied to resilience and sovereign risk acceptance.
- **Operational evidence quality is now a strategic differentiator**

  Teams that can prove operator governance, model control, and continuity behavior will move faster through compliance and executive risk decisions.

## Practical control stack for sovereign AI fundamentals

Map controls across five dimensions:

- **Data boundary and governance** (residency + lifecycle + lineage context)
- **Confidentiality and key authority** (CMK/Managed HSM/EKM where required + in-use protection patterns)
- **Operator oversight and auditability** (governed access, traceability, review)
- **Policy and governance enforcement** (codified controls, exception discipline)
- **Continuity and resilience** (degraded-mode AI operations, dependency-aware recovery)

## How named-source guidance informs this module

Based on the referenced internal material streams, the strongest shared direction is:

- treat AI sovereignty as **risk-managed workload governance**, not binary model placement
- make **contractual, operational, and technical controls** explicit in design decisions
- design for **evidence and residual-risk transparency** at executive governance level

This is consistent with the field direction associated with Rob Elsinga’s risk/resilience framing and the curriculum progression tied to Mitch Leppo, Rob Goodrich, and Lisa Swanson content streams.

## Recommended references

- [Sovereign CAF executive strategy (decision framework)](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- [Sovereign Public Cloud capabilities (Data Guardian, EKM, Confidential Computing, SCP)](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)
- [Foundry Local on Azure Local (latest sovereign AI runtime guidance)](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- [Purview Compliance Manager assessments (AI regulations)](/purview/compliance-manager-assessments)

## Key takeaway

Sovereign AI fundamentals are about controllability and provability: you must govern data, models, runtime operations, and operator actions as one integrated system, then demonstrate control effectiveness with audit-ready evidence as requirements evolve.

## Knowledge check

Which statement best reflects a sovereign AI fundamentals approach?

A. Sovereign AI is a workload-level control and assurance model that governs prompts/data, model lifecycle, runtime operations, and operator evidence—not just deployment location

B. Sovereign AI is achieved once data is stored in a compliant region

C. Sovereign AI should default to maximum isolation for every workload regardless of risk

D. Sovereign AI governance can be deferred until after pilot completion

**Answer: A.** Sovereign AI combines data, model, runtime, and operator governance with assurance evidence. Deployment location alone doesn't establish that posture.

::: zone-end
