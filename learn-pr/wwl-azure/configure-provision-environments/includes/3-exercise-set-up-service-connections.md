This exercise demonstrates service connection configuration and implementation within Azure DevOps pipelines.

## Prerequisites

- An Azure DevOps project, such as **Parts Unlimited**, with an existing Classic release pipeline and a build artifact containing the website zip file to copy.
- An active Azure subscription, storage account, and destination Blob container.
- Permission to create service connections in the Azure DevOps project. The automatic app-registration method below also requires the Owner role on the Azure subscription and permission to create the app registration in Microsoft Entra ID. If you don't have these permissions, work with an administrator to [configure a connection for an existing identity](/azure/devops/pipelines/release/configure-workload-identity) instead.
- An available Windows pipeline agent that can access the storage account. Azure File Copy v6 runs only on Windows agents.

> [!NOTE]
> The screenshots illustrate an earlier interface. In particular, the connection dialogs show older authentication options and the task settings show Azure File Copy 2. Follow the text instructions for workload identity federation and version 6. Don't copy the legacy **Allow all pipelines to use this connection** selection.

## Steps

Service connections establish secure, authenticated communication channels between deployment pipelines and target environments through credential management and authorization frameworks.

Service connections enable secure resource access across distributed systems and external service integrations while maintaining centralized authentication management.

Azure Resource Manager service connections provide authenticated access to Azure resources, demonstrated through Azure storage integration scenarios.

1. From the main menu in the **Parts Unlimited** project, click **Project settings** at the bottom of the screen.

   :::image type="content" source="../media/06-01-open-project-settings-6be1e6db.png" alt-text="Screenshot of the open project settings.":::

2. In the Project Settings pane, from the **Pipelines** section, select **Service connections**, then **New service connection**.

   :::image type="content" source="../media/06-02-new-service-connection-969bcb85.png" alt-text="Screenshot of the new service connection.":::

   Multiple service connection types support diverse integration scenarios:

   - Apple App Store integration for mobile application deployment
   - Docker Registry authentication for container image management
   - Bitbucket source control integration for repository access
   - Azure Service Bus connectivity for messaging services

   Azure resource deployment requires Azure Resource Manager service connection configuration for authenticated resource access.

3. Select **Azure Resource Manager**, then **Next**. Select **App registration (automatic)** with the credential **Workload identity federation**. This is the recommended method for a new connection and avoids storing a client secret.

   :::image type="content" source="../media/06-03-add-azure-resource-manager-connection-2ec294f4.png" alt-text="Historical screenshot of the Azure Resource Manager connection dialog before the workload identity federation workflow.":::

4. Choose the **Subscription** scope level and select your Azure subscription. Select the resource group containing the storage account to limit the connection's target. Enter **Azure Resource Manager Service Connection** as the **Service connection name**.

   > [!NOTE]
   > You might be prompted to sign-in Azure at this point. If so, sign-in first.

   :::image type="content" source="../media/new-resource-manager-service-connection-1ccdc94a.png" alt-text="Historical screenshot of subscription and resource-group selection in the older service connection dialog.":::

   The automatic app-registration flow creates an application identity for Azure authentication. Workload identity federation can also use an existing app registration or managed identity; creating a connection doesn't always create a new service principal.

   Verify the identity's actual Azure role assignments under **Access control (IAM)** on the target resource or resource group. Connection settings don't replace Azure RBAC, and existing role assignments can grant broader access than the selected target.

   > [!IMPORTANT]
   > The documented automatic-creation overview describes assigning Contributor on the selected subscription; don't assume that every creation method grants the same role or scope. For existing identities or manual setup, have an authorized administrator assign only the required permissions at the appropriate scope. Azure File Copy v6 uses Azure RBAC for Blob data access and requires an appropriate data role, such as **Storage Blob Data Contributor**, on the destination container or storage account. Management-plane Contributor alone doesn't grant Blob data access.

