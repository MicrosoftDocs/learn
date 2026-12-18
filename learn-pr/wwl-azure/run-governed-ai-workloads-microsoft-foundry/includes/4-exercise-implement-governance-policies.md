This section covers two hands-on exercises that explore governance policies for AI infrastructure using Microsoft Foundry.

- **Exercise 1** focuses on understanding and configuring quotas and limits for Microsoft Foundry model deployments. In this exercise, learners explore quota considerations for Serverless API deployments, including Standard deployment types, and distinguish them from managed compute deployments. By examining how tokens‑per‑minute (TPM) and requests‑per‑minute (RPM) limits are enforced at regional, subscription, and model levels, learners gain insight into how capacity planning and quota allocation affect scalability, cost management, and deployment strategy for enterprise AI workloads.


- **Exercise 2** builds on this foundation by introducing usage controls with AI gateway capabilities in Azure API Management. Learners import a Foundry model API, configure a tokens-per-minute rate limit, and test successful and throttled requests through the gateway. This exercise demonstrates how gateway policies complement underlying model and subscription limits.

Learners can find the full list of labs and launch each exercise directly by visiting Govern [AI-ready Infrastructure](https://go.microsoft.com/fwlink/?linkid=2346535) GitHub repository, which serves as the single entry point for the course’s hands‑on activities.

## Exercise 1: Configure quotas and limits for Microsoft Foundry models
### Estimated duration
15 minutes
## Background information
Quotas and limits in Microsoft Foundry depend on the deployment option and model you choose. The [deployment overview](/azure/foundry/concepts/deployments-overview) describes the following options:
- **Serverless API**: Deploy supported Foundry Models by using deployment types such as Standard, provisioned throughput, or batch.
- **Managed compute**: Deploy supported open-source, partner, and custom models on dedicated GPU capacity managed by Foundry.
- **Foundry Local on Azure Local (preview)**: Deploy eligible models to Azure Arc-enabled Kubernetes clusters on connected Azure Local infrastructure that your organization owns and operates.

This exercise focuses on cloud model deployments. The Azure Local preview is a separate infrastructure scenario and isn't part of the exercise.

### Serverless API deployments
Serverless API is the preferred deployment option for supported Foundry Models. It includes Standard, provisioned throughput, batch, and other deployment types. Regional, data zone, and global processing options depend on the model and deployment type.

Serverless API deployments are available in Foundry resources and Azure OpenAI resources; they don't require an Azure AI hub. Azure OpenAI resources expose Azure OpenAI models, while Foundry resources provide access to the broader supported model selection.

For models and deployment types that use regional TPM allocation, quota is assigned to your subscription by region, model, and deployment type. You allocate TPM to each deployment from the applicable quota pool. As you create deployments and allocate TPM, the remaining available quota in that pool decreases. If the pool has insufficient quota, reduce allocations to other deployments that use the same pool or request a quota increase, subject to eligibility and approval.

For these deployments, the assigned TPM determines the tokens-per-minute rate limit enforced on inference requests. A requests-per-minute (RPM) limit also applies, with the TPM-to-RPM relationship depending on the model.

Regional allocation isn't universal. Foundry is introducing shared subscription-level quota pools for supported models: Global Standard deployments of the same model and version share a pool across regions, while Data Zone Standard deployments share a pool within each data zone. The highest quota scope remains the Azure subscription. Check the current quota rules for your selected model and deployment type rather than assuming that each region has a separate pool. For details, see [Subscription-level quota management](/azure/foundry/openai/quotas-limits#subscription-level-quota-management).

### Azure OpenAI quotas and limits
There are also default quotas and limits that apply to Azure OpenAI, which define, for example, maximum number of Azure OpenAI resources per subscription and per region, maximum standard deployments per resource, or maximum fine-tuned model deployments. 

### Managed compute deployments
Managed compute hosts supported open-source, partner, and custom models on dedicated GPU capacity managed by Foundry. Deployments use the unified Foundry project endpoint and don't require an Azure AI hub. Availability depends on the selected model.

Billing is hourly per accelerator SKU. Managed compute quota is granted per accelerator SKU and region through the Foundry quota process, separately from Azure virtual machine quota. For current requirements, see [Managed compute deployment](/azure/foundry/concepts/deployments-overview#managed-compute-deployment).

### Scenario
Your company plans to develop a global analytics platform that will integrate conversational agents and batch inference workflows for tasks such as financial forecasting and scientific research. The current focus is on exploring quotas, limits, and capacity allocation in Microsoft Foundry to understand how resources can be managed and scaled effectively. This exploration provides insights to guide decisions about platform structure, regional rollout, and cost management as the platform evolves toward broader adoption.


:::image type="content" source="../media/foundry-resources-scaled-managed.png" alt-text="Diagram summarizing how Microsoft Foundry model deployments use token and request quotas.":::

### Prerequisites
- **Azure subscription**: If you don't have an Azure subscription, [create a free account](https://azure.microsoft.com/pricing/purchase-options/azure-account?cid=msft_learn) before you begin.
- **Permissions**: To create Azure AI Services resources, you should have the Owner role assigned at the Azure subscription or the target resource group level.
- Familiarity with Microsoft Foundry model deployment

[:::image type="content" source="../media/launch-exercise-button.png" alt-text="Button to launch exercise.":::](https://go.microsoft.com/fwlink/?linkid=2346533)


## Exercise 2: Enforce token limits with AI Gateway
### Estimated duration
30 minutes, plus resource provisioning time.
### Background information
Azure API Management (APIM) provides AI gateway capabilities for model endpoints hosted in Microsoft Foundry. In this exercise, you import a Foundry model API into APIM, configure the `llm-token-limit` policy, and test requests through the gateway.

Gateway policies apply only to requests sent to the APIM endpoint. Calls sent directly to the Foundry endpoint bypass these controls. The policy scope and `counter-key` determine which requests share a token counter. This exercise uses an API-level policy and a constant key so callers of this lab API share one limit. It doesn't automatically apply a limit to an entire Foundry project.

The [llm-token-limit policy](/azure/api-management/llm-token-limit-policy) supports two complementary controls:

- **Tokens-per-minute (TPM) rate limit**: Returns **429 Too Many Requests** when the token rate limit is exceeded. Basic v2 and other v2 tiers use a token bucket algorithm. Classic tiers use a sliding window.
- **Total token quota**: Returns **403 Forbidden** when the token quota is exceeded. Quota periods use fixed UTC boundaries, such as the start of an hour, day, or month.

These controls complement the model deployment's underlying limits. Token counts are tracked independently at each gateway, not aggregated across regional gateways. Concurrent requests can temporarily exceed a configured limit before responses update the counter. Token limits help control consumption, but they aren't an exact monetary spending cap. Changing a limit doesn't erase recorded usage.

This exercise uses Basic v2, but the policy also supports Developer, Basic, Standard, Standard v2, Premium, and Premium v2. Basic v2 isn't an exclusive requirement, and the APIM instance doesn't have to be in the same region as the Foundry resource.

Create the APIM instance and manage its policies in the Azure portal. The former **Add AI Gateway** linking flow in Foundry is no longer available, and token settings for existing APIM links are read-only in Foundry. API Management also supports other policies, such as authentication and routing. The separate Azure AI Gateway service isn't used in this exercise. For details, see [Gateway options in Microsoft Foundry](/azure/foundry/configuration/enable-ai-api-management-gateway-portal).

### Scenario
Your company is planning to develop a global customer engagement and knowledge automation platform that integrates virtual support agents and document analysis workflows to streamline operations such as customer service, compliance reviews, and internal knowledge discovery.

To prepare for this initiative, you create a Foundry project, deploy a chat completion model, and place an APIM gateway in front of its API. You test a shared token rate limit to understand how gateway policies help prevent individual workloads from exhausting shared capacity.

### Prerequisites
- **Azure subscription**: If you don't have an Azure subscription, [create a free account](https://azure.microsoft.com/pricing/purchase-options/azure-account?cid=msft_learn) before you begin.
- **Permissions**: Use an account with the Owner role on the subscription or lab resource group. The API import assigns the gateway's managed identity an **Azure AI User** role on the Foundry resource, so Contributor alone doesn't provide all required permissions.
- Familiarity with Microsoft API Management

> [!IMPORTANT]
> This exercise creates a paid Basic v2 API Management instance and uses a pay-as-you-go model deployment. APIM incurs charges while the instance exists, even when you aren't sending requests. Delete the lab resource group when you finish.

[:::image type="content" source="../media/launch-exercise-button.png" alt-text="Button to launch exercise.":::](https://go.microsoft.com/fwlink/?linkid=2346534)

