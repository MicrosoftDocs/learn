::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=12224917-a153-4c1d-893d-8c6e13e4b232]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Define AI data boundaries across the full AI lifecycle, not only at rest
- Distinguish data classes in AI systems and apply governance controls by class
- Design boundary-aware data flows for sovereign AI workloads
- Specify evidence needed to prove AI data governance is working in production

## Why AI data boundaries are different

Traditional governance focuses on where business data is stored and who can access it. AI systems add dynamic data paths that often cross services and control planes in real time: prompts, retrieval context, generated output, moderation signals, telemetry, model artifacts, and operational logs.

Sovereign AI governance therefore requires explicit control of **what data moves, where it moves, who can touch it, and what evidence proves compliance** at each step.

## AI data boundary taxonomy

Use this taxonomy to structure governance decisions:

- **Prompt and interaction data**

  User input, system prompts, tool-call arguments, and session context.
- **Grounding and retrieval data**

  Documents, indexes, embeddings, metadata, and relevance traces used by RAG patterns.
- **Model and adaptation data**

  Base model artifacts, fine-tuning datasets, adapters/weights, evaluation corpora.
- **Output and downstream action data**

  Completions, extracted entities, generated summaries, decisions, and automation payloads.
- **Safety, security, and telemetry data**

  Content safety events, abuse signals, operational logs, diagnostics, and audit trails.

## Governance principles for sovereign AI boundaries

Apply these principles consistently:

- **Boundary-first architecture**

  Define allowed data paths before selecting services or models.
- **Purpose limitation and minimization**

  Only move the minimum data required for each inference or evaluation action.
- **Policy-enforced segmentation**

  Separate sensitive workloads by tenant, environment, key domain, and operational role.
- **Cryptographic authority alignment**

  Align encryption, key management, and operator access with legal and contractual obligations.
- **Retention and deletion discipline**

  Set explicit retention rules for prompts, outputs, logs, and evaluation artifacts.
- **Cross-boundary evidence by design**

  Every boundary crossing should be observable, attributable, and reviewable.

## Practical control model (what to implement)

For each AI workload, define and approve:

- **Data classes and sensitivity tiers**

  Example tiers: public, internal, confidential, highly regulated.
- **Permitted processing zones**

  Where each class can be ingested, transformed, inferred, and stored.
- **Prohibited data movements**

  Explicit “never” rules (for example, no regulated prompt data to non-approved evaluation environments).
- **Operator and support boundaries**

  Access pathways, approvals, just-in-time controls, and privileged activity logging.
- **Output governance rules**

  Classification, redaction, downstream sharing restrictions, and human review thresholds.
- **Evidence requirements**

  Logs, policy assignments, key usage traces, access approvals, retention proofs, and exception records.

## Common failure modes to prevent

- Treating residency as sufficient while ignoring prompt/output flow paths
- Allowing retrieval indexes or embeddings to bypass classification rules
- Governing model storage but not inference-time telemetry and logs
- Running cross-environment evaluation with production-sensitive data without controls
- Lacking evidence that boundary policies were actually enforced during incidents

## Minimum evidence pack for audit and executive assurance

Your AI boundary governance evidence should include:

- Data-flow inventory (authoritative version)
- Boundary policy set and exception register
- Access control and privileged action trail
- Key-management and cryptographic control mapping
- Retention/deletion enforcement records
- Boundary breach simulation or continuity drill outcomes
- Residual-risk decision record with accountable approver

## Recommended references

- [Sovereign CAF executive strategy (decision logic)](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- [Sovereign Public Cloud capabilities (including data/crypto controls)](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)
- [Foundry Local on Azure Local (sovereign AI runtime context)](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- [Purview Compliance Manager assessments (including AI-relevant templates)](/purview/compliance-manager-assessments)

## Key takeaway

AI sovereignty depends on governing the full movement of AI data—prompts, grounding, model artifacts, outputs, and telemetry—through explicit boundaries, enforceable controls, and audit-ready evidence.

## Knowledge check

Which approach best represents strong sovereign AI data-boundary governance?

A. Keep all AI logs indefinitely to simplify investigations

B. Focus governance on model hosting location; prompts and outputs can be handled by app teams later

C. Apply the same boundary policy to every workload regardless of risk and data class

D. Classify AI data types, define permitted/prohibited boundary crossings, enforce controls by policy and cryptographic authority, and maintain evidence for each crossing

**Answer: D.** Boundary governance covers the full AI data lifecycle, including prompts, outputs, retrieval, evaluation, and telemetry, with evidence of enforced controls.

::: zone-end
