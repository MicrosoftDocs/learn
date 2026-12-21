[Azure Synapse Analytics](/azure/synapse-analytics/overview-what-is) combines features of big data analytics, enterprise data storage, and data integration. The service lets you run queries on serverless data or data at scale. Azure Synapse supports data ingestion, exploration, transformation, and management, and supports analysis for all your BI and machine learning needs.

> [!VIDEO https://learn-video.azurefd.net/vod/player?id=e16eb645-1418-4407-8fc2-39089ad522b2]

### Things to know about Azure Synapse Analytics

Azure Synapse Analytics implements a massively parallel processing (MPP) architecture and has the following characteristics.

- The Azure Synapse Analytics architecture includes a *control node* and a pool of *compute nodes*.

  :::image type="content" source="../media/azure-synapse.png" alt-text="Diagram that shows the Azure Synapse Analytics architecture." lightbox="../media/azure-synapse-large.png" border="false":::

  The control node is the brain of the architecture. It's the front end that interacts with all applications. The compute nodes provide the computational power. The data to be processed is distributed evenly across the nodes.

- You submit queries in the form of Transact-SQL statements, and Azure Synapse Analytics runs them.

- Dedicated SQL pools in Azure Synapse Analytics use PolyBase to query files in Azure Blob Storage or Azure Data Lake Storage through external tables. You can also load this data into internal tables in a dedicated SQL pool. For more information, see [Use external tables with Synapse SQL](/azure/synapse-analytics/sql/develop-tables-external-tables).

#### Components of Azure Synapse Analytics

Azure Synapse Analytics is composed of the five elements:

:::image type="content" source="../media/azure-synapse-analytics-overview.png" alt-text="Diagram that shows an overview of Azure Synapse Analytics capabilities." border="false":::

- **Azure Synapse SQL pool**: Choose between dedicated SQL pools for consistent performance and cost, or serverless SQL endpoints for flexible, on-demand workloads.
  
- **Azure Synapse Spark pool**: Run Apache Spark clusters to process data using Python, Scala, or SQL.
  
- **Azure Synapse Pipelines**: Use cloud-based ETL workflows to move and transform data at scale, combining multiple sources if needed.
  
- **Azure Synapse Link for Azure Cosmos DB**: Enables near real-time analytics on operational data in Azure Cosmos DB, but this integration is no longer supported for new projects. For new projects, use [Azure Cosmos DB Mirroring in Microsoft Fabric](/fabric/mirroring/azure-cosmos-db).
  
- **Azure Synapse Studio**: Work in a central web-based IDE to manage SQL and Spark pools, pipelines, and data links.

#### Analytical options

Azure Synapse Analytics supports a range of analytical scenarios. As you review the table, consider how the scenarios apply to the Tailwind Traders organization.

| Analysis | Scenario | Description |
| --- | --- | --- | 
|*Descriptive* | What is happening? | Azure Synapse applies the dedicated SQL pool capability that enables you to create a persisted data warehouse to analyze *what now* questions. You can make use of the serverless SQL pool to prepare data from files stored in a data lake to create a data warehouse interactively. | 
| *Diagnostic* | Why is it happening? | You can use the serverless SQL pool capability within Azure Synapse to interactively explore data within a data lake. Serverless SQL pools can quickly enable a user to search for other data that might help them to understand *why* questions. | 
| *Predictive* | What is likely to happen? | Azure Synapse Analytics uses its integrated Apache Spark engine and Azure Synapse Spark pools for predictive analytics. It combines this action with other services, such as Azure Machine Learning Services and Azure Databricks to help you answer *what future* questions. | 
| *Prescriptive* | What needs to be done? | You can use prescriptive analytics real-time or near real-time data to help you identify solutions for your *what action* questions. Azure Synapse Analytics provides this capability through Apache Spark and Azure Synapse Link, and by integrating streaming technologies like Azure Stream Analytics. |

#### Business scenario

Let's examine a scenario where the company is serving clients with stock market information. You need to provide a combination of batch and stream processing to support the Tailwind Traders infrastructure. The up-to-the-second data might be used to help monitor real time, where an instant decision is required to make informed split-second buy or sell decisions. Historical data is equally important for a view of trends in performance. What kind of data warehouse and data integration solution would you recommend to provide access to the streams of raw data, and the prepared business information derived from this data? With Azure Synapse Analytics, you can ingest data from external sources and then transform and aggregate this data into a format suitable for analytics processing.

### Things to consider when choosing Azure Data Factory or Azure Synapse Analytics

The following table compares storage solution criteria for using Azure Data Factory versus Azure Synapse Analytics. Review the criteria and consider which solution is optimal for Tailwind Traders.

| Compare                                    | Azure Data Factory                                           | Azure Synapse Analytics                                      |
| ------------------------------------------ | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **Integration runtime sharing**            | Integration runtimes can be shared across different data factories | Integration runtime sharing isn't supported                  |
| **Solution templates**                     | Solution templates are provided with the Azure Data Factory template gallery | Solution templates are provided in the Synapse Workspace Knowledge Center |
| **Integration runtime cross region flows** | Cross region data flows are supported                        | Not supported                                                |
| **Monitor data**                           | Data monitoring is integrated with Azure Monitor             | Diagnostic logs are available in Azure Monitor               |
| **Monitor Spark Jobs for data flow**       | Not supported                                                | Spark Jobs can be monitored for data flow by using Synapse Spark pools |

Azure Synapse Analytics is an ideal solution for many other scenarios. Consider the following options:

- **Consider variety of data sources**. When you have various data sources that use Azure Synapse Analytics for code-free ETL and data flow activities.
  
- **Consider Machine Learning**. When you need to implement Machine Learning solutions by using Apache Spark, you can use Azure Synapse Analytics for built-in support for Azure Machine Learning.
  
- **Consider data lake integration**. When you have existing data stored on a data lake and need integration with Azure Data Lake and other input sources, Azure Synapse Analytics provides seamless integration between the two components.
  
- **Consider real-time analytics**. When you require real-time analytics, you can use features like Azure Synapse Link to analyze data in real-time and offer insights.
  
- **Consider Microsoft Fabric**. Microsoft recommends Microsoft Fabric over new Synapse deployments.

> [!Tip]
> Learn more with self-paced training, [Introduction to end-to-end analytics using Microsoft Fabric](/training/modules/introduction-end-analytics-use-microsoft-fabric/). 
