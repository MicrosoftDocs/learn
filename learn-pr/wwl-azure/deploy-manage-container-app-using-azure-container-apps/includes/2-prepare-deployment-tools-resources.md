In this guided project, you configure Azure resources and other tools to demonstrate the suitability of Azure Container Apps as a deployment option.

> [!IMPORTANT]
> An Azure subscription and a GitHub account are required for this guided project. For your Azure subscription, we recommend that you have the Owner role. The Contributor role doesn't provide the permissions required to complete all tasks in this guided project module.

## Project overview

You work on a DevOps team for a technology company named Fabrikam Inc. The team is looking into using Azure Container Apps to run containerized cloud-native apps. Fabrikam has been using Azure Kubernetes Service (AKS) to run containers. Although the team is obtaining the benefits of running apps as containers and of using Kubernetes as a host, it has discovered that it isn't using advanced AKS features. For example, it isn't using the custom service mesh or autoscaling features. The team believes it can both simplify its DevOps implementation and improve its efficiency by switching to Azure Container Apps. The team believes that the switch will:

- Improve its ability to publish and run containerized apps at scale.
- Reduce the complexity of its current DevOps implementation.
- Save resources by using scale-to-zero and built-in autoscaling capabilities.

You've been tasked with developing a proof-of-concept solution. The solution must demonstrate the team's ability to:

- Configure a secure connection between Azure Container Registry and Azure Container Apps.
- Create and configure a container app in Azure Container Apps.
- Configure continuous integration by using Azure Pipelines.
- Scale a deployed app in Azure Container Apps.
- Manage revisions in Azure Container Apps.

Your goal for this module is to implement a solution that demonstrates the deployment of cloud-native apps using Azure Container Apps. To achieve this goal, you complete the following activities:

1. Set up the host environment and deployment resources.
1. Configure Azure Container Registry for a secure connection with Azure Container Apps.
1. Create and configure a container app in Azure Container Apps.
1. Configure continuous integration by using an Azure pipeline.
1. Configure traffic splitting and revision management.

## Setup

To set up the host environment and deployment resources, you complete the following tasks:

1. Configure host environment tools.

    - Install Docker Desktop.
    - Install Visual Studio Code with the Docker and Azure App Service extensions.
    - Install the Azure CLI with the `containerapp` extension.
    - Install Windows PowerShell.

1. Configure Azure resources that support the container apps solution.

    - Configure a resource group.
    - Configure a virtual network and subnets.
    - Configure Service Bus.
    - Configure Azure Container Registry.

1. Configure app and deployment resources that support the container apps solution.

    - Create a web API app and publish it to a GitHub repository.
    - Create a Docker image and push it to Azure Container Registry.
    - Configure an Azure DevOps project and a starter pipeline.
    - Deploy a self-hosted Windows agent.

### Install Docker Desktop

Complete the following steps to install Docker Desktop.

