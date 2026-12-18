The retail data science team needs to explore transaction tables and web logs with Python. Those requirements point toward a lakehouse, but SQL consumers still need access to the results. The useful question is whether one store can support both teams without duplicating the data.

A lakehouse combines file storage with managed tables and analytical access through Apache Spark and SQL. The team can retain raw logs for Python-based exploration and prepare Delta tables for SQL queries. Needing both forms of access doesn't, by itself, require two stores.

## Prepare mixed data for shared analysis

The web logs arrive as JSON files, while sales transactions already have a tabular structure. Forcing both into a fixed reporting schema immediately would make exploration harder. The team separates preparation into two stages:

- **Retain inputs for exploration and reprocessing.** Keep source logs in the **Files** area while Spark notebooks parse them and combine useful fields with transaction data.
- **Publish reliable results for consumers.** Validate the results and write curated Delta tables to the **Tables** area. Uploading files alone doesn't make them SQL-queryable tables; supported format and table registration matter.

In the following diagram, raw inputs remain in the lakehouse's Files area while Spark notebooks transform them into curated Delta tables in the Tables area. Keeping both forms lets data scientists revisit the source files or read the prepared tables in Spark, while SQL consumers query the same prepared tables through the SQL analytics endpoint without another stored copy. That endpoint provides read-only table-data access; it doesn't expose arbitrary raw files as SQL tables or enable T-SQL changes to the tables.

:::image type="complex" source="../media/lakehouse-access-whiteboard.png" alt-text="Diagram of lakehouse storage, Spark preparation, and shared SQL reads." lightbox="../media/lakehouse-access-whiteboard.png":::
   Within the lakehouse, Files holds CSV and JSON inputs while Tables holds a curated Delta table. An external Spark notebook connects the two by reading and transforming files, writing the table, and reading the prepared results. SQL readers reach the same table through a separate SQL analytics endpoint path labeled read-only table data, rather than querying the raw files directly.
:::image-end:::

## Reuse prepared data without unnecessary copies

SQL analysts can read the curated tables through the SQL analytics endpoint while data scientists continue using Spark. The team doesn't need to load a warehouse solely to provide T-SQL reads. With suitable permissions, a warehouse in the same workspace can also query supported lakehouse tables through that endpoint.

The boundary is **read-only table data**, not an absence of SQL objects. Views, functions, and stored procedures can support SQL consumers, but they don't enable T-SQL writes to lakehouse tables. Power BI semantic models can also use Direct Lake over supported OneLake tables; that access doesn't route table data through the SQL endpoint.

Experiments introduce another decision: how to reuse production data without letting experimental writes disrupt it. Separate two responsibilities:

- **Protect shared inputs.** Use supported shortcuts to reference curated lakehouse or warehouse tables, granting only the source access experiments require.
- **Own experimental outputs.** Write features and predictions to a separate data science lakehouse. Separate outputs and permissions protect production data, but don't guarantee compute isolation when workloads share capacity.

## Weigh the Spark benefit against the alternatives

For this workload, mixed formats and Python-based preparation justify the lakehouse. The flexibility comes with responsibility: the team decides how files become tables and maintains the transformations, schemas, and validation that make those tables reliable.

Delta transactions protect changes within a table, but they don't meet the sales team's requirement for coordinated T-SQL writes across related tables. That requirement points toward a warehouse. If the main task instead becomes continuous event ingestion and time-window investigation, evaluate eventhouse rather than assuming notebook access makes the lakehouse the best fit.

The team also needs to test preparation times and concurrent reads against its capacity.

This recommendation follows from mixed formats, Python transformations, and shared reads. It changes if the sales team needs coordinated T-SQL updates across several analytical tables. That write requirement, rather than SQL familiarity alone, is the reason to evaluate a warehouse.

> [!TIP]
> The sales team now needs to update two related tables together through T-SQL. Why doesn't adding a stored procedure to the lakehouse SQL analytics endpoint meet that requirement?
