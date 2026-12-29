To start using **Azure Automation**, you need an **Automation account**. You can create one in the **Azure portal** or by using other methods, such as Terraform. For portal steps, see [Create an Azure Automation account](/azure/automation/quickstarts/create-azure-automation-account-portal).

**Automation accounts** are similar to **Azure Storage accounts**, serving as a container to store automation artifacts. These artifacts include all your **runbooks**, runbook executions (**jobs**), and the assets on which your runbooks depend.

An **Automation account** can run automation that manages **Azure resources**.

## Permissions and requirements

To create an Automation account, you need a role with permissions equivalent to the Owner role for `Microsoft.Automation` resources. For details, see [Create a standalone Azure Automation account](/azure/automation/automation-create-standalone-account#permissions-required-to-create-an-automation-account).

A system-assigned managed identity is enabled by default when you create an account. You can disable it or configure an identity later. To access target resources, assign the identity the appropriate permissions. For more information, see [Migrate from an existing Run As account to managed identities](/azure/automation/migrate-run-as-accounts-managed-identity).

## Best practices for Automation accounts

You'll need at least one **Azure Automation account** to use **Azure Automation**. However, as a best practice, you should create multiple automation accounts to segregate and limit the scope of access and minimize any risk to your organization.

**Example account structure:**

- **Development account:** Used for testing and developing automation scripts.
- **Production account:** Used for running production workloads.
- **On-premises account:** Used for managing on-premises resources through **Hybrid Runbook Workers**.

The number of active Automation accounts you can create depends on your subscription type and region. See [Azure Automation limits and quotas](/azure/automation/automation-subscription-limits-faq) for current limits and quota guidance.
