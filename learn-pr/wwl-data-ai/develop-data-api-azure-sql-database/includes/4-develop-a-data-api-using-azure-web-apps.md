Developing a data API using Azure Web App for Containers offers a robust and scalable solution for modern applications. By using the power of containers and Azure's managed services, developers can build, deploy, and manage APIs with ease, ensuring performance and reliability. This approach not only simplifies the development process but also enhances the portability and scalability of applications, making it an ideal choice for today's modern software landscape.

## Explore the benefits of using Web App for Containers

- **Portability**: Containers encapsulate the application and its dependencies, ensuring it runs consistently across different environments. This eliminates the *"it works on my machine"* problem, making deployment to various platforms seamless.

- **Scalability**: Azure Web App for Containers allows automatic scaling based on demand. This means your data API can handle increased load without manual intervention, ensuring high availability and performance.

- **Simplified management**: Azure manages the underlying infrastructure, including OS patching, load balancing, and capacity provisioning. This allows developers to focus on writing code rather than managing servers.

## Build a data API using Azure Web App for Containers

To build a data API using Azure Web App for Containers, package the DAB configuration in a container image, deploy that image to Azure App Service, and grant the web app access to Azure SQL Database. Azure App Service and Azure Container Apps are separate hosting services; this unit uses App Service.

Before you begin, ensure you have an Azure subscription, a resource group, access to Azure Cloud Shell, and the `dab-config.json` file from the earlier unit. The configuration references the connection string through `@env('SQL_CONNECTION_STRING')` and exposes the `Address` entity with anonymous read access for this example.

### Build and deploy a container image

1. In the folder containing `dab-config.json`, create a `Dockerfile` that adds the configuration to the DAB image.

    ```dockerfile
    FROM mcr.microsoft.com/azure-databases/data-api-builder:latest
    COPY dab-config.json /App/dab-config.json
    ```

1. Create an Azure Container Registry instance with administrator credentials disabled. Replace the placeholders with your resource group, a unique registry name, and location.

    ```azurecli
    az acr create \
      --resource-group <resource-group-name> \
      --name <container-registry-name> \
      --sku Standard \
      --location <location> \
      --admin-enabled false
    ```

1. Build the image from that folder and push it to the registry.

    ```azurecli
    az acr build --registry <container-registry-name> --image dab-api:v1 .
    ```

1. Create a Linux App Service plan and a web app configured to use the custom image from your registry. Follow [Run a custom container in Azure App Service](/azure/app-service/quickstart-custom-container).
1. Enable the web app's system-assigned managed identity. Grant that identity the `AcrPull` role on the registry and configure App Service to use managed identity for image pulls. Azure role assignments don't grant access to data inside the SQL database. See [Use managed identity to pull an image from Azure Container Registry](/azure/app-service/configure-custom-container#use-managed-identity-to-pull-an-image-from-azure-container-registry).
1. Configure the container port and the database connection as App Service application settings.

    ```azurecli
    az webapp config appsettings set \
      --name <web-app-name> \
      --resource-group <resource-group-name> \
      --settings WEBSITES_PORT=5000 \
      "SQL_CONNECTION_STRING=Server=tcp:<sql-server-name>.database.windows.net,1433;Database=<database-name>;Authentication=Active Directory Managed Identity;Encrypt=True;TrustServerCertificate=False;"
    ```

### Grant database access and test the API

Connect to the target database as a Microsoft Entra administrator and create a database user for the web app's managed identity. Grant only the permissions the API needs. For the read-only example:

```sql
CREATE USER [<web-app-name>] FROM EXTERNAL PROVIDER;
ALTER ROLE db_datareader ADD MEMBER [<web-app-name>];
```

Ensure that the web app can reach the database through the configured firewall rules or private network. Restart the web app after configuration, then open its HTTPS default domain followed by `/api/Address`. A successful request returns the entity data as JSON. For nonpublic data, configure authentication and entity permissions before exposing the API to users.

> [!NOTE]
> For the container configuration pattern, see [Run Data API builder in a Docker container](/azure/data-api-builder/deployment/local-container). For a code-based App Service deployment without containers, see [Deploy Data API builder to Azure App Service](/azure/data-api-builder/deployment/azure-app-service).
