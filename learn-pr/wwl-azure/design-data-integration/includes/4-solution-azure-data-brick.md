[Azure Databricks](/azure/databricks/introduction) is a fully managed, cloud-based Big Data and Machine Learning platform, which empowers developers to accelerate AI and innovation. Azure Databricks provides data science and engineering teams with a single platform for big data processing and Machine Learning. The Azure Databricks managed Apache Spark platform makes it simple to run large-scale Spark workloads.

> [!VIDEO https://learn-video.azurefd.net/vod/player?id=05b91305-ff35-44e1-a340-2033a5c3679c]

### Things to know about Azure Databricks

Azure Databricks is entirely based on Apache Spark, and it's a great tool for users who are already familiar with the open-source cluster-computing framework. Databricks is designed specifically for big data processing. Data scientists can take advantage of the built-in core API for core languages like SQL, Java, Python, R, and Scala.

Azure Databricks has a control plane and a compute plane:

- **Control plane**: Contains the backend services and web application that Azure Databricks manages.

- **Compute plane**: Processes your data. Classic compute resources run in your Azure subscription. Serverless compute resources run in a Databricks-managed serverless compute plane, not in your Azure subscription.

Workspace storage is separate from compute. Classic workspaces have a workspace storage account in your Azure subscription. Serverless workspaces use Databricks-managed default storage. You can also connect to your own cloud storage for data assets. For more information, see [Azure Databricks architecture](/azure/databricks/getting-started/high-level-architecture).

Azure Databricks provides SQL analytics, data engineering, data science, and machine learning capabilities within a unified platform. You access these capabilities and collaborate through [workspaces](/azure/databricks/getting-started/concepts#accounts-and-workspaces).

- **Databricks SQL**: Azure Databricks SQL provides an easy-to-use platform for analysts who want to run SQL queries on their data lake. You can create multiple visualization types to explore query results from different perspectives, and build and share dashboards.
  
- **Data engineering and data science**: Data teams work together in an interactive workspace. Data is brought into Azure through batch or real-time tools like Azure Data Factory, Kafka, Event Hubs, or IoT Hub. Data is stored in Azure Blob Storage or Data Lake Storage. Databricks reads data from these sources and uses Spark to generate insights.
  
- **Machine learning**: Azure Databricks provides tools for experiment tracking, model training, feature development and management, and feature and model serving within the platform.

#### Business scenario

Let's analyze a scenario for Tailwind Traders in the heavy machinery manufacturing division. Tailwind Traders is using Azure cloud services for their big data needs. They're working with both batch data and streaming data. The division employs data engineers, data scientists, and data analysts who collaborate to produce quick insightful reporting for many stakeholders. To fulfill the big data requirements, you plan to recommend Azure Databricks and use a workspace for the team's data engineering and data science workloads.

Let's review why Azure Databricks can be the right choice to meet these requirements.

-	Azure Databricks is an analytics workspace built on Apache Spark.

-	Supports collaboration and handles both structured and streaming data.
  
-	Supports streaming ingestion from Apache Kafka through Structured Streaming.
  
-	Lets users work with Python, Scala, or R.
  
-	Connects to Azure databases and storage solutions, meeting big data needs.
  
-	Works with Power BI for fast insights.
  
-	Data engineering and data science capabilities fit the scenario's batch and streaming processing needs. Databricks SQL can complement them for reporting, while machine learning isn't an explicit requirement.


### Things to consider when using Azure Databricks

You can use Azure Databricks as a solution for multiple scenarios. Consider how the service can benefit your data integration solution for Tailwind Traders.

- **Consider data science preparation of data**. Create, clone, and edit clusters of complex, unstructured data. Turn the data clusters into specific jobs. Deliver the results to data scientists and data analysts for review.
  
- **Consider insights in the data**. Implement Azure Databricks to build recommendation engines, churn analysis, and intrusion detection.
  
- **Consider productivity across data and analytics teams**. Create a collaborative environment and shared workspaces for data engineers, analysts, and scientists. Teams can work together across the data science lifecycle with shared workspaces, which helps to save valuable time and resources.
  
- **Consider big data workloads**. Use Azure Data Lake and the engine to get the best performance and reliability for your big data workloads. Create no-fuss multi-step data pipelines.
  
- **Consider machine learning programs**. Take advantage of the integrated end-to-end machine learning environment. It incorporates managed services for experiment tracking, model training, feature development and management, and feature and model serving.

> [!Tip]
> Learn more with self-paced training, [Explore Azure Databricks](/training/modules/explore-azure-databricks).
