
Static web apps are a concept in web site design that has become popular. They consist of content sent directly to a user's browser that doesn't require any code to be executed on the server. Static web apps consist of HTML and CSS. They also often include JavaScript code, which executes on the client-side, not the server. Web developers often find that static web apps:

- Can be developed quickly with frameworks like Bootstrap, Jekyll, and AngularJS.
- Are simple to scale because no state changes on the server.
- Encourage separation between user interface code and back-end functionality.

Azure Static Web Apps is a service in Azure designed to make it simpler to code and deploy static web apps to Azure for production. Azure Static Web Apps supports continuous deployment by monitoring a code repository in GitHub or Azure DevOps. When you make a change to the web site code, and push your change to the repository, Azure Static Web Apps spots the change and automatically builds and deploys the new site to Azure. Immediately, your change becomes available to users.

:::image type="content" source="../media/3-azure-static-web-apps-overview.png" alt-text="Diagram showing how Azure Static Web Apps eases the deployment of static web apps from repositories." lightbox="../media/3-azure-static-web-apps-overview.png":::

> [!NOTE]
> Host Data API builder (DAB) as a standalone service in Azure Container Apps or Azure App Service, and have your Static Web App front end call its HTTPS endpoint. See [Deploy Data API builder to Azure Container Apps](/azure/data-api-builder/deployment/azure-container-apps), or follow the App Service container deployment in the next unit.

## Create a static web app

Start by navigating to the [Azure portal](https://portal.azure.com?azure-portal=true) and selecting **Create a resource**. In the search bar, enter **Static Web App**. When the **Static Web App** card appears, select it and then select **Create**.

Next, choose your **Subscription** and either select an existing **Resource Group** or create a new one. In the **Name** textbox, enter a descriptive name for your app. You need to select the **Plan type**. For personal projects, you can use the **Free** plan, while for production apps, the **Standard** plan is recommended.

:::image type="content" source="../media/3-create-azure-static-web-app.png" alt-text="Screenshot showing how to complete the wizard to create a static web app in the Azure portal." lightbox="../media/3-create-azure-static-web-app.png":::

Under **Deployment details**, specify the type of repository that contains your app. You need to sign into GitHub or select the repository and branch in Azure DevOps. Finally, review your settings by selecting **Review + create**, and then select **Create** to complete the process.

## Deploy the data API separately

Deploy DAB as its own service, separate from the Static Web App front end. Two supported hosting options are:

- **Azure Container Apps** — recommended for most workloads. Uses the official `mcr.microsoft.com/azure-databases/data-api-builder` container image and integrates with managed identity, Key Vault, and revisions.
- **Azure App Service** — useful if you already run other web workloads on App Service and want to standardize on it.

The next unit describes deployment to Azure App Service. When the deployment finishes, note the default domain of your DAB web app from its **Overview** page. You reference this HTTPS URL from the Static Web App. For the Container Apps alternative, see [Deploy Data API builder to Azure Container Apps](/azure/data-api-builder/deployment/azure-container-apps).

## Configure the front end to call the DAB endpoint

Once your DAB service is deployed, you can call its REST or GraphQL endpoints from JavaScript running in the Static Web App.

1. **Enable CORS on DAB.** In the DAB configuration file, add the Static Web App origin to `runtime.host.cors.origins` so the browser allows the front end to call the API.

    ```json
    "runtime": {
      "host": {
        "cors": {
          "origins": [ "https://<your-static-web-app>.azurestaticapps.net" ],
          "allow-credentials": false
        }
      }
    }
    ```

1. **Reference the DAB endpoint from your front-end code.** Store the base URL in a config file or build-time variable, then call the REST or GraphQL endpoint with `fetch`. For example, to read the `Address` entity:

    ```javascript
    const DAB_ENDPOINT = "https://<your-dab-app-default-domain>";
    const response = await fetch(`${DAB_ENDPOINT}/api/Address`);
    const data = await response.json();
    ```

> [!NOTE]
> These requests originate in each user's browser, not from a Static Web Apps outbound IP address. For nonpublic data, protect the endpoint with [Microsoft Entra ID authentication](/azure/data-api-builder/concept/security/authenticate-entra), send the user's access token with API requests, and configure DAB entity permissions for authenticated callers. CORS isn't an authentication mechanism.

## Validate access to the API

To validate that the two services work together, browse the Static Web App URL from the [Azure portal](https://portal.azure.com?azure-portal=true) **Essentials** section. Confirm that the page loads and that the browser network log shows successful requests to the DAB endpoint (HTTP 200 responses containing your entity JSON).

With the anonymous read permissions used in this example, you can also test the DAB endpoint directly by opening `https://<your-dab-app-default-domain>/api/Address` in a browser or with `curl`. You should receive a JSON response listing rows from the `Address` table.
