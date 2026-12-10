[Microsoft Fabric](/fabric/get-started/microsoft-fabric-overview?azure-portal=true) is a unified analytics platform that brings together data integration, data engineering, data warehousing, data science, real-time analytics, and business intelligence. For SQL Server 2025, [mirroring in Microsoft Fabric](/fabric/database/mirrored-database/overview?azure-portal=true) provides a hybrid capability that enables near real-time replication of your on-premises or cloud SQL Server data directly into Fabric's [OneLake](/fabric/onelake/onelake-overview?azure-portal=true).

Mirroring in Microsoft Fabric represents a modern approach to hybrid analytics, offering integration between your operational databases and analytical workloads without the complexity of traditional ETL processes.

## Discover how mirroring in Fabric works

Mirroring in Fabric is a low-latency, low-cost replication solution that continuously replicates data from SQL Server into OneLake, Microsoft Fabric's unified data lake. SQL Server 2025 uses the built-in [Fabric mirroring change feed](/fabric/mirroring/sql-server?azure-portal=true) feature to efficiently track and replicate data changes, and requires Azure Arc connectivity via the Azure Extension for SQL Server. (For SQL Server 2016 through 2022, mirroring uses the [Change Data Capture (CDC)](/sql/relational-databases/track-changes/about-change-data-capture-sql-server?azure-portal=true) feature instead.)

Key capabilities include near real-time replication, a shared analytical copy in OneLake's open [Delta Lake](/azure/databricks/delta/?azure-portal=true) format, and simplified management without custom ETL pipelines. Replication latency and infrastructure requirements depend on the workload and connectivity. In SQL Server 2025, a DDL change restarts the affected table's snapshot and reseeds its data; review the [mirroring limitations](/fabric/mirroring/sql-server-limitations) before making schema changes.

## Explore the architecture

Mirroring connects your SQL Server 2025 instance to Fabric's unified analytics platform. The Mirroring service monitors your SQL Server for changes using change feed technology integrated into the database engine. Changes are continuously captured and replicated to OneLake, where data is stored in open Delta Lake format.

Once in OneLake, all Fabric capabilities can access the mirrored data including Power BI for reporting and dashboards, Data Engineering with Spark notebooks and pipelines, Data Warehouse through SQL analytics endpoints, Data Science and Machine Learning workloads, and Real-time Analytics using KQL.

## Identify key benefits

By mirroring SQL Server 2025 data into Microsoft Fabric, you gain access to an analytics ecosystem:

- **Power BI integration**: Build real-time dashboards and reports directly on mirrored data
- **Data lakehouse capabilities**: Combine structured SQL Server data with unstructured data from other sources
- **Advanced analytics**: Use Spark, Python, R, and SQL for data engineering and data science
- **AI and ML integration**: Leverage [Azure OpenAI](/azure/ai-services/openai/overview?azure-portal=true) and other AI services with your operational data

### Simplify hybrid architecture

Fabric Mirroring eliminates many traditional hybrid data challenges. Replication is automatic without custom [SQL Server Integration Services](/sql/integration-services/sql-server-integration-services?azure-portal=true) (SSIS) packages. A gateway can still be required for connectivity. Schema changes can trigger a new snapshot, and you can use Fabric's security model with Microsoft Entra ID integration.

The solution minimizes impact on your source SQL Server while providing cost-effective storage optimized for analytics workloads. Analytics workloads don't compete with operational database resources, and Delta Lake provides automatic data optimization and compaction.

## Compare Mirroring with other hybrid options

Understanding when to use different SQL Server 2025 hybrid features helps you choose the right solution:

| Feature | Primary Use Case | Latency | Best For |
|---------|-----------------|---------|----------|
| **Fabric Mirroring** | Real-time analytics and reporting | Seconds | Modern analytics, Power BI, data science |
| **Managed Instance Link** | Disaster recovery and migration | Depends on replication and commit mode | Business continuity, cloud migration |

> [!TIP]
> Many organizations use multiple hybrid features together. For example, use Fabric Mirroring for analytics, Azure SQL Managed Instance Link for disaster recovery, and Azure Arc for unified management.

## Configure mirroring

