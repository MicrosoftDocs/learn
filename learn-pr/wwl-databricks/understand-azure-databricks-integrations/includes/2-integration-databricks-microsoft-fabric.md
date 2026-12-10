::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a064d3b8-7365-427f-82d4-7b5d4fbdea0d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer prepares sales data in Azure Databricks, while another team uses Microsoft Fabric for analytics. The integration lets both teams use prepared data without requiring them to work in the same platform.

## Why use Fabric and Databricks together?

Databricks can handle data preparation while Fabric makes the results available to its analytics workloads. The integration connects those responsibilities rather than requiring every team to adopt the same tools.

For example, the retailer's engineers maintain curated sales tables in Databricks. Fabric analysts use those results alongside other business data. The important distinction is whether Fabric references the existing tables or receives an output produced for it.

## How do shortcuts differ from OneLake outputs?

**OneLake shortcuts** are references to data in another storage location. A **Mirrored Azure Databricks Catalog** represents supported Unity Catalog tables in Fabric through shortcuts. Despite the word *mirrored*, this pattern doesn't replicate the table data.

:::image type="content" source="../media/integration-with-microsoft-fabric-mirrored-catalog.svg" alt-text="Diagram showing a mirrored Azure Databricks catalog and its table shortcuts in Fabric." border="false" lightbox="../media/integration-with-microsoft-fabric-mirrored-catalog.svg":::

Databricks can also **write a curated output to OneLake**, Fabric's shared data lake. This creates a dataset at the destination, such as a daily sales aggregate prepared specifically for Fabric consumers.

| Pattern | What Fabric uses | Main implication |
| --- | --- | --- |
| Shortcut access | A reference to an existing supported table | Avoids another stored copy of that table |
| OneLake output | Data written by a Databricks workload | Provides a selected output with its own update cycle |

These patterns address different needs. Referencing data emphasizes reuse; publishing an output emphasizes delivering a particular result.

## Does shared data mean shared security rules?

Not automatically. In the Fabric-initiated shortcut pattern, source access uses the **connection identity**, rather than each downstream viewer's identity. Unity Catalog restrictions don't automatically become per-viewer rules inside Fabric.

Fabric and OneLake therefore have their own role in protecting downstream access. The same principle applies to an output written to OneLake: protecting the source and protecting the destination are separate responsibilities.

## Which distinction matters for the retailer?

1. Analysts need a shareable product totals table without another stored copy. Which pattern matches that idea?
2. A table stays in its original location. Does that prove every viewer's Unity Catalog restrictions apply?

**Reasoning:** Shortcut access references the existing table. Storage location alone doesn't determine authorization: the identity used to access the data and the consuming platform's rules also matter.

::: zone-end
