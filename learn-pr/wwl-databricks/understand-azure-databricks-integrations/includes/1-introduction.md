::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f551358e-9ab2-47d3-a937-49498c2e8259]

::: zone-end

::: zone pivot="text"

Understanding an Azure Databricks integration starts with its purpose. In this module, you explore how Microsoft services complement Databricks and recognize the main differences between sharing data, building applications, using analytical tools, and discovering metadata.

## What does the retailer need?

Suppose you work as a data engineer for a retailer. Your team prepares sales and inventory tables in Azure Databricks and manages access through Unity Catalog. Other teams need to use those tables in different ways:

- Analysts need Power BI reports and access from Microsoft Fabric.
- Planners need an application for forecast adjustments and a workflow that triggers processing.
- Business users need conversational answers about sales trends.
- Governance teams need to discover assets and trace their lineage across systems.
- Engineers need local tools to develop the transformations that support these uses.

The retailer also has a security requirement: regional managers must see only their region's restricted sales data. This illustrates an important distinction throughout the module: making data available to another service doesn't automatically transfer all its access rules.

## Which integration fits each requirement?

Each integration has a different role in the retailer's solution:

| Integration | Main role | Retail example |
| --- | --- | --- |
| Microsoft Fabric | Use prepared data across analytics workloads | Analysts work with curated sales tables |
| Power BI | Model and visualize business data | Managers explore sales reports |
| Visual Studio Code | Support local development with Databricks | Engineers maintain sales transformations |
| Power Platform | Provide business applications and automation | Planners enter forecasts and trigger processing |
| Copilot Studio | Build business agents using data and analytical tools | Employees ask sales and inventory questions |
| Microsoft Purview | Support metadata discovery and lineage | Governance teams understand sales data dependencies |
| Microsoft Foundry | Build agents that combine tools and capabilities | An assistant combines product information with Genie analytics |

Visual Studio Code supports the engineers who produce the data. The other integrations support its consumption or governance. You use these integrations together rather than treating them as interchangeable connectors.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