5. Leave **Grant access permission to all pipelines** unselected and select **Save**. Authorize only the release pipeline that needs the connection. For current setup options, see [Connect to Azure with an Azure Resource Manager service connection](/azure/devops/pipelines/library/connect-to-azure).

   :::image type="content" source="../media/06-05-new-service-connection-added-d7276582.png" alt-text="Screenshot of the new service connection added.":::

6. Click **Pipelines,** **Releases**, and **Edit** in the main Parts Unlimited menu to see the release pipeline. Click the link to **View stage tasks**.

   :::image type="content" source="../media/06-06-stage-tasks-39ae329a.png" alt-text="Screenshot of the stage tasks from the Parts Unlimited menu.":::

   The task inventory displays current stage configuration. Empty template initialization results in no pre-configured tasks. Each stage supports multiple parallel and sequential task execution.

   Configure the **Agent job** to use an available Windows agent.

   :::image type="content" source="../media/06-07-no-tasks-yet-bdc09b80.png" alt-text="Screenshot of the message showing no tasks yet, only the agent job.":::

7. Click the **+** sign to the right of the **Agent job** to add a new task. See the available list of task types.

   :::image type="content" source="../media/06-08-available-task-types-a1c37e66.png" alt-text="Screenshot of the available task types.":::

8. In the **Search** box, enter the word **storage** and see the list of storage-related tasks. These include standard tasks and tasks available from the Marketplace.

   :::image type="content" source="../media/06-09-available-storage-tasks-d5596055.png" alt-text="Screenshot of the available storage tasks.":::

   Azure File Copy task implementation enables automated file transfer from build artifacts to Azure Storage containers.

9. Hover over the **Azure file copy** task type and click **Add** when it appears. The task will be added to the stage but requires further configuration.

   :::image type="content" source="../media/06-10-added-file-copy-d3230ff3.png" alt-text="Screenshot of the added file copy.":::

10. Select the **Azure file copy** task and choose version **6**. This version supports workload identity federation and uses Azure RBAC rather than SAS tokens to access Blob storage.

    :::image type="content" source="../media/06-11-required-settings-1f427416.png" alt-text="Historical screenshot of Azure File Copy version 2 settings; use version 6 for this exercise.":::

11. Set the **Display Name** to **Backup website zip file**. Browse **Source** to select the website zip file in your release's downloaded build artifact. The artifact name and path depend on your pipeline.

    :::image type="content" source="../media/06-12-select-file-or-folder-fcef2cbc.png" alt-text="Screenshot of the select file or folder option.":::

    Azure subscription connectivity requires authentication configuration. Service connection implementation provides secure, centralized credential management for pipeline tasks.

12. Find and select the **Azure Resource Manager Service Connection** we created from the **Azure Subscription** drop-down list.

    :::image type="content" source="../media/06-13-available-service-connections-6e3a9cc2.png" alt-text="Screenshot of the available Service Connections.":::

13. From the **Destination Type** drop-down list, select **Azure Blob**, and from the **RM Storage Account** and **Container Name**, select the storage account, enter the container's name, then click **Save** at the top of the screen, **OK**.

    :::image type="content" source="../media/06-14-blob-container-settings-6a31d280.png" alt-text="Screenshot of the blob container settings.":::

14. To test the task, click **Create release**, and in the **Create a new release** pane, click **Create**.

15. Click the new release to view the details.

    :::image type="content" source="../media/06-15-release-3-5b130d9f.png" alt-text="Screenshot of the release to all environments.":::

16. Complete the release's configured approvals if required, and authorize the service connection for this pipeline if prompted.

17. Once the **Development** stage has been completed, you should see the file in the Azure storage account.

    :::image type="content" source="../media/06-16-file-in-storage-db606dd6.png" alt-text="Screenshot of file in storage in Azure Storage.":::

    Service connections provide centralized credential management within project settings, eliminating distributed authentication configuration across individual pipeline tasks and ensuring consistent security practices.

For task requirements and troubleshooting, see [Azure File Copy v6](/azure/devops/pipelines/tasks/reference/azure-file-copy-v6).
