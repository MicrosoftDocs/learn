Learners can find the full list of labs and launch each exercise directly by visiting the [Secure AI-Ready Infrastructure](https://go.microsoft.com/fwlink/?linkid=2349700) GitHub repository, which serves as the single entry point for the course’s hands‑on activities.

## Exercise 1: Configure authorization for Microsoft Foundry project

Access management for cloud resources is a critical function for any organization that's using the cloud. Azure role-based access control (Azure RBAC) helps manage who has access to Azure resources, what they can do with those resources, and what areas they have access to. Azure RBAC is an authorization system built on Azure Resource Manager that provides fine-grained access management to Azure resources.

The way access is controlled is through role assignments, which define how permissions are enforced. A role assignment consists of three elements: security principal, role definition, and scope.
- Security principal: An object that represents a user, group, service principal, or managed identity requesting access to Azure resources. 
- Role definition: A collection of permissions (or "role") that defines which actions can be performed, such as read, write, or delete. Azure includes many built-in roles. You can also create custom roles tailored to your specific needs.
- Scope: The set of resources that the access applies to. Roles can be assigned at the management group, subscription, resource group, or resource level. Scopes from a hierarchy, and permissions assigned at a higher scope automatically apply to all lower scopes.


### Scenario
Your company is a global financial analytics firm that develops AI-driven models to assess credit risk, detect fraud, and provide personalized financial insights for its clients. To support these workloads, the company builds a centralized AI development platform using Microsoft Foundry, enabling multiple teams to collaborate securely while maintaining strict access boundaries between projects.

To manage who can view, build, or manage AI assets, the company uses built-in roles such as **Foundry Account Owner**, **Foundry Project Manager**, and **Foundry User**. These roles were previously named Azure AI Account Owner, Azure AI Project Manager, and Azure AI User. Role assignments are additive and inherited: applicable permissions assigned at the Foundry resource scope also apply to its projects. A narrower project assignment doesn't remove permissions inherited from the parent resource.

:::image type="content" source="../media/company-implements-azure-role-based.png" alt-text="Diagram showing how a company implements Azure role-based access control (RBAC) to manage who can view files.":::

Within this model, one team member holds **Foundry Project Manager** on the default project. The role supports building and developing in that project and conditionally assigning **Foundry User** to other users; it doesn't grant unrestricted resource or model management. The same individual holds **Foundry User** on other projects. That role includes project data actions for building and testing AI applications, not just read-only visibility. If a user needs only control-plane visibility, evaluate the **Reader** role instead and verify that no broader inherited assignment adds write or data permissions.

[:::image type="content" source="../media/launch-exercise-button.png" alt-text="Button to launch exercise.":::](https://go.microsoft.com/fwlink/?linkid=2349803)

### Estimated duration
10 minutes

## Exercise 2: Enhance security of Foundry (classic) compute resources by using Azure Policy

Azure Policy is a governance tool that allows organizations to enforce standards and ensure that Azure resources remain compliant with defined policies. It provides a framework to define rules and effects that can be applied at the subscription, resource group, or individual resource level. Policies are automatically enforced across all resources within their scope, helping maintain consistent security, operational, and compliance standards.

This exercise uses the hub-based **Foundry (classic)** architecture and Azure Machine Learning resource types. Its hub and compute policies don't automatically apply to the different resource types used by current Foundry projects. Assign policies at the appropriate Azure scope, then check each definition's resource-type conditions, parameters, and effect. A subscription assignment evaluates matching resources in that subscription; it doesn't make every policy applicable to every AI resource.


### Scenario
Your healthcare analytics company uses Foundry hubs, hub-based projects, and Azure Machine Learning to develop models for patient risk prediction and treatment optimization. It assigns policies to assess compute-instance updates, virtual-network configuration, and local authentication. Each policy's available effects determine whether it audits a condition or prevents a noncompliant deployment. An audit finding about outdated compute doesn't itself install operating-system updates.

The company groups relevant policies into an initiative for consistent assignment across teams. The initiative simplifies management while each member policy retains its own applicability and effect. Review compliance results and perform the required remediation rather than assuming an initiative automatically fixes every resource.

:::image type="content" source="../media/company-allows-grouping-individual-policies.png" alt-text="Diagram showing how a company allows the grouping of individual policies covering compute updates.":::

[:::image type="content" source="../media/launch-exercise-button.png" alt-text="Button to launch exercise.":::](https://go.microsoft.com/fwlink/?linkid=2349804)

## Estimated duration
15 minutes