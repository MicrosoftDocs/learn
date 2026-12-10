::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=06b44c7a-ecde-4d52-8ca8-c388d77d7f03]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer's governance team needs to discover sales data and understand its relationships. In an existing Microsoft Purview data-governance environment, the Databricks integration provides a view of those assets and their supported lineage.

## What does metadata integration provide?

**Metadata** describes data rather than representing the business records themselves. It includes table and column names, descriptions, and relationships. Purview brings supported Databricks metadata into a catalog alongside information about other sources.

For the retailer, this helps answer questions such as "Where is the sales table?" and "Who owns this dataset?" It doesn't create another reporting copy of the sales rows. Its purpose differs from a Power BI connection, which supports analysis of the business data.

> [!IMPORTANT]
> Microsoft documents retirement guidance for Microsoft Purview Unified Catalog and classic data-governance capabilities. This doesn't mean that Microsoft Purview data security and compliance capabilities are retired. The [Databricks Unity Catalog connector documentation](/purview/register-scan-azure-databricks-unity-catalog) includes the notice and transition guidance.

## What does lineage explain?

**Data lineage** describes where data comes from and how it relates to downstream assets. Table lineage shows relationships between tables; column lineage adds detail about particular fields where supported.

:::image type="content" source="../media/databricks-purview-integration-example.svg" alt-text="Screenshot showing Databricks asset lineage in Microsoft Purview for impact analysis." border="false" lightbox="../media/databricks-purview-integration-example.svg":::

Suppose the retailer changes the meaning of its sales amount column. Lineage helps explain which derived datasets might be affected. It supports impact analysis: understanding the possible consequences of a change before treating that change as isolated.

Lineage reflects the relationships the source and connector capture. It isn't a guarantee that every dependency across every service appears in one complete map.

## How does discovery differ from access control?

Finding a table and reading its rows are different capabilities. A governance analyst might see a table's description and owner without having permission to query its business data.

Unity Catalog governs access to Databricks data. Purview's discovery and lineage capabilities help people understand the wider data estate. Bringing metadata together doesn't automatically replace source permissions or apply the same row restrictions to every downstream platform.

## Which governance concept explains each need?

- The team wants to understand which datasets depend on sales totals. Is that a discovery, lineage, or query-access question?
- An analyst finds a table in the catalog. Does that establish permission to read its rows?

**Reasoning:** Lineage explains dependencies and supports impact analysis. Catalog discovery describes an asset, while source query permissions determine whether the analyst can read its data.

::: zone-end
