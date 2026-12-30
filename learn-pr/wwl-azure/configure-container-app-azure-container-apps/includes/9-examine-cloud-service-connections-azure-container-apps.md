Azure Container Apps can connect to cloud services, such as databases, storage accounts, and key stores. You configure these connections with managed identities, secrets, and environment variables.

> [!IMPORTANT]
> Service Connector (preview) for Azure Container Apps was retired on March 30, 2026. You can't create new Service Connector connections for a container app.

## Connect to a cloud service from Azure Container Apps

To connect to a service that supports Microsoft Entra authentication:

1. Enable a system-assigned managed identity, or add a user-assigned identity, on your container app.
1. Grant the identity access to the target service, for example, by assigning a role.
1. Add connection settings, such as the service endpoint, as environment variables for your container.
1. In your application code, use the managed identity to authenticate to the service.

If a service requires a connection string or key, store the value as a secret and reference the secret from an environment variable. A secret can also reference a value in Azure Key Vault, which requires a managed identity with access to that value.

## Connect other Azure compute services

Service Connector is an Azure extension resource provider that creates and manages connections between Azure services. It configures network settings, authentication, and connection information, and validates connections. You can use it with compute services such as Azure App Service, Azure Functions, and Azure Kubernetes Service (AKS), but not for new connections from Azure Container Apps.
