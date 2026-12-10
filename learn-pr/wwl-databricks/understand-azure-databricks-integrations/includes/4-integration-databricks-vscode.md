::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=d6e99413-3c5b-4bc3-b6a6-b721cbc7ddda]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer's engineers develop the transformations that prepare sales data for reporting. Visual Studio Code supports their development work rather than providing another way for business users to consume the results.

## What role does Visual Studio Code play?

The **Databricks extension for Visual Studio Code** connects a local editor to an Azure Databricks workspace. Engineers work with project files, editing tools, and version control while using Databricks for remote processing.

This suits an engineer who maintains the retailer's Python transformations alongside other project files. Browser-based Databricks notebooks remain another development experience. The distinction is where engineers work on their code, not which tool analysts use to read sales reports.

:::image type="content" source="../media/vs-code-extension.svg" alt-text="Screenshot showing the Visual Studio Code Databricks extension." border="false" lightbox="../media/vs-code-extension.svg":::

## Does local development mean local data processing?

No. The editor and the processing engine have different responsibilities. Visual Studio Code provides the local development experience; Databricks provides remote compute for data workloads.

**Databricks Connect** illustrates that separation: a local Python application sends Spark operations to remote Databricks compute. Not every line of Python runs remotely, and using a local editor doesn't require processing the entire sales dataset on a laptop.

The integration doesn't grant additional data access. Unity Catalog permissions still apply to requests made to Databricks.

## How does this differ from reporting integration?

- An engineer wants local editing with remote Spark processing. Which part does Visual Studio Code provide?
- A manager wants to explore a sales report. Is Visual Studio Code the reporting integration?

**Reasoning:** Visual Studio Code provides the engineer's development experience. Power BI provides the manager's reporting experience. These tools serve different stages of the same solution rather than replacing one another.

::: zone-end
