Before analyzing a dataset, identify its source, structure, and access requirements. A Fabric [lakehouse](/fabric/data-engineering/lakehouse-overview) stores files and tables that you can explore from a notebook. You can also access supported external data through [OneLake shortcuts](/fabric/onelake/onelake-shortcuts), without first copying all of it into the lakehouse.

Consider customer loyalty data that a data engineer prepares for analysis. You need to inspect its columns, confirm data types, and check values before deciding how to use it in a model.

## Attach a lakehouse and choose a path

For the following examples, use a Spark notebook with PySpark and attach a lakehouse as the **default lakehouse**. You need permission to read and write its Files area. If you change the default lakehouse while a session is running, restart the session.

Use a path that matches the API:

| API | Path for the sample in the default lakehouse |
| --- | --- |
| Spark file reader or writer | `Files/exploration-demo/customers` |
| pandas file API in a Spark notebook | `/lakehouse/default/Files/exploration-demo/customers` |

For another lakehouse, copy its ABFS path from the lakehouse explorer rather than assuming a relative path points to it. You can also generate loading code from a file or table in the explorer and inspect the generated API and path.

For more information about pandas access and memory limits, see [Read and write data with pandas](/fabric/data-science/read-write-pandas).

## Create and load sample data

The following code creates four sample customer records and writes them as Parquet data in the default lakehouse. Parquet is a column-oriented file format supported by Spark.

> [!IMPORTANT]
> This example uses overwrite mode so you can rerun it. It replaces data only in the sample directory `Files/exploration-demo/customers`. Don't point it at a directory containing data you need to preserve.

```python
customers = spark.createDataFrame(
    [(1, 15), (2, 65), (3, 6), (4, 78)],
    ["customerId", "loyaltyPoints"]
)
sample_path = "Files/exploration-demo/customers"
customers.write.mode("overwrite").parquet(sample_path)
```

Read the saved Parquet data into a Spark DataFrame:

```python
df = spark.read.parquet(sample_path)
df.printSchema()
display(df)
```

Check that the result contains four rows and the expected `customerId` and `loyaltyPoints` columns. Inspecting the schema helps you identify unexpected types before applying statistics or transformations.

Spark also provides `spark.read.csv`, `spark.read.json`, and `spark.read.text` for other formats. CSV files often require options for headers and a schema; don't assume that a column containing digits is already a numeric column.

## Choose Spark or pandas for exploration

Spark DataFrames support distributed processing. pandas operates in the notebook's Python process, so the data must fit in that process's memory.

For the small sample, convert selected columns to pandas:

```python
customer_sample = (
    df.select("customerId", "loyaltyPoints")
    .limit(1000)
    .toPandas()
)
print(customer_sample.describe())
```

`toPandas()` collects the Spark result into driver memory. For larger datasets, filter, aggregate, or sample in Spark before converting. A row limit bounds the row count, but doesn't guarantee a representative sample or a fixed memory size. For example, a few rows with large text or binary columns can still require substantial memory.

## Explore an optional Power Query route

[Power Query in notebooks (preview)](/fabric/data-engineering/notebookutils/notebookutils-power-query) provides another route for analysts who already use Power Query M. You can execute an M query with `notebookutils.powerquery.executeQuery`; a single query name returns a PySpark DataFrame for further exploration.

The preview supports read-only queries and can use existing Fabric connections, subject to their permissions and supported connection types. It doesn't replace the Spark examples in this module, and the exercise doesn't require it.
