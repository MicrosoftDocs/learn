Frequent inserts, updates, and deletes can leave a Delta table with many small Parquet files. Spark spends time opening and scheduling work for each file, so queries can slow down even when the total data volume is manageable. You can use optimized writes and table maintenance to control file size and balance ingestion cost against query performance.

You don't need to configure every optimization when you create a table. In Fabric Runtime 2.0 and later, adaptive target file size and file-level compaction targets are enabled by default. These settings help maintenance operations adjust file sizes as a table grows and avoid unnecessary recompaction. You can start with these defaults and consider additional settings when your ingestion pattern, query performance, or recovery requirements give you a reason to change them.

The following examples use PySpark notebook cells. You can call `spark.sql()` from PySpark to set table properties and run SQL maintenance commands.

## Reduce small files during ingestion

Optimized writes reorganize data partitions before writing them to a Delta table, helping produce fewer, larger files. This reduces the file-management overhead of later queries and can reduce the need for manual `repartition()` or `coalesce()` calls before a write.

![Diagram showing how Optimize Write writes fewer large files.](../media/optimize-write.png)

You should consider optimized writes when frequent small inserts or updates create many small files. For example, a partitioned sales table that receives small batches throughout the day can benefit from better-sized files. The additional shuffle adds processing time, so you should compare ingestion latency and query performance before applying the setting broadly.

Defaults depend on the Fabric runtime and resource profile, and session settings can override table settings. You can request optimized writes for a specific table by setting its table property:

```python
spark.sql("""
ALTER TABLE products
SET TBLPROPERTIES ('delta.autoOptimize.optimizeWrite' = 'true')
""")
```

This setting affects future writes. It doesn't compact files already in the table.

## Improve reads after repeated loads

If repeated product loads leave many small files and catalog queries slow down, you can use `OPTIMIZE` to consolidate those files. Unlike optimized writes, which act before data is written, `OPTIMIZE` works on files already stored in the table.

![Diagram showing how Optimize consolidates Parquet files.](../media/optimize-command.png)

You can run `OPTIMIZE` from PySpark by using `spark.sql()`, or from a table's **Maintenance** menu in Lakehouse explorer:

```python
spark.sql("OPTIMIZE products")
```

### Improve read performance with V-Order

V-Order reorganizes the layout, encoding, and compression within Parquet files and can make queries faster, especially for read-heavy workloads. It remains compatible with the open-source Parquet format, so other Parquet engines can read the files.

The tradeoff is additional processing during writes, which can increase ingestion and transformation time. V-Order is disabled by default in newly created Fabric workspaces to favor write performance. Optimized writes and compaction don't replace it: those features control file size, while V-Order improves the layout within files.

You should consider V-Order for tables that support repeated queries or dashboard reads, where faster reads can justify the additional write cost. For staging data that you write once and read only briefly, leaving it disabled can reduce ingestion time. You can compare read performance and processing cost with representative data to decide which configuration fits your workload.

For a products table that supports frequently viewed dashboards, you can request V-Order for future writes through a table property. Session settings can also affect the write behavior.

```python
spark.sql("""
ALTER TABLE products
SET TBLPROPERTIES ('delta.parquet.vorder.enabled' = 'true')
""")
```

Changing the property doesn't reorganize existing files. You can apply V-Order to those files during maintenance:

```python
spark.sql("OPTIMIZE products VORDER")
```

![Screen picture of table maintenance with V-order selected](../media/table-maintenance-v-order.png)

### Reduce scanning for selective queries

If catalog queries frequently filter by `Category` and `ProductID`, you should consider Z-Order when those filters select a small portion of a large table. Z-Order groups rows with similar values into the same files, helping queries skip files that don't contain matching values.

```python
spark.sql("OPTIMIZE products ZORDER BY (Category, ProductID)")
```

Z-Order isn't a different storage format or a replacement for V-Order. Z-Order helps reduce the files scanned, while V-Order improves the layout within files. You can use them together, but reorganizing the data adds maintenance cost. If queries read most of the table anyway, you might gain little from Z-Order.

## Balance recovery needs and storage use

The `VACUUM` command enables you to remove obsolete data files.

Every time an update or delete is done, a new Parquet file is created and an entry is made in the transaction log. Old Parquet files are retained to enable time travel, which means that Parquet files accumulate over time.

The `VACUUM` command removes obsolete Parquet data files, but not current data files or transaction logs. After those files are removed, table versions that depend on them are no longer available for time travel.

![Diagram showing how vacuum works.](../media/how-vacuum-works.png)

You should consider business recovery requirements to determine how long to set your retention period. By default, the threshold is set to seven days (168 hours). For example, a team that needs two weeks to investigate a reporting issue can retain obsolete files for 14 days, provided the required transaction history is also available.

Long-running transactions and streaming interruptions also affect how long files remain necessary. A shorter retention period reduces storage use, but can remove files that readers, writers, or recovering streams still need. Retention periods under seven days are rejected by default. Although you can explicitly disable the safety check, you should only consider doing so after assessing these risks. For more information, see [Vacuum retention settings](/fabric/data-engineering/lakehouse-table-maintenance#vacuum-retention-settings).

You can run `VACUUM` from a table's **Maintenance** menu in Lakehouse explorer or schedule it by using a Fabric notebook.

![Screen picture showing the table maintenance options.](../media/table-maintenance-vacuum.png)

For the 14-day recovery example, you can run `VACUUM` from PySpark with a retention threshold of 336 hours:

```python
spark.sql("VACUUM products RETAIN 336 HOURS")
```

`VACUUM` commits to the Delta transaction log, so you can view previous runs in `DESCRIBE HISTORY`.

```python
spark.sql("DESCRIBE HISTORY products").show()
```

## Partitioning Delta tables

Delta Lake allows you to organize data into partitions. This might improve performance by enabling *data skipping*, which boosts performance by skipping over irrelevant data objects based on an object's metadata.

Consider a situation where large amounts of sales data are being stored. You could partition sales data by year. The partitions are stored in subfolders named "year=2021", "year=2022", etc. If you only want to report on sales data for 2024, then the partitions for other years can be skipped, which improves read performance.

Partitioning of small amounts of data can degrade performance, however, because it increases the number of files and can exacerbate the "small files problem."

Use partitioning when:

* You have very large amounts of data.
* Tables can be split into a few large partitions.

Don't use partitioning when:

* Data volumes are small.
* A partitioning column has high cardinality, as this creates a large number of partitions.
* A partitioning column would result in multiple levels.

![Diagram showing partitioning by one or more columns.](../media/partitioning.png)

Partitions are a fixed data layout and don't adapt to different query patterns. When considering how to use partitioning, think about how your data is used, and its granularity.

In this example, a DataFrame containing product data is partitioned by Category:

```python
df.write.format("delta").partitionBy("Category").saveAsTable("partitioned_products")
```

In the Lakehouse Explorer, you can see the data is a partitioned table.

* There's one folder for the table, called "partitioned_products."
* There are subfolders for each category, for example "Category=Bike Racks", etc.

![Screen picture of the lakehouse explorer and the product file partitioned by category.](../media/explorer-partitioned-table.png)

Alternatively, you can create a similar partitioned table in a Spark SQL notebook cell:

```SQL
%%sql
CREATE TABLE partitioned_products (
    ProductID INTEGER,
    ProductName STRING,
    Category STRING,
    ListPrice DOUBLE
)
PARTITIONED BY (Category);
```
