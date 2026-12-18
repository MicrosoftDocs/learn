There are many different combinations of features that could be deployed in Azure for IaaS. This section covers five common examples of SQL Server high availability and disaster recovery (HADR) architectures in Azure.

## Single Region High Availability Example 1 – Always On availability groups

If you only need high availability and not disaster recovery, configuring an (availability group) AG is one of the most ubiquitous methods no matter where you're using SQL Server. The following image is an example of what one possible AG in a single region could look like.

:::image type="content" source="../media/module-77-high-availability-final-02.png" alt-text="An Availability Group in a single region":::

Why is this architecture worth considering?

- This architecture protects data by having more than one copy on different virtual machines (VMs).

- This architecture allows you to meet recovery time objective (RTO) and recovery point objective (RPO) with minimal-to-no data loss if implemented properly.

- This architecture provides an easy, standardized method for applications to access both primary and secondary replicas.

- This architecture provides enhanced availability during patching scenarios.

- This architecture needs no shared storage, so there's less complication than when using a failover cluster instance (FCI).

## Single Region High Availability Example 2 – Always On Failover Cluster Instance

FCIs provide instance-level high availability on Azure VMs as well as on physical servers. They can fail over the SQL Server instance when a node or service fails, while retaining the instance name and instance-level objects. Their protection depends on the cluster and shared-storage design. An FCI alone doesn't create an independent second copy of its shared data.

Having said that, FCIs do have a place in Azure. They work, and as long as you have the right expectations about what is and isn't provided, an FCI is a perfectly acceptable solution. The following image shows a high-level view of what an FCI deployment looks like when using Storage Spaces Direct.

:::image type="content" source="../media/module-77-high-availability-final-03.png" alt-text="A FCI deployment using Storage Spaces Direct":::

Why is this architecture worth considering?

- FCIs are still a popular availability solution.

- The shared storage story is improving with feature like Azure Shared Disk.

- This architecture meets most RTO and RPO for HA (although DR isn't handled).

- This architecture provides an easy, standardized method for applications to access the clustered instance of SQL Server.

- This architecture provides enhanced availability during patching scenarios.

## Disaster Recovery Example 1 – Multi-Region or Hybrid Always On availability group

If you're using AGs, one option is to configure the AG across multiple Azure regions or potentially as a hybrid architecture. This means that all nodes which contain the replicas participate in the same WSFC. This assumes good network connectivity, especially if this is a hybrid configuration. One of the biggest considerations would be the witness resource for the WSFC. This architecture would require AD DS and DNS to be available in every region and potentially on premises as well if this is a hybrid solution. The following image shows what a single AG configured over two locations looks like using Windows Server.

:::image type="content" source="../media/module-77-high-availability-final-04.png" alt-text="A single AG configured over two locations":::

Why is this architecture worth considering?

- This architecture is a proven solution; it's no different than having two data centers today in an AG topology.

- The illustrated four-replica AG requires Enterprise Edition. Standard Edition supports a basic AG with two replicas and one database.

- AGs naturally provide redundancy with extra copies of data.

- This architecture makes use of one feature that provides both HA and D/R

## Disaster Recovery Example 2 –Distributed availability group

A distributed AG was introduced in SQL Server 2016. SQL Server-to-SQL Server distributed AGs require Enterprise Edition. Specific Azure-connected scenarios, such as the Managed Instance link, also support Standard Edition on supported SQL Server versions. See [Distributed availability groups](/sql/database-engine/availability-groups/windows/distributed-availability-groups) for version and scenario requirements. Instead of having one underlying WSFC where all nodes contain replicas participating in one AG, a distributed AG is made up of multiple AGs. The primary replica containing the read/write database is known as the global primary. The primary of the second AG is known as a forwarder and keeps the secondary replica of that AG in sync. In essence, this is an AG of AGs.

Each underlying cluster maintains its own quorum configuration. Configure a witness when required by that cluster's quorum design, rather than assuming every cluster must have one. A distributed AG can work with all resources in Azure or in a hybrid architecture.

The following image shows an example distributed AG configuration. There are two WSFCs. Imagine each is in a different Azure region or one is on premises and the other is in Azure. Each WSFC has an AG with two replicas. The global primary in AG 1 is keeping the secondary of replica of AG 1 synchronized as well as the forwarder, which also is the primary of AG 2. That replica keeps the secondary replica of AG 2 synchronized.

:::image type="content" source="../media/module-77-high-availability-final-05.png" alt-text="An example distributed AG configuration":::

 Why is this architecture worth considering?

- This architecture separates out the WSFC as a single point of failure if all nodes lose communication

- In this architecture, one primary isn't synchronizing all secondary replicas.

- This architecture can provide failing back from one location to another.

## Disaster Recovery Example 3 – Log shipping

Log shipping is one of the oldest HADR methods for configuring disaster recovery for SQL Server. As described, the unit of measurement is the transaction log backup. Unless the switch to a warm standby is planned to ensure no data loss, data loss will most likely occur. When it comes to disaster recovery, it's always best to assume some data loss even if minimal. The following image shows an example log shipping topology.

:::image type="content" source="../media/module-77-high-availability-final-06.png" alt-text="Configuration showing backup, copy, & restore jobs":::

Why is this architecture worth considering?

- Log shipping is a tried-and-true feature that has been around for over 20 years

- Log shipping is easy to deploy and administer since it's based on backup and restore.

- Log shipping is tolerant of networks that aren't robust.

- Log shipping meets most RTO and RPO goals for DR.

- Log shipping is a good way to protect FCIs.

## Disaster Recovery Example 4 – Azure Site Recovery

For those who don't want to implement a SQL Server-based disaster solution, Azure Site Recovery is a potential option. However, most data professionals prefer a database-centric approach as it will generally have a lower RPO.

The following image shows where in the Azure portal you'd configure replication for Azure Site Recovery.

:::image type="content" source="../media/module-77-high-availability-final-07.png" alt-text="Configuring Azure Site Recovery":::

Why is this architecture worth considering?

- Azure Site Recovery works with more than just SQL Server.

- Azure Site Recovery may meet RTO and possibly RPO.

- Azure Site Recovery is provided as part of the Azure platform.
