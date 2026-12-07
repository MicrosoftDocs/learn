Choose a migration method based on the source engine, target service, database size, compatibility, and acceptable downtime. A homogeneous migration keeps the engine family, such as SQL Server to Azure SQL Managed Instance. A heterogeneous migration changes engines, such as Oracle to Azure SQL, and requires schema and code conversion.

Don't assume that every source-target pair is supported by every migration tool. Check the [migration overview](/data-migration/sql-server/overview) and the [DMS supported scenarios](/azure/dms/resource-scenario-status) before you choose a workflow.

## Azure Database Migration Service

[Azure Database Migration Service](/azure/dms/dms-overview) supports specific source-target pairs and migration modes. Assessment and schema preparation can require separate tools. For example, SQL Server Migration Assistant (SSMA) converts supported non-SQL Server sources to Transact-SQL; DMS isn't a general-purpose Oracle-to-PostgreSQL schema converter.

For a SQL Server source, choose the migration mode supported by your target:

| Target | DMS migration modes |
| --- | --- |
| Azure SQL Database | Offline migration. Stop source writes for the migration and plan downtime. |
| Azure SQL Managed Instance | Offline or online migration. Online migration continuously restores backups before final cutover. |
| SQL Server on Azure Virtual Machines | Offline or online migration. Online migration continuously restores backups before final cutover. |

For an online migration, load the initial backup, keep the target synchronized with subsequent backups, and stop source writes for the final cutover. Verify synchronization and application readiness before you switch connection strings. Online migration reduces downtime; it doesn't eliminate the need for a tested cutover plan.

## Azure Migrate

Azure Migrate provides a centralized location to discover and assess on-premises servers, applications, and SQL Server databases. Its appliance supports discovery in VMware, Hyper-V, and physical environments.

For SQL workloads, Azure Migrate evaluates migration readiness and recommends an Azure SQL target and configuration. Performance-based assessments use collected utilization data, while as-on-premises assessments use the source configuration. Review the assumptions and collection period before you rely on sizing and cost estimates.

Deploy the Azure Migrate appliance and configure the required discovery credentials. The appliance collects inventory and performance information without installing agents on each discovered server.

:::image type="content" source="../media/module-04-plan-implement-final-01.png" alt-text="Screenshot of Azure Migrate project options in the Azure portal.":::

As shown above, the Azure Migrate experience can be kicked off from the portal to begin your migration process. The service consists of a unified migration platform, which provides a single portal to track your entire migration to Azure.

## SQL migration component in SSMS

The SQL migration component in SQL Server Management Studio (SSMS) is the recommended lightweight tool to assess your SQL Server estate and migrate to Azure SQL. It replaces the retired Data Migration Assistant (DMA) and Database Experimentation Assistant (DEA) tools.

Use SSMS 22 or later and install the **Hybrid and Migration** workload through Visual Studio Installer. In SSMS Object Explorer, right-click the SQL Server instance and select **Migrate SQL Server**. The component supports two modes:

- **Standalone mode**, for SQL Server instances that aren't Azure Arc-enabled.
- **Azure Arc-enabled mode**, which uses precomputed assessments from the Azure Arc migration readiness experience.

The SQL migration component provides:

- **Azure migration readiness assessment**, which produces an HTML report with target platform recommendations (Azure SQL Database, Azure SQL Managed Instance, or SQL Server on Azure VM) and any blocking issues.
- **Target sizing and pricing recommendations**, which help you compare supported Azure SQL deployment options alongside compatibility findings.
- **Data migration options**, including the Managed Instance link for near-zero downtime migrations, Azure Database Migration Service for large-scale migrations, and native backup and restore.

For more information, see [Migrate SQL Server to Azure SQL by using SSMS](/ssms/migrate/migrate-sql-server-azure-sql).

> [!NOTE]
> Data Migration Assistant (DMA) was retired on July 16, 2025, and Database Experimentation Assistant (DEA) was retired on December 15, 2024. Use the SQL migration component in SSMS for lightweight assessment and migration, and Azure Database Migration Service for large-scale migrations.

## Additional migration options supported

There are a number of different approaches to migrating databases to Azure SQL. These solutions were not designed primarily for performing migrations, but they can be used for that purpose. The technique you use for physically migrating your data will depend on the amount of downtime you can sustain during the migration process.

- [**Log Replay Service**](/azure/azure-sql/managed-instance/log-replay-service-overview?azure-portal=true). It's an online migration option to Azure SQL Managed Instance, and used when you need more control of your database migration project.

- [**Managed Instance link**](/azure/azure-sql/managed-instance/managed-instance-link-feature-overview?azure-portal=true). The Managed Instance link, using distributed availability groups, securely extends your data estate by replicating data almost instantly (online) from a hosted SQL Server instance to Azure SQL Managed Instance. With SQL Server 2022 and later, you can also replicate and fail back in the other direction, from Azure SQL Managed Instance to SQL Server.

- [**Native backup and restore**](/azure/azure-sql/managed-instance/restore-sample-database-quickstart?azure-portal=true). Restore SQL Server backups to a supported Azure SQL Managed Instance or SQL Server target. Azure SQL Database doesn't support restoring native SQL Server `.bak` files.

- [**Transactional replication**](/sql/relational-databases/replication/transactional/transactional-replication?azure-portal=true). Replicate supported tables and changes from SQL Server to a supported subscriber, including Azure SQL Database. This isn't a full-instance migration: plan schema preparation, keys, unsupported objects, and a final application cutover separately.

Learn more about [SQL data migration and assessment tools](/sql/sql-server/migrate/compare-sql-migration-tools).
