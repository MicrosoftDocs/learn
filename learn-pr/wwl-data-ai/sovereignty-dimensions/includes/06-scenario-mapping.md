::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=89f65e67-16df-4c81-a414-87892ca9289d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose you assess Lamna Healthcare Company's booking, patient AI, and emergency systems. Only emergency systems require prolonged disconnected operation. One industry doesn't imply one architecture.

## Start with the workload trigger

Build on your dependency assessment: classify data and criticality, identify obligations, and define evidence. Consider residency, jurisdiction, access, key custody, AI processing boundaries, continuity, and ownership.

Use the decision tree to identify candidate models, not as a legal determination or deployment procedure.

:::image type="content" source="../media/10-scenario-to-model-decision-tree.png" alt-text="Diagram of a decision tree comparing public, customer-operated private, disconnected, and nationally operated partner cloud models." lightbox="../media/10-scenario-to-model-decision-tree.png":::

Evaluate public cloud controls first when they meet requirements. Consider private cloud for required local infrastructure control. Assess [National Partner Clouds](/azure/azure-sovereign-clouds/partner/overview-national-partner-clouds) for independent national ownership and operation, regardless of connectivity requirements; this decision isn't limited to the diagram's disconnected branch.

## Check evidence and trade-offs

Verify supported services, operator responsibilities, confidentiality controls, and recovery behavior. National Partner Clouds are part of the Sovereign Partner Ecosystem, not interchangeable with every partner service.

:::image type="content" source="../media/11-decision-tree-final-check.png" alt-text="Diagram prompting evidence verification, minimum sufficient control selection, and tested continuity procedures before deciding." lightbox="../media/11-decision-tree-final-check.png":::

## Explore workload scenarios

Choose a scenario. Pause at the decision prompt before reading the approach. These examples suggest assessments, not regulatory guarantees.

### [Public sector](#tab/public-sector)

**Scenario:** A citizen portal needs regional storage and auditable access.

**Decide:** Is national ownership mandatory?

**Approach:** Evaluate public cloud residency controls, governed access, and approval records.

**Escalate:** Assess national partner options for ownership mandates, or private cloud for required local control.

### [Financial services](#tab/financial-services)

**Scenario:** A payment service needs key custody and recovery evidence.

**Decide:** Must root keys remain outside Microsoft infrastructure?

**Approach:** Evaluate supported customer-managed keys, access governance, and recovery tests.

**Escalate:** Assess external key management for explicit external-custody requirements, including its availability dependencies.

### [Healthcare and AI](#tab/healthcare-ai)

**Scenario:** Lamna Healthcare Company's AI service processes sensitive patient data.

**Decide:** Must inference remain in a locally controlled environment?

**Approach:** Verify processing boundaries, access records, and supported confidentiality controls.

**Escalate:** Evaluate local execution when required; sensitivity alone doesn't prescribe private cloud.

### [Critical infrastructure](#tab/critical-infrastructure)

**Scenario:** Plant operations must continue through prolonged connectivity loss.

**Decide:** Do identity, keys, and management remain available?

**Approach:** Map dependencies and rehearse recovery with retained test evidence.

**Escalate:** Evaluate supported disconnected capabilities for critical systems, while retaining suitable connected services for other workloads.

---

Apply the same reasoning to your workload: identify the requirement that changes the model decision, then verify controls with evidence.

::: zone-end
