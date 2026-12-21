The store recommendations now have clear reasons, but an integrated solution still needs decisions about shared access, retention, and isolation. Apply the decision criteria to four workloads in the retail organization.

> [!NOTE]
> For each workload, write down a recommended store, the requirement that drives the choice, and one condition that would change it. Then select the **Recommendation** tab to compare your reasoning. This is a decision exercise and doesn't require a Fabric environment.

## The business scenario

The following diagram connects the organization's 500 North American retail stores to four workloads that turn incoming data into dependable information and predictions. Although the teams share that goal, they need different processing patterns: data engineering cleans and validates sources, business intelligence (BI) coordinates sales updates, operations investigates inventory events, and data science explores data and trains machine-learning models. Grouping these needs helps the team evaluate each workload without prescribing a sequence or a separate store for each.

:::image type="complex" source="../media/retail-workloads-whiteboard.png" alt-text="Diagram of four analytical workloads across 500 retail stores." lightbox="../media/retail-workloads-whiteboard.png":::
   A group of shops labeled 500 retail stores sits at the center of four independent workload groups. Data engineering combines files and notebook preparation to clean and validate data. Business intelligence requires coordinated SQL updates. Inventory monitoring investigates events quickly. Machine learning involves exploration and training. No data store recommendations are shown.
:::image-end:::

## Workload 1: Data engineering

# [Scenario](#tab/scenario-de)

The data engineering team needs to build the analytics foundation. Here are its requirements:

- **Data sources:** Mirrored SQL databases, supplier CSV files, partner JSON APIs, legacy Parquet exports
- **Volume:** 5 TB of new data daily
- **Data formats:** Structured, semi-structured, and unstructured
- **Processing:** Batch transformations that clean and validate raw data into curated tables
- **Schema:** Source schemas change frequently as upstream systems evolve
- **Output:** Clean, validated tables that downstream analysts and data scientists can trust
- **Team skills:** Python and PySpark

Consider the decision factors: data format, write pattern, workload type, and team skills. **Which Fabric data store would you recommend?**

# [Recommendation](#tab/recommendation-de)

**Lakehouse.** Here's how the decision factors align:

| Factor | Requirement | Why lakehouse fits |
|--------|------------|-------------------|
| **Data format** | Structured, semi-structured, and unstructured | Lakehouse handles all three in its Tables and Files areas |
| **Write pattern** | Batch transformations | Spark notebooks provide distributed batch processing |
| **Workload type** | Data engineering | Built for ingest-transform-serve pipelines |
| **Team skills** | Python and PySpark | Native Spark notebook environment |

The lakehouse creates a SQL analytics endpoint that exposes supported Delta tables for read-only T-SQL queries. Load or transform files into supported Delta tables before expecting SQL access. A Power BI semantic model also needs configuration and permissions.

In the following diagram, CSV, JSON, and Parquet inputs remain in the lakehouse's raw Files area while Spark notebooks read them alongside mirrored SQL data, clean and validate the results, and write curated Delta tables. This separates retained inputs from reusable analytical results: Spark supplies processing outside the lakehouse storage boundary, and the raw and curated areas are preparation stages rather than separate stores to provision.

Once the tables are ready, SQL analysts can read them through the SQL analytics endpoint while a configured Power BI semantic model uses Direct Lake to read the supported OneLake tables directly, not through the endpoint. Both paths require suitable access, but neither requires another source copy solely to support a different reader.

:::image type="complex" source="../media/lakehouse-engineering-whiteboard.png" alt-text="Diagram of lakehouse data preparation and separate SQL and Direct Lake access paths." lightbox="../media/lakehouse-engineering-whiteboard.png":::
   CSV, JSON, and Parquet files feed raw Files inside a lakehouse storage boundary. An external Spark notebook reads those files and a separate mirrored SQL source, then writes curated Delta tables inside the lakehouse. The tables branch to a SQL analytics endpoint for read-only SQL and separately to a Power BI semantic model using Direct Lake. A reminder calls for access and semantic model configuration.
:::image-end:::

> [!TIP]
> Which requirement would change this recommendation: a new CSV source or a need to maintain related tables through T-SQL transactions? Explain the difference.

---

## Workload 2: Business intelligence

# [Scenario](#tab/scenario-bi)

With curated data now available from the engineering lakehouse, the BI team needs executive dashboards and operational reports. Its requirements are:

- **Data modeling:** Star schemas with fact and dimension tables
- **Update pattern:** Slowly changing dimensions that require daily in-place updates (price changes, address corrections)
- **Write operations:** Must support UPDATE, DELETE, and MERGE across multiple tables with transactional consistency
- **Reporting:** Subsecond Power BI dashboard performance for hundreds of business users
- **Data access:** Need to read curated tables from the engineering lakehouse without copying data
- **Team skills:** SQL Server experience using stored procedures, views, and complex joins

