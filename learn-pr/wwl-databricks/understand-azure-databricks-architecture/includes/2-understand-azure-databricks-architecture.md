::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=67e0f3ab-5edd-47fc-8dd3-7c502a7ef434]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

For the sales-data scenario, you need to separate development and production workloads while governing their data centrally. The Azure Databricks hierarchy and its control and compute planes help you make these decisions.

## How are workspaces and data organized?

The **account** is the top-level construct for managing Azure Databricks across your organization. At this level, you manage identities, workspaces, governance, and billing.

The **metastore** is Unity Catalog's top-level metadata container. It records data objects, such as tables and volumes, and the permissions that govern access to them.

Each metastore is region-specific. Workspaces attached to the same metastore share a view of governed data, subject to permissions and workspace bindings.

**Unity Catalog** organizes data using a three-level namespace structure: `<catalog-name>.<schema-name>.<object-name>`. Unlike the legacy Hive metastore that operates per workspace, Unity Catalog metastores operate at the account level, allowing you to define data access policies once and apply them consistently across all attached workspaces.

The workspace-level **Hive metastore** is a legacy metadata store. For new workloads, use Unity Catalog to govern data across workspaces.

You create multiple **workspaces** within an account. Each workspace is a collaboration environment where your team runs workloads, such as data ingestion and scheduled jobs.

How do workspaces relate to the account and the data hierarchy? Use the following diagram to distinguish the collaboration environments from the containers that organize data.

:::image type="content" source="../media/databricks-account-hierarchy.png" alt-text="Diagram showing the relationship between account, workspace and catalog." border="false" lightbox="../media/databricks-account-hierarchy.png":::

The key distinction is that workspaces organize workloads, while Unity Catalog organizes and governs data across attached workspaces.

For the sales-data scenario, separate development and production workspaces organize the team's workloads. Attaching both to the same regional metastore provides shared governance.

Workspace separation alone doesn't restrict access to shared data. Unity Catalog permissions and workspace bindings determine which data each team can access.

## Where are jobs coordinated and data processed?

Azure Databricks separates its architecture into two distinct planes: the control plane and the compute plane.

The **control plane** hosts the web application and backend services that Azure Databricks manages. It handles orchestration, job scheduling, and cluster management rather than data processing.

The **compute plane** is where your data processing happens. Azure Databricks offers two types of compute planes, each designed for different use cases.

Which resources run in your Azure subscription, and which does Azure Databricks manage? Compare the control plane and the two compute planes in the following diagram.

:::image type="content" source="../media/databricks-architecture.png" alt-text="Diagram showing part of the Azure Databricks architecture." border="false" lightbox="../media/databricks-architecture.png":::

The key distinction is where processing resources run: classic compute runs in your Azure subscription, while serverless compute runs outside it.

With **serverless compute**, processing resources run outside your Azure subscription in Databricks-managed infrastructure. Azure Databricks manages and scales that infrastructure. You don't manage its virtual networks or compute resources yourself.

The serverless compute plane includes network boundaries that isolate workspaces. Additional security controls separate clusters.

With **classic compute**, Azure Databricks creates processing resources within the workspace's virtual network in your Azure subscription. This gives you more control over networking and security configurations.

> [!NOTE]
> Classic workspaces are referred to as **Hybrid workspaces** in the Azure portal.

The separation between control and compute planes allows Azure Databricks to manage orchestration centrally while processing your data in isolated, secure environments.

## What does workspace storage contain?

**Classic workspaces** have a **workspace storage account** in your Azure subscription. **Serverless workspaces** use **default storage**, which Azure Databricks manages outside your Azure subscription.

A later unit covers default storage in detail. Regardless of workspace type, distinguish the artifacts you create from the data the service generates:

- **Workspace file system data** includes artifacts you create, such as notebooks, SQL queries, and configuration files.
- **Workspace system data** includes service-generated data, such as job run results, notebook revisions, and cluster logs.

In classic workspaces, both categories reside in the workspace storage account. If Unity Catalog was enabled automatically, that account also contains storage for the default **workspace catalog**.

Workspace users can create data assets in the catalog's default schema. They access those assets through Unity Catalog rather than directly accessing the underlying storage.

The classic workspace storage account may also contain legacy **Databricks File System (DBFS)** root data. DBFS root and mounts are deprecated storage patterns. For new data assets, use Unity Catalog tables and volumes.

Where your data resides determines which security controls you configure. For example, firewall support on a classic workspace storage account limits access to authorized resources and networks.

::: zone-end
