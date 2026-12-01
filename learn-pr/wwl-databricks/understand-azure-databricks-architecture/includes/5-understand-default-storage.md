::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b6872fef-7265-4b6c-9fd4-acc288d1a70d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

For the sales-data scenario, developers need a serverless environment without separate cloud storage setup. **Default storage** provides ready-to-use storage for managed tables and volumes, but workspace type and compute type determine how you create and access its catalogs.

## What is default storage?

Default storage is a fully managed object storage platform built into Azure Databricks. It provides immediate storage capabilities without requiring you to configure external cloud storage accounts or manage access credentials.

Some internal Azure Databricks features use default storage in **both classic and serverless workspaces**. That feature use is separate from creating catalogs in default storage.

In **serverless workspaces**, default storage holds workspace system data and backs the automatically provisioned default catalog. Additional catalogs can use default storage or your own cloud object storage.

## Which workspaces can create or access default-storage catalogs?

Keep **creating a catalog** separate from **accessing an existing catalog**:

| Operation | Serverless workspace | Classic workspace |
| --- | --- | --- |
| Create a catalog in default storage | Supported with the required privileges | Unsupported |
| Access a catalog in default storage | Requires serverless compute and data privileges | Requires catalog binding, serverless compute, and data privileges |
| Use default storage for internal features | Supported by specific features | Supported by specific features |

Catalogs in default storage are bound to their creating workspace by default. To grant access from another workspace, configure catalog binding as well as Unity Catalog permissions.

How can a classic workspace access a catalog in default storage? Trace the workspace and compute access paths in the following diagram.

:::image type="content" source="../media/workspace-storage-access.png" alt-text="Diagram explaining workspace storage access." border="false" lightbox="../media/workspace-storage-access.png":::

The key takeaway is that a classic workspace needs catalog binding, serverless compute, and data privileges to access an existing default-storage catalog directly.

## Which storage fits your workload?

Default storage fits the development requirement when the team uses serverless compute and doesn't need to choose an Azure storage account. Unity Catalog manages the data lifecycle and permissions for the managed tables and volumes stored there.

For the production reporting tables, use managed storage in your own cloud storage because the scenario requires a designated production container. This choice still lets Unity Catalog manage the table lifecycle.

Use external tables for the existing sales files. The source team retains control of those files and their lifecycle.

External access doesn't always require your own storage. Business intelligence tools can query default-storage tables through Azure Databricks drivers.

However, external Delta Lake or Iceberg clients can't directly read the underlying table files in default storage. If another system needs that direct file access, use your own cloud storage and choose managed or external tables based on lifecycle ownership and supported access patterns.

The key questions are: **Who chooses the storage location? Who manages the files? Which compute and clients need access?** For detailed access requirements and limitations, see [Default storage in Databricks](/azure/databricks/storage/default-storage).

::: zone-end
