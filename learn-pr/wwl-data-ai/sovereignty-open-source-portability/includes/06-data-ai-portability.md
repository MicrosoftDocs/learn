::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f112812c-2198-43c7-a8db-7f3a086ee476]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Design portability for data platforms and AI workloads in sovereign contexts

- Identify model, inference, and runtime portability constraints

- Map cryptographic/key dependencies that can block portability

- Define readiness checks for data and AI migration across sovereign models

## Why this unit matters

Data and AI portability are often harder than application portability. Data gravity, model/runtime coupling, and key dependencies can prevent movement even when compute workloads are portable. Sovereign programs must treat data and AI portability as first-class design requirements.

## Data portability essentials

Portable data design should include:

- **Canonical schemas**<br>
  Platform-agnostic data definitions and versioning discipline.

- **Metadata portability**<br>
  Preserve classification, lineage, retention, and policy context during moves.

- **Controlled movement paths**<br>
  Repeatable export/import patterns with integrity checks and reconciliation.

- **Boundary-aware replication**<br>
  Residency and jurisdiction constraints applied to backup/replica patterns.

- **Operational observability continuity**<br>
  Keep monitoring, audit, and evidence signals consistent post-migration.

## AI portability essentials

AI portability requires portability of more than model files:

- **Model portability**<br>
  Artifact packaging, version control, and compatibility assumptions documented.

- **Inference/runtime portability**<br>
  Runtime dependencies (CPU/GPU profiles, orchestration, APIs, performance envelopes) validated in target environments.

- **Prompt/pipeline portability**<br>
  Inference workflows, policy controls, and safety guardrails transfer with the model lifecycle.

- **Evaluation portability**<br>
  Comparable test datasets and quality metrics across environments.

## Cryptographic and key dependencies

Portability can fail if cryptographic dependencies are not portable.

Plan for:

- Key custody model transitions (CMK, Managed HSM, EKM requirements)

- Certificate trust and rotation model continuity

- Re-encryption and key rollover workflows during migration

- Access approval and audit trace preservation for key operations

If key dependencies are unresolved, workload portability is not production-ready.

## Practical readiness checklist

Before moving data/AI workloads:

- Data schema and metadata portability validated

- Model and runtime compatibility tested in target environment

- Inference performance and reliability baselined

- Key/certificate transition plan approved

- Evidence and compliance mappings preserved after cutover

## Common failure patterns

- Moving model artifacts without moving evaluation and governance context

- Ignoring performance drift after runtime changes

- Treating residency as storage-only while metadata/log paths drift

- Key migration planned last, causing late-stage blocking issues

## Recommended references

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [External Key Management](/azure/azure-sovereign-clouds/public/external-key-management)

- [Foundry Local overview](/azure/azure-sovereign-clouds/private/foundry-local/overview)

## Key takeaway

Data and AI portability succeeds only when schema/metadata continuity, runtime compatibility, and cryptographic dependencies are engineered together, with evidence that sovereign controls remain intact after migration.

## Knowledge check

A team successfully migrates AI model files to a new sovereign environment, but key access workflows and evaluation baselines are not transferred. What is the best assessment?

- A. Portability is complete because model files moved<br>
- B. Only performance tuning remains<br>
- C. Portability is incomplete because governance, cryptographic dependencies, and evaluation comparability were not preserved<br>
- D. This is acceptable if inference starts successfully

::: zone-end
