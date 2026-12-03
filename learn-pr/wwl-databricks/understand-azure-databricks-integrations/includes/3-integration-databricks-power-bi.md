::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8ec4de14-2d35-491c-aa87-8fd6673cd07b]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Power BI turns the retailer's Databricks sales data into reports for analysts and regional managers. The integration separates data preparation in Databricks from business modeling and visualization in Power BI.

## What does Power BI add to Databricks?

Databricks processes and stores the curated sales tables. Power BI provides a **semantic model**, which organizes data, relationships, and business measures for reporting. Analysts use that model to explore sales and share reports without developing their own data-processing workloads.

:::image type="content" source="../media/databricks-powerbi-integration.svg" alt-text="Diagram comparing Power BI connections, service publishing, and orchestration with Azure Databricks." border="false" lightbox="../media/databricks-powerbi-integration.svg":::

The platforms also support publishing Databricks tables to Power BI semantic models and coordinating model updates with data pipelines. These capabilities connect data engineering to reporting: the team that prepares the data can make its results available to report authors.

## What is the difference between import and DirectQuery?

The main distinction is where Power BI obtains data when someone uses a report:

| Mode | Where report queries run | Main trade-off |
| --- | --- | --- |
| **Import** | Against data stored in the Power BI semantic model | Fast access to the stored data, but freshness depends on refresh |
| **DirectQuery** | Queries reach Databricks as the report is used | Access to source data, but the experience depends on source compute and query performance |

For the retailer's daily company summary, an imported model can meet the need for a consistent daily view. DirectQuery fits a different need when report interactions must query the Databricks source. Neither mode is universally better: freshness, performance, and access requirements determine the trade-off.

## Where do access controls apply?

**Storage mode and user identity are separate concepts.** DirectQuery with viewer single sign-on allows Databricks to evaluate each viewer's Unity Catalog permissions. DirectQuery using shared credentials instead represents the connection's identity.

With Import, Unity Catalog controls what the refresh identity reads from Databricks. Power BI then governs access to the imported data. Source row restrictions don't automatically become restrictions for each viewer of the imported model.

For the retailer's regional managers, this distinction explains why a report's connection method matters alongside its visualizations. Keeping data at the source doesn't by itself establish whose permissions apply.

## Which concepts explain the retailer's reporting needs?

- The company summary only needs the previous day's approved figures. Why might Import fit?
- A regional report queries Databricks directly. Does that alone mean each manager's Unity Catalog permissions apply?

**Reasoning:** Import provides a stored reporting dataset whose refresh cycle can match the daily requirement. DirectQuery describes the query path, not the requesting identity. Viewer single sign-on is the additional concept that enables per-user source authorization.

::: zone-end
