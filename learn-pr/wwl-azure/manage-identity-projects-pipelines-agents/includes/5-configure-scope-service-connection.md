In this unit, explore how to configure the scope of a service connection in Azure DevOps, focusing on security and best practices. Service connections enable your agents to interact with external services, such as source control repositories, cloud services, or package registries.

## Understanding service connection scope

The scope of a service connection determines the level of access and permissions the connection has within the external service. By properly configuring the scope, you can ensure that your pipelines have the necessary access to complete their tasks, while minimizing the risk of unauthorized access and potential security breaches.

## Best practices for configuring service connection scope

Follow these best practices when configuring the scope of a service connection:

- **Least privilege:** Grant the minimum set of permissions required for the specific tasks the service connection will be used for. Avoid giving broader access than necessary.
- **Limit the number of service connections:** Reduce the number of service connections to minimize the potential attack surface. Reuse service connections when appropriate, but ensure that the access levels are suitable for all the pipelines using the connection.
- **Regularly review and update permissions:** Periodically review and update the permissions and scope of your service connections to ensure they remain appropriate and secure.
- **Monitor usage:** Keep track of service connection usage across your pipelines to identify any unusual activity or unauthorized access.
- **Use managed identities when possible:** Managed identities provide a secure way to authenticate with Azure services without having to store credentials in your pipeline. Use managed identities for Azure resources whenever possible.

## Configure the scope of a service connection

1. Sign in to your Azure DevOps portal, navigate to your project, and then go to **Project settings** and **Service connections**.
2. Click on **New service connection** and choose the type of connection you want to create, for example, **Azure Resource Manager**.
3. Select **App registration (automatic)** with the credential **Workload identity federation**. This option automatically creates an app registration in your Microsoft Entra tenant that the service connection uses for authentication without a stored secret.
4. Select a **Scope level** and configure the scope of the service connection. The scope determines which Azure resources the service connection can access. Limit the scope as much as possible to reduce potential security risks.
   - **Subscription**: Grants access to the resources in the selected Azure subscription. Optionally, select a **Resource group** to limit access to that resource group.
   - **Management Group**: Grants access across the subscriptions in the selected Azure management group.
   - **Machine Learning Workspace**: Grants access to the selected Azure Machine Learning workspace.

   To limit access to an individual resource, such as a storage account or a web app, assign the service connection's identity a role at the scope of that resource in Azure role-based access control (RBAC). For more information, see [Understand scope for Azure RBAC](/azure/role-based-access-control/scope-overview).
5. Provide a name and description for the service connection, and then click **Save**.
6. After the service connection is created, open it, select **More actions**, and then select **Security**.

   Review the **User permissions** to ensure that only the necessary users and groups can use or manage the service connection. Review the **Pipeline permissions** to restrict the service connection to specific pipelines instead of open access, and review the **Project permissions** to check which projects share it. Select **Save** if you change any permissions.
7. In the Azure portal, open the subscription, resource group, or resource that the service connection accesses, select **Access control (IAM)**, and review the role assignments for the identity that the service connection uses. Replace roles that are broader than necessary with the least privileged role that your pipelines need.

## Challenge yourself

To practice configuring the scope of a service connection, create a pipeline that uses a service connection with a limited scope to deploy an Azure resource, such as a web app or a storage account. Run the pipeline and verify that it runs successfully, deploying the resource with the appropriate level of access.

Then, review the service connection and ensure that its scope is limited to the resource group that contains the resource.

Finally, in the Azure portal, review the role assignments for the identity that the service connection uses and ensure that it has the least privilege necessary for its purpose.

For more information about service connections, see:

- [Manage service connections.](/azure/devops/pipelines/library/service-endpoints)
- [Use Microsoft Entra service principals & managed identities](/azure/devops/integrate/get-started/authentication/service-principal-managed-identity)
