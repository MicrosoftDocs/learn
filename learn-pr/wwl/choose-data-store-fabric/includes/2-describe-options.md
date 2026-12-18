In our scenario, the retail teams need different results from their data. Before comparing products, separate three questions:

- What data arrives
- How the team changes it
- How quickly people need answers

A familiar query language matters, but it doesn't replace these requirements.

An analytical data store holds data for exploration, reporting, or monitoring rather than serving individual application transactions. Fabric's lakehouse, warehouse, and eventhouse address different analytical patterns. Your decision is about **the needs of each workload**, not which product is best overall.

## Three analytical data stores

Lakehouses and warehouses store tables in OneLake in Delta format, which combines Parquet data files with a transaction log. Eventhouse uses storage optimized for Kusto queries. To expose KQL database data as Delta tables to other Fabric engines, turn on **OneLake availability**. Don't assume every eventhouse table is already available through a shortcut.

| Data store | Primary use | Query language | Write pattern | Data types |
|---|---|---|---|---|
| **Lakehouse** | Flexible analytics and data engineering | Spark (Python, Scala, SQL, R) and T-SQL (read-only) | Batch via Spark notebooks, pipelines, dataflows | Structured, semi-structured, unstructured |
| **Warehouse** | Structured analytics and BI reporting | T-SQL, with a supported analytical SQL surface | Multi-table transactions via T-SQL, pipelines, dataflows | Structured |
| **Eventhouse** | Real-time analytics | KQL (Kusto Query Language) and T-SQL | Streaming ingestion and batch | Time-series, event, semistructured |

Each store is designed for a specific set of workload patterns, and no single store is ideal for every scenario. Many real-world solutions use multiple stores together, with each one handling the data pattern it's best suited for.

> [!NOTE]
> Fabric also includes **SQL database in Fabric** and **Cosmos DB in Fabric** for application and operational data needs. These stores also integrate with analytics, but evaluating operational database choices is outside this module's scope.

## How data stores connect through OneLake

Shared access can avoid unnecessary copies, but the access path must support the source, format, and permissions involved. Fabric provides several integration points:

- **Shortcuts** reference data without duplicating it. For example, a data science lakehouse can reference supported Delta tables in an engineering lakehouse or warehouse.
- **Cross-database queries** let a warehouse query other warehouses and lakehouse SQL analytics endpoints in the same workspace using three-part naming.
- **The SQL analytics endpoint** on a lakehouse exposes supported Delta tables for read-only T-SQL queries. It doesn't expose arbitrary files as SQL tables.

For example, the retail engineering team can maintain curated lakehouse tables while SQL analysts read them through the endpoint. **Needing SQL reads alone doesn't justify a warehouse.** A warehouse becomes a stronger choice when the team also needs to maintain analytical tables with T-SQL writes.

## Decision factors

The following diagram connects workload needs to candidate stores. Preparing mixed-format files with Spark points toward a lakehouse, whose curated tables can also support SQL reads, while coordinating T-SQL changes across related tables points toward a warehouse. When the main task is investigating events over time, eventhouse becomes a stronger candidate. These independent choices don't prescribe a pipeline through all three stores.

:::image type="complex" source="../media/data-store-decision-whiteboard.png" alt-text="Diagram comparing workload requirements and candidate data stores." lightbox="../media/data-store-decision-whiteboard.png":::
   Three columns connect workload needs to stores. Mixed formats and a Spark notebook lead to Lakehouse, with SQL reads available through its endpoint. Related tables and a commit-or-rollback choice lead to Warehouse. Sensor events and KQL investigation lead to Eventhouse. The columns aren't connected as a pipeline. The concluding message is to choose for each workload and reuse suitable data.
:::image-end:::

When you evaluate which data store to use for a specific scenario, consider these key factors:

- **Data format.** Is the data structured, semi-structured, or unstructured? Warehouses work best with structured data. Lakehouses handle all three. Eventhouses are optimized for time-series and semistructured event data.
- **Query language preference.** Does your team prefer T-SQL, Spark, or KQL? The warehouse supports T-SQL development and data modification. A lakehouse supports Spark and read-only T-SQL access to its tables. Eventhouse provides KQL for event and time-series analytics.
- **Write pattern.** Do related analytical tables need to change together? Among these three choices, the warehouse supports multi-table transactions through T-SQL. A lakehouse supports writes through Spark and Delta Lake. Eventhouse is optimized for append-heavy ingestion.
- **Team skills.** What tools and languages does your team know? SQL-first teams often prefer the warehouse. Teams with data engineering or data science skills lean toward the lakehouse and Spark notebooks. Teams handling operational monitoring and telemetry benefit from KQL expertise.
- **Workload type.** Is this batch analytics, real-time monitoring, or exploratory data science? Batch and BI workloads align with the warehouse. Exploratory and ML workloads align with the lakehouse. Streaming and time-series workloads align with the eventhouse.

> [!TIP]
> You don't have to choose just one. Many Fabric solutions use a lakehouse for data engineering and staging, a warehouse for curated BI-ready data, and an eventhouse for real-time monitoring. The right question isn't "which store should we use?" but "which store should we use for this specific workload?"

## Considerations when designing for AI usage

Start with **what the AI or machine learning task needs from the data**.

To forecast demand, the retail team needs sales history, product details, and known outcomes for training and evaluation. A **lakehouse** suits Spark-based preparation across mixed sources, but the team still needs to curate consistent training tables.

If that history already exists in curated warehouse tables, AI usage alone isn't a reason to copy it into a lakehouse. A **warehouse** suits SQL-managed, structured data; supported shared access can let notebooks reuse it. Base the choice on transformation and write requirements, not an assumption that ML data belongs in one store.

Adding recent inventory events changes the freshness and retention requirements. **Eventhouse** suits time-window analysis over these events, but a short retention period can remove examples needed for retraining. Decide whether its retention is sufficient or a separately retained lakehouse copy is justified.

Whichever access path the team chooses, preserve business definitions, source permissions, and data quality.

The decision factors narrow the retail recommendations: mixed files and Python point toward a lakehouse, coordinated SQL writes toward a warehouse, and sensor-event investigation toward an eventhouse. These are starting hypotheses to test against the workload, not guarantees about performance.

> [!TIP]
> A team asks for a warehouse because its analysts know SQL, but another team already maintains the required lakehouse tables. What additional requirement would justify creating a warehouse instead of reading through the lakehouse SQL analytics endpoint?
