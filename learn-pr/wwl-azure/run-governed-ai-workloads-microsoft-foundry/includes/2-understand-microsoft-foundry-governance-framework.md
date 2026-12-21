When your data science team requests an Azure OpenAI deployment, your organization can combine standardized provisioning, policy evaluation, approval processes, and compliance monitoring. This governance design combines Azure controls with templates and workflows that your organization configures; it isn't a set of four built-in Microsoft Foundry components.

## Organization-managed catalog: Approved infrastructure templates

Your platform team can maintain a catalog or repository of approved Bicep or Terraform templates for AI infrastructure. Developers use these templates instead of configuring each resource from scratch. The templates must explicitly configure supported security controls, such as managed identities, diagnostic settings, and private networking. Selecting a template doesn't guarantee these controls are enabled; your team reviews and tests the template for the resource types it deploys.

This organization-managed catalog is distinct from [Microsoft Foundry AI solution templates](/azure/foundry/how-to/develop/ai-template-get-started), which provide sample applications and deployment guidance. Assign applicable Azure Policy definitions at the deployment scope to enforce supported configuration requirements. For example, [custom Azure policies for Foundry](/azure/foundry/how-to/custom-policy-definition) can restrict which connection categories developers create.

Building on this foundation, policy evaluation checks deployment requests against the applicable governance rules.

## Azure Policy: Deployment guardrails

Azure Policy evaluates resources against the built-in and custom policy definitions assigned at the applicable scope. For supported resource types and properties, policies with the Deny effect can block deployment requests that don't meet your requirements. For example, [Foundry model deployment policies](/azure/foundry/how-to/model-deployment-policy) can restrict deployments to approved models or publishers. Applicable location policies can restrict where Azure resources are deployed, but don't by themselves guarantee all data processing and storage meet your data residency requirements.

Custom Azure Policy definitions can add controls for supported Foundry resource properties, such as allowed connection categories. These definitions use Azure Policy rather than a separate Foundry policy engine. Assign and test the policies before relying on them to enforce your deployment requirements.

Manage spending separately with [Cost Management budgets and alerts](/azure/cost-management-billing/costs/tutorial-acm-create-budgets). Budget alerts notify you when actual or forecasted costs exceed configured thresholds. Budgets don't automatically block deployments or stop consumption. Any approval or resource-management action triggered by an alert requires separately configured automation.

This becomes especially important when requests exceed standard approval thresholds and require stakeholder review.

## Organization-configured approval processes

Your organization can configure an approval process in its deployment pipeline or workflow system before provisioning AI infrastructure. For example, a hypothetical organizational rule might allow a development deployment with an estimated monthly cost below $1,000 to proceed without manual approval, while a production deployment requires review by the security team and budget owner. These are organizational rules, not built-in Foundry approval thresholds.

Configure approver selection, approval records, timeouts, and escalation explicitly in the system that implements the process. If that system uses Microsoft Entra ID for authentication, it can identify reviewers through your organization's identities; authentication alone doesn't implement approval routing. Ensure the deployment process waits for the required approval before submitting resource changes. [Foundry workflows](/azure/foundry/agents/concepts/workflow) support agent and business-process orchestration, including human-in-the-loop steps, but don't establish this infrastructure approval process automatically.
:::image type="content" source="../media/approval-workflows-integrate-compliant-lifecycle.png" alt-text="Diagram that illustrates continuous monitoring for approved resources are compliant throughout their lifecycle.":::
After deployment, compliance monitoring helps you identify resources that no longer meet evaluated requirements.

## Compliance monitoring: Review policy and security findings

Use [Compliance in Microsoft Foundry](/azure/foundry/control-plane/how-to-manage-compliance-security) to review applicable policy results and Microsoft Defender for Cloud security recommendations. This view brings together information from underlying services; it isn't a separate Foundry compliance scanner. Available information depends on the selected scope, your permissions, and configured integrations. Check reported evaluation timestamps rather than assuming that results reflect resource changes immediately.

For example, if diagnostic logging is disabled on a resource, an applicable Azure Policy assignment can identify the configuration as noncompliant when it evaluates that resource. Investigate the finding and restore the required settings through the service responsible for the control. Incident-ticket creation and automated remediation require separately configured integrations or supported remediation mechanisms. The Compliance view doesn't create tickets or restore logging automatically.

Policy results and security recommendations support governance reviews, but a compliant result covers only the evaluated requirements. It doesn't establish that every requirement of SOC 2, ISO 27001, or another regulatory framework is satisfied.

Now that you understand how these components work together, let's examine the specific integration points that connect Foundry to your existing Azure environment. The following diagram shows how a resource request flows through each governance component:

## Integration architecture

Microsoft Foundry doesn't operate in isolation—it uses your existing Azure governance tools. Azure Policy evaluates applicable built-in and custom definitions assigned to Foundry resources and deployments. Microsoft Entra ID provides identity and access control for Foundry resources. Your organization separately configures any approval process and its integration with your identity provider. Use Azure Monitor for resource telemetry and the Foundry Compliance view for available policy results and security recommendations. Continue investigation and remediation in the service responsible for each control rather than assuming that these views form an automatically correlated incident or remediation workflow.

With this architectural understanding in place, you can now compare how each component contributes to different governance scenarios. The following table maps governance requirements to the Foundry components that address them:

:::image type="content" source="../media/microsoft-foundry-governance-architecture.png" alt-text="Diagram showing an AI developer requesting resources through a catalog.":::

*Microsoft Foundry governance architecture showing request flow from developer to provisioned resources with policy checkpoints*


