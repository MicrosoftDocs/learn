::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=54b59f74-7018-432e-ab8e-1f1a056ad8e7]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose you review Humongous Insurance's portal, transaction engine, and sensitive AI service. A shared regional deployment simplifies operations, but each workload has different confidentiality and recovery needs. You need a repeatable assessment, not one architecture copied three times.

## Turn obligations into requirements

Building on the residency distinction, evaluate data sovereignty through jurisdiction, location, access, cryptographic control, data-in-use protection, and continuity.

For each workload, record the obligation, control owner, implementation, required evidence, and review trigger. Include logs, metadata, backups, and support data when they're in scope. Ask legal specialists to identify applicable obligations instead of assuming that data location determines every jurisdictional question.

For the transaction engine, a requirement might specify customer control of encryption keys. The evidence includes key configuration, authorized roles, rotation procedures, and recovery test results.

## Choose cryptographic controls deliberately

Customer-managed keys let you manage keys for supported services. They don't automatically mean the key hardware resides outside Microsoft infrastructure.

If an explicit requirement mandates external root key custody, evaluate [external key management](/azure/azure-sovereign-clouds/public/external-key-management). You also take responsibility for external hardware security module (HSM) availability, connectivity, performance, and recovery. Stronger physical custody introduces another availability dependency.

For sensitive AI processing, assess supported confidential computing separately. Encryption at rest doesn't protect every processing scenario, and key custody alone doesn't establish an AI service's data handling boundaries.

## Apply a workload-based method

Use the following sequence to connect your assessment to evidence. The dependency stack in the diagram is a planning aid, not a certification or compliance score.

:::image type="content" source="../media/09-dependency-stack-map-how-to-use.png" alt-text="Diagram showing how to assess dependency sensitivity, identify external dependencies, define controls, choose operating models, and validate evidence." lightbox="../media/09-dependency-stack-map-how-to-use.png":::

Classify the workload first. Define control requirements, then compare operating models and implement repeatable controls. Finally, test effectiveness and record residual risks with accountable owners.

For the portal, residency configuration and governed access might suffice. The transaction engine adds key recovery tests. The AI service adds processing-boundary and confidentiality evidence. This proportionate approach explains why the workloads differ.

Consider this failure condition: your key service becomes unavailable during recovery. What evidence demonstrates that the transaction engine can still meet its recovery objective?

Review the assessment when regulations, services, dependencies, or workload sensitivity change. Sovereignty is an ongoing governance discipline, not a one-time location setting.

::: zone-end