1. Open a browser window, and then navigate to the Docker Desktop installation page: [https://docs.docker.com/desktop/install/windows-install/](https://docs.docker.com/desktop/install/windows-install/).

    Links to instructions for Mac and Linux installations are available on this page.

1. Ensure that you're working on a computer that meets the system requirements.

1. Follow the online instructions to install Docker Desktop.

### Install the .NET software development kit

Complete the following steps to install the .NET software development kit (SDK).

1. Open a browser window, and then navigate to the .NET download page: [https://dotnet.microsoft.com/download](https://dotnet.microsoft.com/download).

1. On the **Download .NET** page, select the latest Long Term Support (LTS) version of the .NET SDK.

1. Wait for the installer file to finish downloading, and then run the .NET SDK installer file.

    On a Windows PC, you can find your Downloads folder using File Explorer. Double-click the installation file to begin the installation process.

1. In the .NET SDK Installer window, select **Install**.

### Install Visual Studio Code with Docker and Azure App Service extensions

Complete the following steps to install Visual Studio Code with the Docker and Azure App Service extensions.

1. Open a browser window, and then navigate to [https://code.visualstudio.com](https://code.visualstudio.com).

1. In the browser window, select **Download for Windows**.

    > [!NOTE]
    > The Download page for Visual Studio Code automatically detects your operating system. It displays the version to download for your operating system, such as Linux, macOS, or Windows.
  
1. Wait for the installer file to finish downloading, and then use a file explorer application to navigate to your computer’s Downloads folder.

1. In your file explorer application, select and run the Visual Studio Code installer file.

    > [!NOTE]
    > You can install Visual Studio Code using either the User Installer or the System Installer. The User Installer installs Visual Studio Code just for the current user, while the System Installer installs Visual Studio Code for all users. The User Installer is the recommended option for most users.

1. Select **I accept the license agreement**, and then continue following the online instructions to complete the installation.

    Accept the default options during the remainder of the installation.

1. Ensure that you have Visual Studio Code open.

1. On the **Activity bar**, select **Extensions**.

1. In the **Search Extensions in Marketplace** text box, enter **C#**.

    Entering "C#" filters the list of extensions to show only the extensions that have something to do with C# coding.

1. In the filtered list of available extensions, select the extension labeled "**C# Dev Kit** - Official C# extension from Microsoft" that's published by Microsoft.

1. To install the extension, select **Install**.

1. Wait for the installation to complete.

1. In the **EXTENSIONS** view, replace **C#** with **docker**.

1. In the filtered list of available extensions, select the extension labeled **Docker** that's published by Microsoft.

1. To install the extension, select **Install**.

1. Wait for the installation to complete.

1. In the **EXTENSIONS** view, replace **docker** with **azure app service**.

1. In the filtered list of available extensions, select the extension labeled **Azure App Service** that's published by Microsoft.

1. To install the extension, select **Install**.

1. Wait for the installation to complete.

1. Close Visual Studio Code.

### Install the Azure CLI and the `containerapp` extension

Complete the following steps to install the Azure CLI and the `containerapp` extension.

1. Open a browser window, and then navigate to the [Azure CLI installation instructions](/cli/azure/install-azure-cli).

    You can use any browser, such as Microsoft Edge or Chrome.

1. In the browser window, follow the instructions for installing or updating the Azure CLI for your computer's operating system.

    For information about the latest release, see the [Azure CLI release notes](/cli/azure/release-notes-azure-cli). To find your installed version and see if you need to update, run `az version`. You can run `az upgrade` to install the latest version.

1. Open a command-line or terminal application, such as Windows Command Prompt.

1. Sign in to Azure using the `az login` command.

1. Follow the prompts to complete the authentication process.

1. Install the Azure Container Apps extension using the `az extension add --name containerapp --upgrade` command.

### Install Microsoft PowerShell

Complete the following steps to install Microsoft PowerShell.

1. Open a browser window, and then navigate to the [PowerShell installation instructions](/powershell/scripting/install/installing-powershell).

1. In the browser window, follow the instructions for installing or updating PowerShell for your computer's operating system.

### Configure a resource group for your Azure resources

Complete the following steps to configure a resource group for your Azure resources.

1. Open a browser window, and then navigate to the Azure portal: [https://portal.azure.com/](https://portal.azure.com/).

1. Ensure that your Azure account has permission to create resources and assign RBAC permissions. Check the RBAC roles assigned to your account before you continue.

    The Contributor role isn't able to assign Azure RBAC permissions. We recommend using an account that has been assigned the Owner role for your Azure subscription. Other role combinations could provide sufficient access to complete this guided project module but haven't been tested.

1. On the top search bar of the Azure portal, in the Search text box, enter **resource group**.

1. In the search results, select **Resource groups**, and then select **+ Create**.

1. On the Basics tab, configure the resource group as follows:

    - Subscription: Specify the Azure subscription that you're using to complete the guided project.

    - Resource group: Enter **RG1**.

    - Region: Select **Central US**.

1. Select **Review + create**.

1. After validation has passed, select **Create**.

### Configure a virtual network and subnets

Complete the following steps to configure a virtual network and subnets.

1. Ensure that you have your Azure portal open in a browser window.

1. On the top search bar of the Azure portal, in the Search text box, enter **virtual network**.

1. In the search results, select **Virtual networks**.

1. Select **Create virtual network**.

1. On the Basics tab, configure your virtual network as follows:

    - Subscription: Ensure that the Azure subscription that you're using for this guided project is selected.
    - Resource group name: Select **RG1**.
    - Virtual network name: Enter **VNET1**.
    - Region: Ensure that **Central US** is selected.

1. Select the **IP addresses** tab.

1. On the IP addresses tab, under **Subnets**, select **default**.

1. On the Edit subnet page, configure the subnet as follows:

    - Name: Enter **`PESubnet`**.
    - Starting address: Ensure that **10.0.0.0** is specified.
    - Subnet size: Ensure that **/24 (256 addresses)** is specified.

1. Select **Save**.

1. On the IP addresses tab, select **+ Add a subnet**.

1. On the Add a subnet page, configure the subnet as follows:

    - Name: Enter **`ACASubnet`**.
    - Starting address: Ensure that **10.0.4.0** is specified.
    - Subnet size: Ensure that **/23 (512 addresses)** is specified.

1. Select **Add**.

1. Select **Review + create**.

1. After validation has passed, select **Create**.

1. Wait for the deployment to complete.

### Configure Service Bus

Complete the following steps to configure a Service Bus instance.

1. Ensure that you have your Azure portal open in a browser window.

1. On the top search bar of the Azure portal, in the Search text box, enter **service bus**.

1. In the search results, select **Service Bus**.

1. Select **Create service bus namespace**.

1. On the Basics tab, configure your Service Bus namespace as follows:

    - Subscription: Ensure that the Azure subscription that you're using for this guided project is selected.
    - Resource group name: Select **RG1**.
    - Namespace name: Enter **sb-az2003-** followed by your name or initials. For example: **sb-az2003-cah**.
    - Location: Ensure that **Central US** is selected.
    - Pricing tier: Select **Basic**.

1. Select **Review + create**.

1. After the Validation succeeded message appears, select **Create**.

1. Wait for the deployment to complete.

### Configure Azure Container Registry

Complete the following steps to configure a container registry instance.

1. Ensure that you have your Azure portal open in a browser window.

1. On the top search bar of the Azure portal, in the Search text box, enter **container registry**.

1. In the search results, select **Container registries**.

1. On the Container registries page, select **Create container registry** or **+ Create**.

1. On the Basics tab of the Create container registry page, specify the following information:

    > [!NOTE]
    > The name of your registry must be unique. Also, the Premium tier is required for private link with private endpoints.

    - Subscription: Ensure that the Azure subscription that you're using for this guided project is selected.
    - Resource group: Select **RG1**.
    - Registry name: Enter **acraz2003** followed by your initials and date. For example: **acraz2003cah25oct**.
    - Location: Ensure that **Central US** is selected.
    - SKU: Select **Premium**.

    > [!IMPORTANT]
    > There's a daily fee associated with the Premium tier. You're responsible for the cost of the Azure resources that you use during this guided project. For more information, see [Azure Container Registry pricing](https://azure.microsoft.com/pricing/details/container-registry/).

1. Select **Review + create**.

1. Select **Create**.

1. After the deployment has completed, open the deployed resource.

1. On the left-side menu, under Settings, select **Networking**.

1. On the Networking page, on the Public access tab, ensure that **All networks** is selected.

1. On the left-side menu, under Settings, select **Properties**.

1. On the Properties page, select **Admin user**, and then select **Save**.

### Create a web API app and publish it to a GitHub repository

Complete the following steps to create a web API app and publish it to a GitHub repository.

1. Open Visual Studio Code.

1. On the File menu, select **Open Folder**.

1. Create a new folder named **AZ2003** in a location that's easy to find.

    For example, create a folder named **AZ2003** on the Windows desktop.

1. On the Terminal menu, select **New Terminal**.

1. At the terminal command prompt, to create a new ASP.NET Web API project, enter the following command:

    ```dotnetcli
    dotnet new webapi --no-https
    ```

1. At the terminal command prompt, run the following .NET CLI command:

    ```dotnetcli
    dotnet build
    ```

1. On the View menu, select **Command Palette**, and then run the following command: **.NET: Generate Assets for Build and Debug**.

    If the command generates an error message, select **OK**, and then run the command again.

1. In the root project folder, create a `.gitignore` file that contains the following information:

    ```gitignore
    [Bb]in/
    [Oo]bj/
    ```

1. On the File menu, select **Save All**.

1. Open the Source Control view.

1. Select **Publish to GitHub**.

1. If prompted, to enable the GitHub extension to sign in using GitHub, select **Allow**, and then provide authorization in GitHub.

1. In Visual Studio Code, select **Publish to GitHub public repository**.

1. Ensure that the **bin** and **obj** folders aren't included in the repository.

### Create a Docker image and push it to Azure Container Registry

Complete the following steps to create a Docker image and push the image to your Azure Container Registry.

1. Ensure that you have your AZ2003 code project open in Visual Studio Code.

1. To create a Dockerfile, run the following command in the Command Palette: **Docker: Add Docker Files to Workspace**.

1. When prompted, specify the following information:

    1. Application Platform: **.NET ASP.NET Core**.
    1. Operating System: **Linux**.
    1. Ports: **5000**.
    1. Docker Compose files: **No**.

1. At a terminal command prompt, run the following Docker CLI command:

    ```azurecli
    docker build --tag aspnetcorecontainer:latest .
    ```

    The syntax for the build command is: `docker build --tag <image name>:<image tag> .`

    This command builds a container image that is hosted by Docker and accessible using the Docker extension for Visual Studio Code.

1. Wait for the Docker build command to complete.

1. Open the Visual Studio Code Command Palette, and then run the following command: **Docker Images: Push**.

1. When the command runs, enter the following information:

    1. Select the Docker image name that you created: `aspnetcorecontainer`.

    1. Select the image tag that you created: `latest`.

1. If you see a message stating that no registry is connected, select **Connect Registry**, and then enter the following information:

    1. Registry provider: Select **Azure**. Follow the online instructions to verify your Azure account if needed.

    1. Azure subscription: Select the Azure subscription that you're using for this guided project.

    1. Select your Azure Container Registry resource. For example: **acraz2003cah25oct**.

       An image tag is generated. For example: `acraz2003cah12oct.azurecr.io/aspnetcorecontainer:latest`.

    1. To push the image to your container registry, press Enter.

    The following Docker command is executed:

    ```azurecli
    docker image push acraz2003cah12oct.azurecr.io/aspnetcorecontainer:latest
    ```

1. Wait for the image to be pushed to your Azure Container Registry.

1. Open the Source Control view, and then **Commit** and **Sync** your file updates.

### Configure Azure DevOps and a starter pipeline

Complete the following steps to configure Azure DevOps and a starter pipeline:

1. Open the Azure portal.

1. On the top search bar, in the Search text box, enter **devops**.

1. In the search results, select **Azure DevOps organizations**.

1. Select **My Azure DevOps Organizations**.

1. If you haven’t created an organization, select **Free** or **Create new organization**.

1. To create a new project, on the home page of your organization, select **New project**.

    If you created a new organization, you might see the **Create a project to get started** page.

1. On the Create new project page, specify the following information:

    - Project name: **Project1**
    - Description: **AZ-2003 project**

1. On the Create new project page, select **Create project**.

1. On the left-side menu, select **Repos**.

1. Under Import a repository, select **Import**.

1. On the Import a Git repository page, enter the URL for the GitHub repository you created for your code project, and then select **Import**.

    Your repository URL should be similar to the following example:

    `https://github.com/<your account>/AZ2003`

1. On the left-side menu, select **Pipelines**.

1. Select **Create Pipeline**.

1. Select **Azure Repos Git**.

1. On the Select a repository page, select **Project1**.

1. Select **Starter pipeline**.

1. Under Save and Run, select **Save**, and then select **Save** again.

1. To rename the pipeline to `Pipeline1`, complete the following steps:

    1. On the left-side menu, select **Pipelines**.

    1. To the right of the Project1 pipeline, select **More options**, and then select **Rename/move**.

    1. In the Rename/move pipeline dialog, under Name, enter **Pipeline1**, and then select **Save**.

> [!NOTE]
> Don't run the pipeline now. You configure this pipeline during the project exercises.

### Deploy a self-hosted Windows agent

For an Azure pipeline to build and deploy Windows, Azure, and other Visual Studio solutions, you need at least one Windows agent in the host environment.

Complete the following steps to deploy a self-hosted Windows agent:

1. Ensure that you're signed in to Azure DevOps with the user account you're using for your Azure DevOps organization.

    For example: `https://dev.azure.com/{your organization}`.

1. From the home page of your organization, open your user settings, and then select **Personal access tokens**.

    ![Screenshot showing where to access the Azure DevOps personal access token.](../media/create-personal-access-token.png)

1. To create a personal access token, select **+ New Token**.

1. Under Name, enter **AZ2003**.

1. At the bottom of the Create a new personal access token window, to see the complete list of scopes, select **Show all scopes**.

1. In the list of scopes, select **Agent Pools (Read & manage)**.

    Ensure that all the other boxes are cleared.

1. Select **Create**.

1. On the Success page, to copy the token, select **Copy to clipboard**.

    You use this token when you configure the agent.

1. Ensure that you're signed in to Azure DevOps as the Azure DevOps organization owner.

1. Select your DevOps organization, and then select **Organization settings**.

    ![Screenshot showing the Organization settings button on the organization home page.](../media/azure-devops-organization-settings-1.png)

1. On the left-side menu under Pipelines, select **Agent pools**.

1. If the **Get the agent** dialog box opens, skip to the next step.

    If a list of agent pools is displayed, complete the following steps:

    1. Select the **Default** pool.

        If the **Default** pool doesn't exist, select **Add pool**, and then enter the following information:

        1. Under Pool type, select **Self-hosted**.

        1. Under Name, enter **default**.

        1. Select **Create**.

        1. To open the pool that you just created, select **default**.

    1. Select **Agents**, and then select **New agent**.

1. In the **Get the agent** dialog box, complete the following steps:

    1. Select the **Windows** tab.

    1. In the left pane, select the processor architecture of the Windows OS version installed on your machine.

        The x64 agent version is intended for 64-bit Windows, whereas the x86 version is intended for 32-bit Windows.

    1. In the right pane, select **Download**.

    1. Follow the instructions to download the agent.

1. Use File Explorer to create the following folder for the agent:

    ```dos
    C:\agents
    ```

1. Unpack the agent .zip file into the folder you created.

1. Open PowerShell as an administrator.

1. Navigate to the `C:\agents` directory, and then enter the following PowerShell command:

    `.\config`

1. Respond to the configuration prompts as follows:

    1. Enter server URL >: enter the URL for your DevOps organization. For example: `https://dev.azure.com/<your organization>`.
    1. Enter authentication type (press enter for PAT) >: press Enter.
    1. Enter personal access token >: paste in the personal access token that you copied to the clipboard earlier.
    1. Enter agent pool (press enter for default) >: press Enter.
    1. Enter agent name (press enter for YOUR-PC-NAME) >: enter **az2003-agent**.
    1. Enter work folder (press enter for _work) >: press Enter.
    1. Enter run agent as service? (Y/N) (press enter for N) >: enter **Y**.
    1. Enter enable SERVICE_SID_TYPE_UNRESTRICTED for agent service (Y/N) (press enter for N) >: enter **Y**.
    1. Enter User account to use for the service (press enter for NT AUTHORITY\NETWORK SERVICE) >: press Enter.
    1. Enter whether to prevent service starting immediately after configuration is finished? (Y/N) (press enter for N) >: press Enter.

    A message informing you that the agent started successfully is displayed.

    For extra help, see [Self-hosted Windows agents](/azure/devops/pipelines/agents/windows-agent).

You're now ready to begin the guided project exercises. Good luck!
