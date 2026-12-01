::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7a82a038-0d10-4b3d-8721-8c61f9b0e156]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

For the sales-data scenario, your new reporting tables must reside in a designated production storage container. **Unity Catalog managed storage** lets you choose that location while Unity Catalog manages the table data.

## What is managed storage?

**Managed storage** holds data and metadata files for Unity Catalog's **managed tables** and **managed volumes**. Tables organize structured data into rows and columns, while volumes govern nontabular files, such as images and logs.

When you create a managed table or volume, Unity Catalog handles the complete lifecycle of the data—including where it's stored, how it's organized, and when it's deleted. This differs from **external tables** and volumes, where you manage the data lifecycle in your cloud storage, and Unity Catalog only governs access from Azure Databricks.

With managed storage, you specify a cloud storage path, and Unity Catalog manages file layouts and cleanup. When you drop a managed table, Unity Catalog retains its data for a recovery window before an asynchronous process deletes the files.

**Managed** describes who manages the data lifecycle, not who owns the storage account. Managed tables can reside in your own cloud storage or, in supported serverless scenarios, in default storage. This unit focuses on managed storage locations in your own cloud storage.

Managed storage locations provide **physical data isolation** through separate containers or paths. You map catalogs and schemas to those locations to meet your organization's storage and compliance requirements.

## At which levels can you choose managed storage?

Unity Catalog identifies data objects with a **three-level namespace**: **catalog**, **schema**, and **object**, such as a table or volume. You configure managed storage on the containers above those objects: the **metastore**, **catalog**, or **schema**.

Where can you assign storage within this hierarchy? Locate the metastore, catalog, and schema levels in the following diagram.

:::image type="content" source="../media/data-storage-hierarchy.png" alt-text="Diagram explaining the Azure Databricks Storage Hierarchy." border="false" lightbox="../media/data-storage-hierarchy.png":::

The key takeaway is that you assign storage to a containing level rather than choosing a separate file path for each managed table.

At the **metastore level**, an optional storage location provides a fallback when neither the catalog nor the schema has one. New workspaces enabled for Unity Catalog don't automatically include metastore-level storage.

At the **catalog level**, storage locations align with organizational units or environments, such as production and development. Databricks recommends this level for data isolation.

At the **schema level**, storage locations provide finer isolation within a catalog. Use this level when a project or team needs a separate storage container or path.

## Where does a new managed table's data go?

When you create a managed table or volume, Unity Catalog determines where to store the data by following a **resolution hierarchy**. This hierarchy evaluates storage locations from the most specific (schema) to the most general (metastore).

Unity Catalog first checks whether the containing **schema** has a managed storage location. If one exists, the new table or volume uses it.

If the schema has no location, Unity Catalog checks the containing **catalog**. If a catalog-level location exists, the new table or volume uses that location.

If neither the schema nor the catalog has a managed storage location, Unity Catalog falls back to the **metastore-level** storage location. If no metastore-level location exists either, you can't create managed tables or volumes until you configure a managed storage location at one of these levels.

This hierarchy gives you flexibility in how you organize and isolate data. You can start with catalog-level storage for most use cases and add schema-level storage when you need more granular control.

For the sales-data scenario, assign the production container as the production catalog's managed storage location. Reporting tables in schemas without their own location inherit that catalog location.

If one schema needs a separate container, assign a schema-level location. It overrides the catalog default for new managed objects in that schema.

## How does a storage root become a storage location?

The cloud storage path you specify is the **storage root**. Unity Catalog creates unique subdirectories beneath it to form each catalog or schema's **storage location**.

Which part of the path do you choose, and which part does Unity Catalog create? Compare the root with the complete storage location in the following diagram.

:::image type="content" source="../media/storage-root.png" alt-text="Diagram explaining storage root and storage location." border="false" lightbox="../media/storage-root.png":::

You choose the storage root; Unity Catalog manages the unique directories beneath it.

Keep managed data separate from external table and volume paths. Unity Catalog enforces path-overlap rules to prevent conflicting governance.

For configuration details and directory formats, see [Specify a managed storage location in Unity Catalog](/azure/databricks/connect/unity-catalog/cloud-storage/managed-storage).

::: zone-end
