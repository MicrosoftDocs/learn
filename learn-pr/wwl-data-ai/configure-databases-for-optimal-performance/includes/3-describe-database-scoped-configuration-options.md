SQL Server has always offered configuration options at the database level. For example, the recovery model has traditionally been a database setting. As more complex features have been introduced, extra options have been added. Many of these options are linked to the database's compatibility level, which is also a database-level configuration setting. These configuration options can be categorized into two groups, with a minor distinction.

- Options configured by the `ALTER DATABASE SCOPED CONFIGURATION` syntax in T-SQL

- Options configured by the `ALTER DATABASE` syntax in T-SQL

There's no significance to the different ways to set these options. Options that are set using `ALTER DATABASE` include:

- **Database recovery model –** Whether the database is in full or simple recovery model

- **Automatic tuning option –** Whether to enable the force last good plan

- **Auto create and update statistics –** Allows the database to create and update statistics and allows for the option of asynchronous statistics updates

- **Query store options –** The Query Store options are configured here

- **Snapshot isolation –** You can configure snapshot isolation and read committed snapshot isolation

The above settings are a subset of the configurable options.

Many options previously configured on the server can now be configured at the database level. Some of the options include:

- **Maximum Degree of Parallelism –** Allows for a database to configure its own MaxDOP setting and override the server’s setting.

- **Legacy Cardinality Estimation –** Allows for the database to use the older cardinality estimator. Some queries may have degraded performance under the newer cardinality estimator, and may benefit from it. You should note that if you use this option with a newer compatibility level, you can still get the benefits of Intelligent Query Processing in compatibility level 140, 150, or 160.

- **Last Query Plan Stats –** Enables collection of the last known actual execution plan through `sys.dm_exec_query_plan_stats`. This opt-in feature is available in SQL Server 2019 and later, Azure SQL Database, and Azure SQL Managed Instance; it isn't restricted to compatibility level 150.

- **Optimize for Ad Hoc Workloads –** Uses the optimizer to store a stub query plan in the plan cache. This can help reduce the size of the plan cache for workloads that have numerous single use queries.

## Database compatibility level

Each database has its own compatibility level, which controls the behavior of the query optimizer for that database.

You can manage this setting when upgrading SQL Server to ensure that your queries have similar execution plans to the older version.

Microsoft supports running on an older compatibility level for an extended period. You should upgrade to a newer compatibility level if possible, as many of the new features in Intelligent Query Processing are only available in compatibility level 140, 150, or 160.
