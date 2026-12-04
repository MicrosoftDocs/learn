Database compatibility level helps you separate a database engine upgrade from changes to query optimization behavior. Check both the application's vendor requirements and the compatibility levels supported by your Azure SQL target before migration.

## Distinguish engine version from compatibility level

Compatibility level is a per-database setting that controls certain Transact-SQL and query optimizer behaviors. It doesn't install an older engine or restore discontinued features. Most new Transact-SQL syntax isn't gated by compatibility level unless it can conflict with existing application code.

The [supported compatibility levels](/sql/t-sql/statements/alter-database-transact-sql-compatibility-level) depend on the target engine and, for Azure SQL Managed Instance, its update policy:

| Target | Compatibility-level consideration |
| --- | --- |
| SQL Server 2022 | Supports levels through 160. |
| SQL Server 2025 | Supports levels through 170, including lower supported levels such as 150 and 160. |
| Azure SQL Database | Supports level 170 and lower supported levels. An engine version string isn't a SQL Server product-version identifier. |
| Azure SQL Managed Instance | The SQL Server 2022 update policy supports levels through 160. The SQL Server 2025 and Always-up-to-date policies support level 170. |

Check the current level before you migrate:

```sql
SELECT name, compatibility_level FROM sys.databases;
```

## Plan a controlled compatibility-level change

For example, an application uses compatibility level 150 and its vendor certifies that level. SQL Server 2025 supports level 150, so you can retain it during migration and evaluate level 170 separately. This approach reduces the number of changes you troubleshoot at once.

Retaining a supported compatibility level limits changes to behaviors controlled by that setting. It doesn't protect against every engine breaking change, changed system objects, or discontinued functionality, and it doesn't guarantee identical elapsed time. Hardware, statistics, indexes, data distribution, and workload concurrency still affect performance.

Use a controlled validation sequence:

1. Check target support and application vendor requirements.
2. Capture representative workload results and a Query Store performance baseline.
3. Migrate while retaining the existing compatibility level where the target supports it.
4. Test a higher level in nonproduction and compare correctness, plans, CPU, I/O, and duration.
5. Apply the tested change through your normal release process and monitor for regressions.

Higher compatibility levels enable additional optimizer capabilities, including intelligent query processing features. Retaining an older level is a migration strategy, not a reason to skip future compatibility testing.

## Check servicing and lifecycle requirements

Compatibility level doesn't extend the support lifecycle of the engine you run. Check the [product lifecycle](/lifecycle/products/) and [Fixed Lifecycle Policy](/lifecycle/policies/fixed) for the applicable SQL Server release. Azure manages engine servicing for Azure SQL Database and Azure SQL Managed Instance, but you still validate application behavior and plan compatibility-level changes.