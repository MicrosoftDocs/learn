
Back up and restore on SQL Server PaaS offering work differently than on IaaS. Backups are generated automatically for Azure SQL Database, and Azure SQL Managed Instance. For SQL Managed Instance and non-Hyperscale SQL Database tiers, full backups are generally created weekly, differential backups every 12 or 24 hours, and transaction log backups approximately every 10 minutes, depending on activity and compute size. Hyperscale uses storage snapshots for backups. Geo-redundant backup storage is the default, but you can select other supported redundancy options. Locally redundant backups don't protect against the loss of their storage location, and locally redundant or zone-redundant backups don't support geo-restore. For service-specific details, see automated backups for [SQL Database](/azure/azure-sql/database/automated-backups-overview) and [SQL Managed Instance](/azure/azure-sql/managed-instance/automated-backups-overview).

## Database backup and restore for SQL Database

Database backups are an essential part of any business continuity and disaster recovery strategy because they help protect your data from corruption or deletion.

SQL Database can assist you to be compliant with mandatory backups for regulatory purposes with retention policies. Backup policies can be configured per database as shown in the following image:

:::image type="content" source="../media/module-77-high-availability-final-16.png" alt-text="Configuring automated backups for Azure SQL Database":::

If the logical server containing the database is deleted, its databases and point-in-time restore backups are also deleted. However, previously configured long-term retention (LTR) backups remain available for restoring databases to another server. After server deletion, use Azure CLI or PowerShell to view and restore those LTR backups. If only the database is deleted, you can restore it within its backup retention period. See [Restore a database from a backup](/azure/azure-sql/database/recovery-using-backups).

Both SQL Database, and SQL Managed Instance have a feature called Accelerated Database Recovery (ADR). This feature is enabled by default, and its purpose is to decrease the time it takes to deal with long running transactions so they don't affect the recovery time. Although Accelerated Database Recovery was developed for Azure and was originally an Azure-based feature, ADR was implemented in SQL Server 2019 as well.

> [!NOTE]
> You can't restore Azure SQL Managed Instance backups to Azure SQL Database.

Automated database backups are also avaialable on [Azure SQL Managed Instance](/azure/azure-sql/managed-instance/automated-backups-overview). SQL Server Database Engine backups are automatically managed by Microsoft, and stored on Microsoft-managed Azure Storage accounts.

### Point in time restore

To restore a database to a specific point in time on SQL Database, you can use either Azure portal, Azure PowerShell, Azure CLI, or REST API.

> [![Restoring a database on SQL Database through Azure portal](../media/restore-sql-database.png)](../media/restore-sql-database.png#lightbox)

The following image shows the SQL Database restore page on Azure portal, where you can restore a database to a specific point in time.

Restore in place isn't supported on SQL Database, and SQL Managed Instance. You need to make sure the destination database name doesn't already exist before attempting the restore operation. By default, point-in-time retention is seven days, and you can configure it from one to 35 days. Basic databases in SQL Database support one to seven days.

### Restore a deleted database

Both SQL Database, and SQL Managed Instance have a feature to restore a deleted database to the last point in time available before the `DROP DATABASE` took place. To recover a deleted database to the deletion time by using the Azure portal, open the server's overview page and select **Deleted databases**. Select a deleted database that you want to restore, and then enter the name for the new database that will be created with data restored from the backup.

> [![Restoring a deleted database on SQL Database through Azure portal](../media/restore-sql-database-deleted.png)](../media/restore-sql-database-deleted.png#lightbox)

The image shows how to restore a deleted database on SQL Database. The *deleted databases* page shows a list of deleted databases available to restore, the database deletion time in UTC, and the database creation time in UTC. Once you select the database, the *Create SQL Database - Restore database* page opens. On that page you find the earliest restore point in time available for the selected database.

## Database backup and restore for SQL Managed Instance

Azure manages backups for databases in SQL Managed Instance automatically, and they operate similar to SQL Database.

You can also manually back up, and restore databases with SQL Managed Instance using the same backup to URL/restore from URL functionality found in SQL Server covered earlier. That requires the use of credentials to access the Azure Blob Storage container. SQL Database doesn't support this feature.

You can only generate a `COPY_ONLY` backup since SQL Managed Instance is maintaining the log chain. Manual `COPY_ONLY` backups aren't supported for databases encrypted with service-managed transparent data encryption (TDE). Use automatic backups and point-in-time restore, or use customer-managed TDE for manual backups. See the [SQL Managed Instance backup restrictions](/azure/azure-sql/managed-instance/transact-sql-tsql-differences-sql-server#backup). For a database that meets these requirements, a sample backup statement is:

```sql
BACKUP DATABASE contoso
TO URL = 'https://myacc.blob.core.windows.net/mycontainer/contoso.bak' 
WITH COPY_ONLY
```

> [!NOTE]
> You can't restore Azure SQL Managed Instance backups to Azure SQL Database.
