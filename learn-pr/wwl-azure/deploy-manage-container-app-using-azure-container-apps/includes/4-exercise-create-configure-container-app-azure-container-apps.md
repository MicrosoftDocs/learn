In this exercise, you deploy a container app from an image in Azure Container Registry (ACR) to the Azure Container Apps platform.

The following Azure resources must be available in your resource group named RG1:

- A container registry instance that contains one image
- A virtual network with subnets
- A Service Bus namespace
- A managed identity
- A private endpoint

You've been asked to configure a container app that meets the following requirements:

- Is deployed to VNET1/ACASubnet.
- Pulls an image from a container registry.
- Authenticates using a user-assigned managed identity (uai-az2003).
- Connects to a Service Bus namespace by using the user-assigned managed identity, with connection settings for a .NET app.
- Can run up to two replicas, which are added when there are 10,000 concurrent HTTP requests.

You complete the following tasks during this exercise:

1. Create a container app that uses an ACR image.

1. Configure the container app to authenticate using the user-assigned identity.

1. Configure a connection between the container app and Service Bus.

1. Configure HTTP scale rules.

1. Verify the configuration.

## Create a container app that uses an ACR image

Complete the following steps to create a container app that uses an ACR image.

1. Open your Azure portal.

1. On the portal menu, select **+ Create a resource**.

1. On the top search bar, in the Search text box, enter **container app**.

1. In the search results under Services, select **Container Apps**.

1. Select **Create**.

1. On the Basics tab, specify the following:

    - Subscription: Specify the Azure subscription that you're using for this guided project.
    - Resource group: **RG1**.
    - Container app name: **aca-az2003**.
    - Region: Select the region specified for VNET1 (Central US).

        The container app needs to be in the same region as the virtual network so you can choose VNET1 for the managed environment. For this guided project, keep all of your resources in the region specified for your resource group.

    - Container Apps Environment: Select **Create new**.

1. On the Create Container Apps Environment page, select the **Networking** tab, and then specify the following:

    - Use your own virtual network: Select **Yes**.
    - Virtual network: Select **VNET1**.
    - Infrastructure subnet: **ACASubnet**.

    > [!NOTE]
    > The subnet for a workload profiles environment must be `/27` or larger and delegated to **Microsoft.App/environments**. If **ACASubnet** isn't listed, open your virtual network resource, select **Subnets** under **Settings**, and then select **ACASubnet**. For **Delegate subnet to a service**, select **Microsoft.App/environments**, select **Save**, and then retry the steps to create the container app.

1. On the Create Container Apps Environment page, select **Create**.

1. On the Create Container App page, select the Container tab, and then specify the following:

    - Use quickstart image: Ensure that this setting isn't selected. If it's selected, clear it.
    - Name: Enter **aca-az2003**.
    - Image source: Ensure that **Azure Container Registry** is selected.
        - Registry: Select your container registry. For example: **acraz2003cah.azurecr.io**.
        - Image: Select **aspnetcorecontainer**.
        - Image tag: Select **latest**.

1. Select **Review + create**.

1. After verification has passed, select **Create**.

1. Wait for the deployment to complete.

    > [!NOTE]
    > This deployment normally takes 3 to 5 minutes to complete, but it might take up to 10 minutes.

## Configure the container app to authenticate using the user-assigned identity

Complete the following steps to configure the container app to authenticate using the user-assigned identity.

1. In the Azure portal, open the container app that you created.

1. Under Settings, select **Identity**.

1. Select the tab for **User assigned**.

1. Select **Add user assigned managed identity**.

1. On the Add user assigned managed identity page, select **uai-az2003**, and then select **Add**.

## Configure a connection between the container app and Service Bus

In this task, you give the **uai-az2003** managed identity access to your Service Bus namespace, and then add the connection settings to your container app. The sample app doesn't send or receive messages, so you configure the connection but don't test it.

To assign the Service Bus data roles to the managed identity, complete the following steps.

1. In the Azure portal, open your Service Bus namespace.

1. Select **Access control (IAM)**, select **Add**, and then select **Add role assignment**.