Before setting up Fabric Mirroring for SQL Server 2025, ensure the following prerequisites are met: SQL Server 2025 must be connected to Azure via Azure Arc with the Azure Extension for SQL Server installed; you need a Member or Admin role in the Fabric workspace (the Contributor role lacks the required Reshare permission needed during mirrored database creation); and the dedicated Fabric login on SQL Server requires `SELECT`, `ALTER ANY EXTERNAL MIRROR`, `VIEW DATABASE PERFORMANCE STATE`, and `VIEW DATABASE SECURITY STATE` permissions in the source database, plus membership in the `##MS_ServerStateReader##` server role. For SQL Server instances behind a firewall or on a private network, set up an [on-premises data gateway](/data-integration/gateway/service-gateway-onprem?azure-portal=true) or [virtual network data gateway](/data-integration/vnet/overview?azure-portal=true) to connect Fabric to your SQL Server instance.

> [!IMPORTANT]
> Fabric Mirroring for SQL Server 2025 is supported for on-premises instances only. It is currently not supported for SQL Server 2025 instances running in an Azure Virtual Machine or on Linux.

To set up mirroring, open a workspace with a Fabric capacity in the Microsoft Fabric portal. Select **New item**, then **Mirrored SQL Server database**. Enter a name, select **Create**, and choose **SQL Server database** as the source. Configure the connection using the server, source database, credentials, and gateway.

Select the tables to replicate, then follow the final steps in the [SQL Server mirroring tutorial](/fabric/mirroring/sql-server-tutorial) to start and monitor replication.

Once mirroring is configured, you can monitor replication status through the mirroring dashboard, view replicated data through SQL analytics endpoint or Spark, pause and resume mirroring as needed for maintenance, and benefit from automatic schema synchronization with built-in diagnostics and error reporting.

## Access mirrored data in Fabric

After your SQL Server 2025 data is mirrored to OneLake, you can:

### Build Power BI reports

```powerbi
// Connect to the SQL analytics endpoint
let
    Source = Sql.Database("your-workspace.datawarehouse.fabric.microsoft.com", "DatabaseName")
in
    Source
```

### Query with Spark (Python)

```python
# Access mirrored data using Spark
df = spark.read.format("delta").load("Tables/YourTableName")
df.show()
```

### Use SQL analytics endpoint

```sql
-- Query mirrored data using T-SQL
SELECT 
    CustomerID,
    OrderDate,
    TotalAmount
FROM MirroredDatabase.Sales.Orders
WHERE OrderDate >= DATEADD(day, -7, GETDATE())
```

Or use Spark to join SQL Server data with other sources:

```python
# Join SQL Server data with other lakehouse data
sql_data = spark.read.format("delta").load("Tables/Customers")
other_data = spark.read.format("parquet").load("Files/ExternalData")

joined_data = sql_data.join(other_data, "CustomerID")
```

## Apply best practices

Start small by beginning with critical tables and expand based on success. Consider data volume when planning, as large initial snapshots may take time. Ensure adequate network bandwidth for initial load and ongoing changes, and mirror only tables needed for analytics to optimize storage and performance.

For performance optimization, use [partitioning strategies](/sql/relational-databases/partitions/partitioned-tables-and-indexes?azure-portal=true) in SQL Server for better replication performance and ensure proper indexing to improve change tracking efficiency. Monitor replication lag and set up alerts for delays, and schedule intensive operations during off-peak hours.

Security is critical in hybrid scenarios. Use Microsoft Entra ID for centralized identity management, implement [row-level security](/fabric/data-warehouse/row-level-security?azure-portal=true) policies in Fabric to control data access, ensure TLS/SSL for data transmission, and monitor who accesses mirrored data using Fabric's audit logs. Remember that Fabric Mirroring is one-way replication, so have a plan for source recovery, and document which reports and analytics depend on mirrored data.

## Explore common use cases

Organizations use Fabric Mirroring to create near real-time dashboards for sales performance, inventory monitoring, customer service, and manufacturing. Change capture and initial snapshots still consume source resources, so monitor their impact on production workloads.

The hybrid data lakehouse pattern combines operational SQL Server data with other data sources, merging transactional data with IoT sensor data, integrating on-premises data with cloud-based systems, and creating a unified view across multiple SQL Server instances.

Data scientists leverage Fabric Mirroring for advanced analytics and machine learning, building customer churn prediction models using real-time transaction data, predictive maintenance with current equipment telemetry, fraud detection on near real-time transaction streams, and recommendation engines with up-to-date user behavior.

Organizations also use mirroring as part of cloud migration strategy to test analytics workloads in the cloud while keeping production on-premises, validate performance and costs before full migration, train teams on Fabric capabilities with production-like data, and enable phased migration with continuous validation.
