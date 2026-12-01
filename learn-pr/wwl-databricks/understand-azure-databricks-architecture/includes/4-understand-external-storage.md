::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=75b54d1f-f50b-46c0-af86-d1f541cd8019]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

For the sales-data scenario, the existing lake files must remain available to another system and under the source team's control. **External locations** connect Unity Catalog to that cloud storage so you can govern access from Azure Databricks.

## What are external locations?

**External locations** are Unity Catalog objects that define secure connections to cloud storage. Each external location combines two components: a cloud storage path and a storage credential that authorizes access to that path.

A **storage credential** represents an authentication mechanism, such as an Azure managed identity or service principal. You define the credential in Unity Catalog to reference the identity that accesses your cloud storage.

An external location specifies which storage credential to use and which **cloud storage path** to access. This separation between credentials and locations allows one storage credential to be referenced by multiple external locations if they all access storage in the same security boundary.

How can one credential support multiple storage paths? Follow the connections between credentials and external locations in the following diagram.

:::image type="content" source="../media/storage-location-mapping.png" alt-text="Diagram explaining storage location and credential mapping." border="false" lightbox="../media/storage-location-mapping.png":::

The key takeaway is that each external location combines a path with a credential, while the credential can be reused across locations.

For this scenario, the external location references an Azure Data Lake Storage container path. The credential's cloud permissions and Unity Catalog privileges determine the permitted operations.

## When do you use an external location?

External locations serve two purposes in Unity Catalog: they enable you to work with external data assets, and they allow you to define managed storage locations at different levels of your data hierarchy.

**External tables and volumes** register data in cloud storage so Unity Catalog can govern access. The files remain at their original location, with their lifecycle managed outside Unity Catalog.

This approach fits existing data that other systems also use. It lets the source team retain responsibility for the files.

**Managed storage locations in your own cloud storage** also use external locations. A catalog or schema's managed storage root must be contained within an external location.

You choose the cloud storage path, while Unity Catalog manages the tables and volumes stored there. Default storage is a separate option that doesn't require you to configure an external location.

The key difference lies in who manages the data. With external tables and volumes, you manage the data files and Unity Catalog governs access. With managed storage locations, Unity Catalog manages both the data lifecycle and access control, but stores the data in a location you specify through an external location.

| Decision | External tables and volumes | Managed tables and volumes in your own storage |
| --- | --- | --- |
| Who manages the files? | Your team or another system | Unity Catalog |
| Where do files reside? | At the registered cloud storage path | Under the configured managed storage root |
| What happens when an object is dropped? | Underlying files remain | Unity Catalog handles cleanup after retention |
| Which scenario fits? | Existing files shared with another system | New reporting data with a managed lifecycle |

For the sales-data scenario, register the existing dataset as an external table so the source team retains file ownership. Use a separate managed storage path for the new reporting tables.

An **external location** is the connection to cloud storage. It doesn't make every table stored there an **external table**.

## How do storage credentials authorize access?

Storage credentials centralize authentication in Unity Catalog. You reference them in external locations instead of managing authentication in individual notebooks or queries.

**Azure managed identities** are the recommended authentication mechanism. They provide an identity for applications connecting to resources that support Microsoft Entra ID authentication.

Azure manages the credential lifecycle, so you don't maintain passwords or rotate secrets. Managed identities also support access to storage accounts protected by network firewalls.

**Service principals** are an alternative. They require you to create an application identity in Microsoft Entra ID and manage client secrets manually, including periodic rotation. Managed identities are preferred for these reasons.

Storage credentials are metastore-level objects available to all attached workspaces. Only users with appropriate privileges can use them to create external locations.

> [!NOTE]
> A detailed walkthrough of creating and configuring external storage is covered in a subsequent module.

## Which workspaces can access this storage?

By default, users with appropriate privileges can use an external location from any workspace attached to the metastore. Use workspace binding when that access must be limited to specific workspaces.

**Workspace binding** restricts an external location to designated workspaces. A user's Unity Catalog privileges don't bypass that restriction.

How does binding separate production access from development access? Compare the workspaces connected to the external location in the following diagram.

:::image type="content" source="../media/workspace-binding-external-locations.png" alt-text="Diagram explaining workspace binding for external locations." border="false" lightbox="../media/workspace-binding-external-locations.png":::

The key takeaway is that access requires both an allowed workspace and the appropriate user privileges.

Storage credentials have their own workspace bindings, independent of external-location bindings. By default, users with appropriate privileges can use a credential across attached workspaces.

Bind a production credential to production workspaces to restrict where users can use it to create external locations. Bind the production external location separately to restrict which workspaces can use that storage connection.

::: zone-end