The engineering lakehouse's SQL analytics endpoint is read-only, so it can't support the write operations this team needs. **Which Fabric data store would you recommend?**

# [Recommendation](#tab/recommendation-bi)

**Warehouse.** Here's how the decision factors align:

| Factor | Requirement | Why warehouse fits |
|--------|------------|-------------------|
| **Data format** | Structured dimensional model | Warehouse enforces schemas on write |
| **Write pattern** | UPDATE, DELETE, MERGE with multi-table transactions | Supported T-SQL DML with multi-table ACID transactions |
| **Workload type** | BI reporting and dimensional modeling | Optimized for star schema queries |
| **Team skills** | SQL Server expertise | Familiar T-SQL concepts, subject to Fabric's supported surface |

The following diagram shows how the sales team can reuse curated engineering data before loading its own reporting tables. When both items are in the same workspace and permissions allow access, a cross-database query reads the lakehouse source without copying it. Loading those results into warehouse-owned fact and dimension tables, however, **does materialize data** that the team must maintain.

Because warehouse key constraints aren't enforced, the team validates uniqueness and relationships during the load while a multi-table transaction coordinates the table changes. A Power BI semantic model can then consume the resulting tables through Direct Lake, although dashboard performance still needs testing against representative volumes and concurrency.

:::image type="complex" source="../media/warehouse-reporting-whiteboard.png" alt-text="Diagram of shared source reads, a warehouse-owned load, and Direct Lake reporting." lightbox="../media/warehouse-reporting-whiteboard.png":::
   Curated engineering lakehouse tables feed a cross-database query under same-workspace and permission requirements. A distinct load step materializes results in warehouse-owned fact and dimension tables. A validation check covers keys, and a transaction groups the warehouse changes. The resulting star schema connects through Direct Lake to a Power BI semantic model.
:::image-end:::

> [!TIP]
> If the BI team only reads the existing curated tables and no longer needs T-SQL writes, what reason remains for maintaining a separate warehouse?

---

## Workload 3: Real-time inventory monitoring

# [Scenario](#tab/scenario-rt)

The operations team needs to monitor inventory across 500 stores in real time. Its requirements are:

- **Data source:** Point-of-sale systems generating 50,000 events per second, continuously
- **Data pattern:** Append-only events with timestamps (transactions, inventory changes)
- **Query pattern:** Time-window analysis like "which stores sold more than 50 units of Product X in the last 15 minutes?"
- **Latency:** Stockout risks must be detected within seconds, not hours
- **Visualization:** Dashboards that auto-refresh every few seconds
- **Historical data:** Older events should be available for long-term trend analysis in another store

Streaming ingestion alone doesn't decide the store because lakehouses also support streaming patterns. The distinguishing requirement is interactive investigation of high-volume, time-stamped events. **Which Fabric data store would you recommend?**

# [Recommendation](#tab/recommendation-rt)

**Eventhouse.** Here's how the decision factors align:

| Factor | Requirement | Why eventhouse fits |
|--------|------------|-------------------|
| **Data format** | Time-series event data | Automatic indexing and partitioning |
| **Write pattern** | Continuous streaming ingestion | Optimized for high-throughput, append-heavy events |
| **Workload type** | Real-time monitoring | Near real-time query performance on high-granularity data |
| **Query language** | Time-window analysis | KQL provides native time-series operators |

The following diagram shows how routing the same point-of-sale events to two destinations supports both current monitoring and historical analysis. Eventstream sends events to an eventhouse for KQL time-window investigation in a Real-Time Dashboard and to a lakehouse for independently retained history. Because both receive events from Eventstream, the historical copy doesn't depend on archiving data out of the eventhouse; the team must still plan retention and validate ingestion-to-dashboard latency.

:::image type="complex" source="../media/eventstream-routing-whiteboard.png" alt-text="Diagram of Eventstream routing events to live monitoring and independently retained history." lightbox="../media/eventstream-routing-whiteboard.png":::
   Point-of-sale systems feed Eventstream, which ingests and routes events. One arrow leads to Eventhouse, KQL queries, and a Real-Time Dashboard for time-window investigation. A separate arrow leads directly from Eventstream to a lakehouse labeled separately retained history. A note calls for independent retention planning. No arrow routes the lakehouse copy through Eventhouse.
:::image-end:::

> [!TIP]
> If the team instead exposes KQL data through OneLake availability, what happens to that exposed history when the KQL retention period expires?

