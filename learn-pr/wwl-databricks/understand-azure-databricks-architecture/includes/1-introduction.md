::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=e33e1654-4aa8-4555-89e8-15e9325c289f]

::: zone-end

::: zone pivot="text"

Your team is adopting Azure Databricks to process sales data that already resides in Azure Data Lake Storage. You need to separate development from production, keep the existing files available to another system, and choose storage for new reporting tables.

## Which architecture decisions do you need to make?

The team has three requirements:

- Keep development workloads separate from production while governing data access centrally.
- Analyze existing lake data without taking over its file lifecycle from the team that maintains it.
- Store new reporting tables in a designated production storage container, while giving developers a serverless environment that needs no separate storage setup.

To meet these requirements, you need to decide where workloads run, where data resides, and who manages the data files. These are separate decisions: storage in your own Azure account can still hold tables whose lifecycle Unity Catalog manages.

## What do you learn in this module?

In this module, you explore how the account hierarchy organizes workspaces and data governance, and how the control and compute planes divide responsibilities. You then compare storage patterns to determine how to:

- Choose managed storage at the catalog or schema level for new reporting tables.
- Use external locations to connect Unity Catalog to existing cloud storage.
- Use default storage for suitable serverless workloads and recognize its access requirements.

The focus is on explaining and choosing architectural components. You don't need to deploy a workspace or configure storage to complete this module.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
