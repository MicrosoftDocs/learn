Your organization's AI governance requirements vary dramatically across different contexts: the marketing team experimenting with sentiment analysis needs different controls than the finance team deploying fraud detection models in production. Microsoft Foundry addresses this complexity through hierarchical policy inheritance that balances consistency with flexibility.

## Establish base security policies

Start by defining organization-wide security requirements and selecting applicable Azure Policy definitions for the resource types you deploy. For Azure OpenAI resources, supported controls include restricting public network access, disabling local key authentication when Microsoft Entra ID authentication is required, and configuring diagnostic settings. Public network access and key authentication aren't anonymous access. Enable and authorize managed identities where supported and appropriate for the workload.

Azure OpenAI encrypts persisted data at rest by default with Microsoft-managed keys. Customer-managed keys provide an additional key-management option when your organization requires it; they don't enable encryption on otherwise unencrypted storage. For more information, see [Azure OpenAI encryption of data at rest](/azure/ai-foundry/openai/encrypt-data-at-rest).

Review the supported resource types, properties, and effects of each [built-in policy definition](/azure/governance/policy/samples/built-in-policies#azure-ai-services). A policy with the Deny effect can reject a noncompliant create or update request before it reaches the resource provider. Audit policies report findings rather than block deployment, and policies that deploy diagnostic settings require the appropriate configuration and permissions. Assign and test the policies at the intended scope instead of assuming that an existing baseline automatically covers every AI workload.

Building on these universal controls, you can then layer environment-specific policies that adjust governance strictness based on risk profiles.

## Implement environment-specific controls

Development environments typically need relaxed quotas and broader service approval lists to enable rapid experimentation. For example, your development policy might allow any Azure AI service, set GPU quota limits at 10 vCPUs per project, and autoapprove all requests under **$500** monthly cost. 

Production environments require the opposite approach: 
- Strict service lists limited to validated AI models
- Mandatory approval workflows for any new deployment
- Cost thresholds requiring executive sign out above **$5,000** monthly spend

Assign the policies at the appropriate subscription or resource-group scope, and use tag conditions in the policy rules to apply different requirements to resources tagged with `Environment: Dev` or `Environment: Prod`. The assignment scope determines which resources are evaluated; the tag conditions determine when each rule applies.
:::image type="content" source="../media/implement-environment-quotas-controls.png" alt-text="Diagram that illustrates business unit policies addressing organizational boundaries and budget ownership.":::

At the same time, business unit policies let you address organizational boundaries and budget ownership.

## Define business unit policies

Each business unit manages distinct budgets and faces different regulatory requirements. Your healthcare division might enforce policies requiring all customer data to remain in HIPAA-compliant regions, while your retail division prioritizes cost optimization over geographic restrictions. Business unit policies operate at the management group or subscription level, inheriting base security policies while adding unit-specific rules.

Consider a scenario where the finance team gets monthly Azure OpenAI budget allocation of **$50,000** and the marketing team receives **$20,000**. The organization configures its deployment workflow to check proposed deployments against these allocations. When finance requests resources with estimated costs that would exceed its allocation, the workflow routes the request to their VP for approval before submitting the deployment.

:::image type="content" source="../media/implement-environment-specific-controls.png" alt-text="Diagram that illustrates environment-specific controls.":::

This becomes especially important when you need to balance innovation velocity with compliance requirements across multiple jurisdictions.

## Configure data residency and compliance policies

Data residency policies ensure that AI workloads processing customer data deploy only to approved Azure regions. If your organization operates in the European Union, you might define a compliance policy requiring all production AI services to provision in `westeurope` or `northeurope` regions exclusively. The policy engine evaluates region specifications during request submission and rejects deployments targeting noncompliant regions before any resources are created. Unlike manual governance approaches that rely on post-deployment audits, this preventive enforcement eliminates compliance violations before they occur. Foundry also supports policy exemptions for specific scenarios—perhaps your data science team needs temporary access to a preview AI service available only in `eastus` for evaluation purposes. In such cases, the approval workflow routes the exemption request to your compliance officer for documented approval.

Now that you understand policy types and scopes, let's examine how these policies interact when multiple rules apply to a single request. The following diagram illustrates policy inheritance across organizational hierarchies:

:::image type="content" source="../media/data-resilience-policy-approval.png" alt-text="Diagram that illustrates policy inheritance across organizational hierarchies.":::

## Policy evaluation hierarchy

When a developer requests an Azure OpenAI deployment, Azure Policy independently evaluates each applicable policy assignment. Your organization can layer base security, business unit, and environment-specific requirements through assignments at appropriate scopes, but these organizational categories don't define an evaluation order. The effects of applicable assignments are cumulative; a lower-level assignment doesn't override an inherited restriction.

For example, suppose an inherited policy with the Deny effect restricts resource deployments to `westeurope`, while a development resource-group policy permits both `westeurope` and `eastus`. A request to deploy in `eastus` is still denied by the inherited policy. The development policy doesn't cancel that restriction. For more information, see [Layering policy definitions](/azure/governance/policy/concepts/effect-basics#layering-policy-definitions).

With this hierarchical understanding in place, you're ready to examine the specific policy types and their practical applications. The following table shows common governance scenarios and their corresponding policy implementations:

:::image type="content" source="../media/hierarchical-policy-structure-microsoft-foundry.png" alt-text="Diagram showing organization at top with base security policy applied universally.":::


*Hierarchical policy structure in Microsoft Foundry showing base policies inherited across organizational units with environment-specific customizations*