---

## Workload 4: Machine learning

# [Scenario](#tab/scenario-ml)

The data science team needs predictive models for customer churn and product recommendations. Its requirements are:

- **Data sources:** Transaction history from the warehouse, curated datasets from the engineering lakehouse, and external economic indicators
- **Processing:** Distributed feature engineering across 100+ GB datasets
- **Tools:** Python, scikit-learn, pandas, and Spark MLlib
- **Isolation:** Experiments involve frequent schema changes and failed runs that must not affect production data pipelines
- **Output:** Trained models and feature sets that other teams can access for reporting

The team needs the same Spark and Python capabilities as the engineering lakehouse, but can't risk disrupting production pipelines. **What would you recommend?**

# [Recommendation](#tab/recommendation-ml)

**A separate data science lakehouse with controlled source access.** It separates experimental outputs from production data. Compute isolation is a separate decision: items in different workspaces can still compete when they use the same capacity.

| Factor | Requirement | Why a dedicated lakehouse fits |
|--------|------------|-------------------------------|
| **Data format** | Mixed structured data from multiple sources | Lakehouse handles diverse formats |
| **Write pattern** | Experimental, iterative batch processing | Spark notebooks with schema-on-read flexibility |
| **Workload type** | Data science and ML | Native Python and Spark MLlib environment |
| **Isolation** | Protect production data and processing | Separate outputs and permissions, plus a capacity plan when compute isolation is required |

The following diagram shows how experiments can reuse production history while keeping their outputs separate. Shortcuts reference supported engineering lakehouse and warehouse tables under the source permissions, while external indicators are loaded as an additional input. Spark notebooks combine these inputs for training and write new feature and prediction tables to the data science lakehouse, rather than modifying the production sources.

Granting only the source access experiments require helps protect the shared inputs, while publishing supported output tables makes the results available for SQL analysis or Power BI semantic models. These data boundaries don't provide dedicated compute, so capacity needs a separate plan.

:::image type="complex" source="../media/lakehouse-data-science-whiteboard.png" alt-text="Diagram of controlled source access, separate experimental outputs, and capacity planning." lightbox="../media/lakehouse-data-science-whiteboard.png":::
   Engineering lakehouse tables and warehouse transaction history connect by shortcuts to shared references in a data science lakehouse. Locks mark source permissions. External indicators load into the lakehouse. A Spark notebook outside the storage boundary reads shared references, produces trained models, and writes feature and prediction tables. A separate SQL and Power BI analysis icon represents use of published outputs. Warnings distinguish separate outputs from compute isolation and call for capacity planning.
:::image-end:::

> [!TIP]
> Would moving the experimental lakehouse to another workspace on the same capacity guarantee that it can't slow production work? Explain which resource boundary still needs evaluation.

---

## How the complete solution fits together

Compare the four recommendations with your notes. A successful recommendation names the store, ties it to a required processing pattern, and identifies the relevant access or isolation boundary. A product name without that reasoning isn't enough.

Data flows through the solution in a clear path:

1. The **engineering lakehouse** ingests raw data from all sources and produces curated Delta tables.
2. The **warehouse** queries curated source tables and loads its own fact and dimension tables when T-SQL maintenance requires them.
3. An **eventstream** routes point-of-sale events to the **eventhouse** for real-time monitoring and to the **lakehouse** for historical analysis.
4. The **ML lakehouse** reads from both the warehouse and engineering lakehouse via shortcuts to train models.
5. **Power BI** connects to warehouse and lakehouses with Direct Lake. **Real-Time Dashboards** query eventhouse with KQL.

The key integration patterns:

| Pattern | What it does |
|---------|-------------|
| **OneLake shortcuts** | ML lakehouse reads directly from engineering lakehouse and warehouse without duplicating data |
| **Cross-database queries** | Warehouse reads accessible lakehouse tables in the same workspace through three-part naming (`lakehouse.schema.table`) |
| **Eventstreams** | Route events from the same source to both eventhouse and lakehouse simultaneously |
| **Direct Lake** | A configured Power BI semantic model reads supported OneLake tables without a full import copy; framing refreshes still determine the data it sees |

This scenario justifies multiple stores because it has different write and query requirements. A simpler workload might need only one. Add a store when an unmet requirement justifies its maintenance and integration cost, not because every architecture needs all three types.

> [!NOTE]
> The organization's operational databases serve individual application transactions. Supported database mirroring can replicate their data into OneLake for analytics, but source prerequisites, limitations, and operational impact still need evaluation.

> [!TIP]
> Revisit a real workload you know. Which requirement justifies its current data store, and which extra store or copy could the team avoid without losing a needed capability?
