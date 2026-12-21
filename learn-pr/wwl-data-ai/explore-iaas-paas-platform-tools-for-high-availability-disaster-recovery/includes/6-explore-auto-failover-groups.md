An auto-failover group is an availability feature that can be used with both Azure SQL Database and Azure SQL Managed Instance. Auto-failover groups let you manage how databases are replicated to another region, and let you manage how failover could happen. The name assigned to the auto-failover group must be unique within the *.database.windows.net domain. SQL Managed Instance only supports one auto-failover group.

Auto-failover groups provide AG-like functionality called a listener, which allows both read-write and read-only activity. This functionality can be seen in the following image which is slightly different than the one for active geo-replication. There are two different kinds of listeners: one for read-write and one for read-only traffic. Behind the scenes in a failover, DNS is updated so clients are able to point to the abstracted listener name and not need to know anything else. The database server containing the read-write copies is the primary, and the server that is receiving the transactions from the primary is a secondary.

:::image type="content" source="../media/module-77-high-availability-final-14.png" alt-text="Auto-Failover Groups for Azure SQL Database and Azure SQL Managed Instance":::

Auto-failover groups have two different policies that can be configured.

- **Automatic –** With a Microsoft-managed failover policy, Azure can initiate a forced failover during a qualifying regional outage after the configured grace period. A customer-managed policy leaves the failover decision to you.
- **Read-Only –** By default, failover of the read-only listener is disabled. Read-only sessions can't connect while the secondary is unavailable. You can enable read-only listener failover to route those sessions to the primary, but that traffic can affect the primary's performance.

Failover can be performed manually even if automatic failover is allowed. Depending on the type of failover, there could be data loss. Unplanned failover could result in data loss if forced and the secondary isn't fully synchronized with the primary. Configuring GracePeriodWithDataLossHours sets the minimum time Azure waits before initiating a Microsoft-managed forced failover. The grace period can't be less than one hour, and the actual failover can occur later. Increasing the grace period doesn't guarantee a lower RPO because replication might be interrupted during the outage. A planned failover synchronizes the replicas before switching roles and avoids data loss when the primary is accessible. For details, see the failover group guidance for [SQL Database](/azure/azure-sql/database/failover-group-sql-db) and [SQL Managed Instance](/azure/azure-sql/managed-instance/failover-group-sql-mi).

One auto-failover group can contain one or more databases. The database size and edition are the same on both the primary and secondary. The database is created automatically on the secondary through a process called seeding. Depending on the size of the database, this may take some time. Ensure that you plan accordingly and that you take into account things like the speed of the network.

## Geo-replication and auto-failover groups

After you choose a service tier (and consider Availability Zones as applicable), you can consider some other options for getting read-scale or the ability to fail over to another region: geo-replication and auto-failover groups. In SQL Server on-premises, configuring either of these options is something that would take planning, coordination, and time.

Azure SQL has simplified the process significantly. Both geo-replication and auto-failover groups can be set up effortlessly with just a few selections in the Azure portal or a few commands in PowerShell/Azure CLI.

Here are some considerations to help you decide if geo-replication or auto-failover groups are best for your scenario:

| Features                                    | Geo-replication | Failover groups |
|---------------------------------------------|-----------------|-----------------|
| Automatic failover                          | No              | Yes             |
| Fail over multiple databases simultaneously | No              | Yes             |
| User must update connection string after failover | Yes             | No              |
| SQL Managed Instance support                | No              | Yes             |
| Can be in same region as primary            | Yes             | SQL Database: Yes (preview); SQL Managed Instance: No |
| Multiple replicas                           | Yes             | SQL Database: Yes (preview); SQL Managed Instance: No |
| Supports read-scale                         | Yes             | Yes             |

For Azure SQL Database, multiple secondaries for failover groups is a preview feature that supports up to four secondary servers in the same or different regions. This preview isn't recommended for production workloads. It doesn't apply to Azure SQL Managed Instance. For details and limitations, see [Multiple secondaries](/azure/azure-sql/database/failover-group-sql-db#multiple-secondaries).
