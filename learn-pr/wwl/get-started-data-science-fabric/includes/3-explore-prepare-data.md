Before you train a sales-forecasting model, you need to understand the available sales data and prepare it for analysis. Microsoft Fabric supports both code-first and visual approaches to this work.

## Access data through a lakehouse

A **lakehouse** provides a location for tables and files that you use in a data science project. You can ingest data from local or cloud sources, or use data that other teams already make available in Fabric.

You don't always need to copy data into a new location. **OneLake shortcuts** reference data in other supported locations, so you can access that data through a lakehouse without duplicating it. Your access still depends on the permissions configured for the data.

For example, a data engineer might prepare sales tables in a lakehouse. You can attach that lakehouse to a notebook and explore the data instead of creating another ingestion process. For more information, see [data discovery and preprocessing in Fabric](/fabric/data-science/data-science-overview#data-discovery-and-preprocessing).

## Choose a notebook kernel

A **notebook** combines explanatory text, visualizations, and executable code. Its **kernel** determines how that code runs. For data science, two common choices are Python and Spark:

| Kernel | Compute model | Example use |
| --- | --- | --- |
| **Python** | Runs Python on a single machine, without distributed execution. | Explore a dataset that fits in memory with pandas, or train a model with a Python library. |
| **Spark** | Uses Apache Spark compute for distributed data processing. Supports PySpark, Spark SQL, Scala, and SparkR. | Prepare large datasets with PySpark, or build a workflow that uses Spark-native capabilities. |

**Apache Spark** is an open-source framework for parallel data processing. In a Spark notebook, running Spark code starts a Spark session. A Python notebook uses its own kernel rather than starting a Spark session.

Choose a kernel based on the libraries, data size, and processing capabilities your workflow needs. Python isn't automatically the cheaper option for every small dataset. Compute configuration also affects cost and performance. For a detailed comparison, see [Choose a notebook kernel in Microsoft Fabric](/fabric/data-engineering/fabric-notebook-selection-guide).

The exercise in this module uses Spark and PySpark. Keep that kernel for the exercise, even when individual training cells use Python libraries.

### Configure a reusable Spark environment

For Spark notebooks, a Fabric **Environment** item defines settings such as the Spark runtime, compute configuration, and libraries. Attach an environment to a notebook, or use an environment that your administrator sets as the workspace default.

This approach helps you use consistent dependencies across notebooks. An environment item isn't required just to start a notebook. For more information, see [Create, configure, and use an environment in Fabric](/fabric/data-engineering/create-and-use-environment).

## Prepare data with Data Wrangler

**Data Wrangler** is a visual tool in Fabric notebooks for exploring and transforming pandas and Spark DataFrames. A DataFrame represents tabular data as rows and columns. Data Wrangler displays summary statistics and previews, and generates code for the operations you select.

For your sales data, you might inspect missing quantities, correct column types, or group records by store and week. To open Data Wrangler, select a loaded DataFrame from the **Data Wrangler** dropdown on the notebook's **Home** tab after the current cell finishes running. You can also use the **Open in Data Wrangler** prompt on supported DataFrame cell outputs.

Review the preview for each operation before you apply it. After you select the preparation steps, export the generated code to your notebook and run it to transform your data. Applying a step in the Data Wrangler preview doesn't modify the original DataFrame in the notebook.

When you open a Spark DataFrame, Data Wrangler uses a pandas sample for the interactive preview and exports PySpark code. The preview statistics describe that sample, so check the results on the full dataset when you run the generated code. Custom-code operations in Data Wrangler currently support only pandas DataFrames.

For walkthroughs, see [Data Wrangler in Fabric](/fabric/data-science/data-wrangler) and [Data Wrangler on Spark DataFrames](/fabric/data-science/data-wrangler-spark).