1. On the **Role** tab, select **Azure Service Bus Data Sender**, and then select **Next**.

1. On the **Members** tab, for **Assign access to**, select **Managed identity**, and then select **+ Select members**.

1. On the **Select managed identities** pane, for **Managed identity**, select **User-assigned managed identity**, select **uai-az2003**, and then select **Select**.

1. Select **Review + assign**, and then select **Review + assign** again.

1. Repeat the role assignment steps for the **Azure Service Bus Data Receiver** role.

To add the connection settings to your container app, complete the following steps.

1. Open the **uai-az2003** managed identity, and on the **Overview** page, copy the **Client ID** value.

1. Open your **aca-az2003** container app.

1. On the left-side menu under **Application**, select **Revisions and replicas**, and then select **Create new revision**.

1. On the **Create and deploy new revision** page, select the **Container** tab.

1. Under **Container image**, select **aca-az2003**, and then select **Edit**.

1. On the **Edit a container** pane, select the **Environment variables** tab.

1. For each of the following variables, select **Add**, and then for **Source**, select the manual entry option:

    - `AZURE_SERVICEBUS_FULLYQUALIFIEDNAMESPACE`: your namespace host name, such as `sb-az2003-cah.servicebus.windows.net`
    - `AZURE_SERVICEBUS_CLIENTID`: the client ID that you copied

1. Select **Save**.

1. On the **Create and deploy new revision** page, select **Create**.

1. Wait for the new revision to deploy.

## Configure HTTP scale rules

1. Ensure that your container app is open in the portal.

1. On the left-side menu under Application, select **Revisions and replicas**.

1. Notice the name assigned to your active revision.

1. On the left-side menu under Application, select **Containers**.

1. To the right of **Based on revision**, ensure that your active revision is selected.

1. At the top of the page, select **Edit and deploy**.

1. At the bottom of the page, select **Next : Scale**.

1. Configure the Min / max replicas as follows:

    - Set Min replicas to **0**.
    - Set Max replicas to **2**.

1. Under Scale rule, select **+ Add**.

1. On the Add scale rule page, specify the following:

    - Rule name: Enter **scalerule-http**.
    - Type: Select **HTTP scaling**.
    - Concurrent requests: Set the value to **10,000**.

1. On the Add scale rule page, select **Add**.

1. On the Create and deploy new revision page, select **Create**.

1. Ensure that your new scale rule is displayed.

## Check your work

In this task, you verify that your configuration meets the specified requirements.

1. In the Azure portal, ensure that your container app resource is open.

1. On the left-side menu, under Settings, select **Deployment**.

1. At the top of the page, ensure that the Continuous deployment tab is selected.

1. Verify that the expected registry settings are reported:

    - Repository source: **Azure Container Registry**
    - Registry: the name of your container registry (for example, acraz2003cah)
    - Image: **aca-az2003**

1. Close the container app page.

1. Open your Container Apps environment resource.

1. Verify that your container app uses the proper subnet as follows:

    - On the Overview page, verify that Virtual Network is set to **VNET1**.
    - On the Overview page, verify that Infrastructure subnet is set to **ACASubnet**.

1. In the Azure portal, open Cloud Shell, and then switch to PowerShell.

1. Run the following command to list the environment variables for your container:

    ```azurecli
    az containerapp show --name aca-az2003 --resource-group RG1 --query "properties.template.containers[0].env"
    ```

1. Verify that the output includes `AZURE_SERVICEBUS_FULLYQUALIFIEDNAMESPACE` with your namespace host name and `AZURE_SERVICEBUS_CLIENTID` with the client ID of **uai-az2003**.

1. Open your Service Bus namespace, select **Access control (IAM)**, and then select the **Role assignments** tab.

1. Verify that **uai-az2003** has the **Azure Service Bus Data Sender** and **Azure Service Bus Data Receiver** roles.

    These checks confirm the configuration only. They don't test message traffic, because the sample app doesn't use Service Bus.

To verify your HTTP scale rule, you would need to run testing software that can simulate 10,000 concurrent HTTP requests, and then ensure that container replicas are created.
