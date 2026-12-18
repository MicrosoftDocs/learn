You've configured security principals that define *who* can access your AI resources. Now you need to establish *where* those permissions apply and *how* policies cascade through your infrastructure. Azure's scope hierarchy—Management Groups, Subscriptions, Resource Groups, and Resources—provides the organizational framework that makes this possible. Unlike a flat permission model where you'd manage access to hundreds of individual resources, Azure's hierarchy lets you assign policies once at a higher scope and watch them automatically apply to everything below.

Consider how this mirrors familiar file system organization. Management Groups sit at the top like drive letters, representing your entire organization or major business divisions. Subscriptions nest within management groups like top-level folders, typically separating environments (production, development, testing) or business units (sales, marketing, operations). Resource Groups function like project folders, collecting related AI resources that share a common lifecycle—all components for your customer sentiment analysis project live together in one resource group. Finally, individual Resources are the files themselves: specific ML workspaces, storage accounts, and AI service instances. This hierarchical structure becomes powerful when combined with inheritance: assign a policy at the management group level, and it flows down through subscriptions, resource groups, and ultimately applies to every individual resource.

:::image type="content" source="../media/azure-subscriptions-nest-management-groups.png" alt-text="Diagram showing how subscriptions nest within management groups like top-level folders.":::

With this foundation in place, let's explore how your AI platform maps to this hierarchy. Suppose your organization runs AI workloads across three business units: retail analytics, fraud detection, and customer service automation. You create a management group called "AI Platform" that contains organization-wide policies like "All storage accounts must use encryption at rest" and "AI resources only deploy to approved regions." Below this management group, you create separate subscriptions for production and development environments. The production subscription enforces strict change control and requires approval for all deployments, while the development subscription allows your data scientists flexibility to experiment with new services. This environment separation—achieved through subscription boundaries—prevents experimental work from impacting production stability while maintaining consistent security baselines through inherited policies.

## Applying resource groups for project and lifecycle boundaries

Building on this concept, resource groups provide your next level of organization. Within your production subscription, you create one resource group for each major AI project. The "customer-sentiment-production" resource group contains your ML workspace, associated compute clusters, the storage account holding training data, and the Azure AI Services instance providing text analytics. These resources share a common lifecycle: they were created together for the sentiment analysis project, they scale together as usage grows, and they'll eventually be decommissioned together when the project migrates to a new architecture. Grouping them makes permission management straightforward—grant your data science team Contributor access to this resource group, and they can work with all resources inside it without requiring individual permissions on each component.

Resource groups also provide a dimension for cost reporting. Filter or group Cost Management data by resource group name to review the sentiment analysis project's resource charges. Azure doesn't automatically add a parent-resource-group tag to each resource, and resources don't inherit resource-group tags by default. If your chargeback model uses custom tags, apply them explicitly or configure an appropriate tagging policy.

:::image type="content" source="../media/azure-tags-resource-group.png" alt-text="Illustration showing cost reporting organized by resource group name.":::

Shared infrastructure can have a separate lifecycle from project resources. Your AI platform might include a common Azure Container Registry for approved model images and enterprise-wide networking components. Place shared resources in separately managed resource groups or platform subscriptions. This organizational choice supports delegated ownership and cost reporting; it isn't a special Microsoft Foundry account hierarchy.

## Organizing shared platform and workload subscriptions

A landing-zone architecture can separate shared platform services from workload-owned AI resources. For example, a connectivity subscription hosts enterprise networking while workload subscriptions host their own Foundry resources and projects. A Foundry project is a child of a Foundry resource, not a spoke subscription. Foundry doesn't create a cross-subscription governance hierarchy.

For five data science teams with separate workloads, use workload subscriptions for the resources each team owns and connect them to approved shared platform services. Assign organization-wide Azure Policy definitions or initiatives at a management group containing the relevant subscriptions. The assignments inherit through that management group's hierarchy. A policy assigned to a hub subscription doesn't inherit to separate spoke subscriptions.

When workload requirements differ, add policies at the appropriate subscription or resource-group scope while retaining the shared management-group baseline. Subscription separation can support independent ownership, budgets, and isolation, but it isn't the only way to apply different policies. Review the [Foundry landing-zone architecture](/azure/architecture/ai-ml/architecture/baseline-microsoft-foundry-landing-zone) when deciding which resources the platform and workload teams own.




## Scope selection criteria for production deployment

Consider three factors when selecting scopes: workload isolation, cost management, and compliance boundaries. Separate subscriptions are useful for independently managed environments, ownership, budgets, and isolation. Resource groups organize resources with shared ownership and lifecycle. Apply compliance policies at the management-group, subscription, resource-group, or resource scope supported by the definition and required boundary. Different residency or classification policies don't by themselves require separate subscriptions.

In practice, this means starting with environment separation through subscriptions (production, development, testing), then organizing projects within each environment using resource groups. If your organization has multiple business units with independent budgets and compliance requirements, add a management group layer at the top that separates units while maintaining enterprise-wide security policies. Avoid creating overly complex hierarchies—three to four levels (management group, subscription, resource group, resource) suffice for most organizations. The Azure Policy inheritance model works best when your hierarchy is shallow and wide rather than deep and narrow, because complex nested structures make troubleshooting difficult when policies conflict or unexpectedly apply.

Building on this foundation, implement consistent naming conventions that make your scope purpose immediately clear. Resource groups named "rg-customer-sentiment-prod" and "rg-customer-sentiment-dev" clearly indicate project and environment, enabling automation scripts to target appropriate scopes and helping your operations team understand resource ownership at a glance. When naming conflicts occur or you discover resource groups containing unrelated resources, these become signals that your scope design needs adjustment. Well-designed scope boundaries feel natural—team members intuitively understand which resource group should contain their new ML workspace, and policy violations are rare because the organization naturally aligns with compliance requirements.

:::image type="content" source="../media/governance-scope-hierarchy-environment.png" alt-text="Diagram showing how Azure governance scope hierarchy showing environment separation and resource organization for AI workloads with policy inheritance flow.":::


*Azure governance scope hierarchy showing environment separation and resource organization for AI workloads with policy inheritance flow*


## More resources

- [Organize your Azure resources effectively](/azure/cloud-adoption-framework/ready/azure-setup-guide/organize-resources) - Cloud Adoption Framework guidance on resource organization patterns and naming conventions
- [Azure subscription and resource group hierarchy](/azure/governance/management-groups/overview) - Detailed documentation on management group structure and policy inheritance

