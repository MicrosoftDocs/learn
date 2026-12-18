::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a8ee49d5-76b3-435a-be90-a51bffceb847]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

While many organizations initially migrate to Azure using IaaS offerings, the platform as a service (PaaS) provides extra benefits. With PaaS, the service handles installing and patching SQL Server, so you no longer need to perform these tasks. Consistency checks, backups, security, and performance tools are also included as part of the managed service.

[Azure SQL Managed Instance](/azure/azure-sql/managed-instance/sql-managed-instance-paas-overview?azure-portal=true) is a fully functional SQL Server instance that is nearly 100% compatible with your on-premises ecosystem. It includes features like SQL Agent, access to tempdb, cross-database queries, and common language runtime (CLR). This service uses the same infrastructure as Azure SQL Database and offers all the benefits of PaaS, such as automatic backups, automatic patching, and built-in high availability.

### Azure SQL Managed Instance capabilities

Azure SQL Managed Instance offers a seamless migration path for existing applications by enabling restores from on-premises backups. Unlike Azure SQL Database, which is designed for single database structures, SQL Managed Instance provides an instance that supports multiple user databases and access to system databases. It also includes features not available in Azure SQL Database, such as native cross-database queries, common language runtime (CLR), and the use of SQL Agent through the msdb system database.

When creating an Azure SQL Managed Instance, you can choose between two service tiers: Business Critical and General Purpose. These tiers align with the Azure SQL Database vCore model, as SQL Managed Instances are purchased using this model. The primary differences between the two tiers are that Business Critical includes In-Memory OLTP and provides a readable secondary, features not available in the General Purpose tier. Both tiers offer high availability, with the Business Critical tier using Always On Availability Groups for higher resilience. Additionally, both tiers allow for independent configuration of storage and compute resources.

### Managed Instance link

The Link feature provides hybrid capabilities by replicating databases from SQL Server instances to Azure SQL Managed Instance. It uses distributed availability groups, part of the Always On availability group technology, to replicate data. Transaction log records are replicated as part of these distributed availability groups.

Transaction log records on the primary instance can't be truncated until they're replicated to the secondary instance. Regular transaction log backups help reduce the risk of running out of space on your primary instance.

The Link feature can also be used as a hybrid disaster recovery solution, allowing you to fail over your SQL Server databases hosted anywhere to a database running on SQL Managed Instance. Additionally, you can use the Link feature to provide a read-only secondary database in SQL Managed Instance, offloading intensive read-only operations.

For more information about how to configure link feature for Azure SQL Managed Instance, see [Prepare environment for link feature - Azure SQL Managed Instance](/azure/azure-sql/managed-instance/managed-instance-link-preparation?azure-portal=true).

### Instance pool

Instance pools provide a cost-efficient way to migrate smaller SQL Server instances to the cloud. Instead of consolidating smaller databases into a larger managed instance, which requires extra governance and security planning, instance pools allow you to pre-provision resources based on your total migration needs and requirements.

Deploying a managed instance into an existing pool can take up to 10 minutes, whereas initial pool deployment can take up to 4.5 hours. All instances in a pool share the same virtual machine. Plan the subnet's IP address capacity based on the maximum number of instances you intend to deploy.

To learn how to deploy an instance pool for SQL Managed Instance, see [Deploy Azure SQL Managed Instance to an instance pool ](/azure/azure-sql/managed-instance/instance-pools-configure?azure-portal=true).

### High availability and Disaster recovery

Azure SQL Managed Instance, as a PaaS service, inherently provides high availability. A SQL managed instance without zone redundancy has a 99.99% availability Service Level Agreement (SLA), subject to the [SLA terms](https://azure.microsoft.com/support/legal/sla/azure-sql-sql-managed-instance/). The SLA provides service credits when availability falls below the applicable service level, not a guaranteed annual downtime limit. The architecture mirrors that of Azure SQL Database: the General Purpose tier uses storage replication for availability, while the Business Critical tier employs multiple replicas for enhanced resilience.

Azure SQL Managed Instance offers failover groups for disaster recovery, replicating all user databases from a primary managed instance to one secondary instance in a different Azure region. The secondary instance doesn't have to be in the paired region, although paired regions are recommended. Instance-level objects, such as logins and SQL Agent jobs, must be synchronized separately.

Similar to Azure SQL Database, auto-failover groups provide read-write and read-only listener endpoints, simplifying connection string management. If there's a failover, the application connection strings are automatically routed to the appropriate instance. However, these endpoints follow slightly different formats. For SQL Managed Instance, the read/write listener endpoint uses `<fog-name>.dns-zone.database.windows.net`, and the read-only listener endpoint uses `<fog-name>.secondary.dns-zone.database.windows.net`. For Azure SQL Database, the corresponding endpoints are `<fog-name>.database.windows.net` and `<fog-name>.secondary.database.windows.net`.

Both the primary and secondary managed instances must be within the same DNS zone. This ensures that the same multi-domain certificate can be used for client connection authentication between the instances in the failover group. You can specify a “DNS Zone Partner” through the Azure portal, PowerShell, or Azure CLI.

### Backups

Automatic backups are configured by default for Azure SQL Managed Instance. A key difference between Azure SQL Managed Instance and Azure SQL Database is that with SQL Managed Instance, you can manually create a copy-only backup of a database. These backups must be stored to a URL, as local storage access isn't permitted. Additionally, you can configure long-term retention (LTR) to retain automatic backups for up to 10 years in geo-redundant Azure Blob storage.

Database backups follow this schedule:

- **Full –** Once a week
- **Differential –** Every 12 or 24 hours
- **Transaction Log –** Every 5-10 minutes depending on transaction log usage

Restoring a database to an Azure SQL Managed Instance is similar to the process with Azure SQL Database. You can use Azure portal, PowerShell, or Azure CLI. Point-in-time restore supports a target instance in the same region, including another subscription in the same tenant. Geo-restore supports recovery in another region when geo-redundant backups are available. These operations restore individual databases, not the entire managed instance.

As with Azure SQL Database, you can't restore over an existing database. Restore to a new database with a different name, without dropping or renaming the existing database first. SQL Managed Instance supports a `RESTORE` command, which isn't possible with Azure SQL Database. However, as a PaaS service, there are some limitations:

- You must restore from a URL endpoint, as local drives aren't accessible.
- You can use the following options (in addition to specifying the database):
    - FILELISTONLY
    - HEADERONLY
    - LABELONLY
    - VERIFYONLY
- Backup files containing multiple log files can't be restored
- Backup files containing multiple backup sets can't be restored
- Backups containing active In-Memory OLTP objects can't be restored to General Purpose. Business Critical supports In-Memory OLTP within its resource limits.
- Backups containing FILESTREAM data can't be restored.

By default, databases in a managed instance are encrypted using [Transparent Data Encryption (TDE)](/sql/relational-databases/security/encryption/transparent-data-encryption?azure-portal=true) with a Microsoft-managed key. User-initiated copy-only backups aren't supported with service-managed TDE. Use customer-managed TDE or disable TDE before taking a copy-only backup. Restoring an encrypted SQL Server backup requires access to the certificate or asymmetric key used for encryption.

To learn the new features for Azure SQL Managed Instance, see [What's new in Azure SQL Managed Instance?](/azure/azure-sql/managed-instance/doc-changes-updates-release-notes-whats-new?azure-portal=true).

::: zone-end
