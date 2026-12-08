::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=e63d52c5-71af-4821-9589-a672bd6a9b57]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

An AI assistant can keep its source records in an approved region and still raise sovereignty questions. Where do its prompts and completions go? Who can operate its pipelines, change its model, or inspect its logs?

For enterprise and public-sector teams, those questions connect AI sovereignty to everyday architecture decisions. A workload-level decision framework helps you identify the required controls, match them to Microsoft Sovereign Cloud capabilities, and avoid imposing restrictions that the application doesn't need.

## What AI sovereignty means

AI sovereignty is the ability to govern **where AI data is processed, who can operate the system, how models are controlled, and what evidence proves compliance**.

That scope extends beyond the source records an assistant uses. It includes:

- Prompts, completions, and grounding data.
- Model artifacts and fine-tuning assets.
- Inference and runtime telemetry and logs.
- Operator access to AI pipelines and infrastructure.

The aim isn't to apply the greatest possible restriction to all of these elements. It's to identify the controls the application needs while preserving the cloud capabilities it can safely use.

:::image type="content" source="../media/cloud-value-sovereign-control.png" alt-text="Diagram comparing cloud value and sovereign control across cloud deployment models." lightbox="../media/cloud-value-sovereign-control.png":::

## Work from AI risk to a control decision

Apply the following sequence to each AI application. Two assistants in the same organization can have different data, operator, and continuity requirements.

Start by **classifying the risk**. Consider the sensitivity of the data, regulatory exposure, mission criticality, and the potential impact of misuse. This assessment gives you the basis for deciding which controls are necessary.

Then **define the required controls** across data boundaries and residency, access and operator oversight, encryption and key sovereignty, model governance and traceability, and continuity. Treat these as related decisions: keeping grounding data in a region doesn't resolve who can operate the model.

With the requirements clear, **evaluate Sovereign Public Cloud controls first**. Apply policy guardrails and landing-zone governance as the baseline. Where gaps remain, consider confidential computing, Managed HSM or mandated external key management, and enhanced operational transparency controls.

**Escalate the deployment model only when necessary.** A requirement for local or disconnected infrastructure can lead you to Sovereign Private Cloud patterns. A national operator mandate can lead you to a National Partner Cloud. Without those requirements, adding the relevant controls to the public cloud baseline might be sufficient.

Finally, **prove the controls with evidence**. Define the audit logs, approvals, key-governance records, policy compliance results, and incident and continuity test artifacts you need before the application enters production.

The Cloud Adoption Framework (CAF) decision tree provides a way to check the model choice against the application's requirements.

:::image type="content" source="../media/sovereignty-decision-tree.png" alt-text="Diagram of the Cloud Adoption Framework decision tree for sovereignty requirements and connected or disconnected deployment options." lightbox="../media/sovereignty-decision-tree.png":::

## Match the model to the requirement

For a regulated AI assistant that needs strict access governance and auditable operations, start by evaluating Sovereign Public Cloud with strong policy and access controls. Add confidentiality and key sovereignty controls where the risk assessment requires them. Don't assume that regulated data alone creates a requirement for disconnected infrastructure.

If the application must operate locally without a connection to Azure public cloud services, evaluate Sovereign Private Cloud patterns instead. If local or national operating authority is mandated, evaluate the National Partner Cloud pattern. In each case, the requirement explains the model choice.

## Avoid gaps in AI governance

An AI sovereignty design can look complete while leaving important gaps. Focusing only on data residency can overlook model governance or operator access to AI pipelines. Applying maximum restrictions everywhere can add complexity without addressing a specific obligation. Launching before evidence requirements are defined makes the controls harder to demonstrate.

Keep the decision tied to the application: identify the required outcomes, apply the minimum sufficient controls, and verify them with evidence. Change the deployment model when mandatory requirements demand it, not simply because the workload uses AI.

::: zone-end
