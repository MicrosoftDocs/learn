Azure provides several options to enhance availability for IaaS deployments. This unit focuses on three:

- Availability Sets

- Availability Zones

- Azure Site Recovery

Availability sets and availability zones protect the virtual machine (VM) at the infrastructure level. Azure Site Recovery replicates VM disks and can use application-consistent recovery points for supported workloads. Another infrastructure availability option is [Virtual Machine Scale Sets with flexible orchestration](/azure/virtual-machines/availability-set-overview). These infrastructure features don't replace SQL Server-level replication and failover.

## Availability sets

Availability sets reduce the risk of correlated failures during Azure maintenance or hardware outages by distributing VMs across fault domains and update domains. They aren't an unconditional anti-affinity guarantee. Under some deployment conditions, two VMs in the same availability set can share a fault domain. Check the actual fault-domain placement of your SQL Server VMs.

:::image type="content" source="../media/module-77-high-availability-final-01.png" alt-text="Fault Domains and Update Domains":::

Availability sets in Azure are designed to enhance the reliability and availability of virtual machines by separating them into fault domains and update domains. Fault domains are groups of servers within a data center that share the same power source and network. Each data center can have up to three fault domains, labeled as *FD 0, 1, and 2* in the image. Update domains, indicated by UD in the image, represent groups of virtual machines and their underlying physical hardware that can be rebooted simultaneously. By distributing virtual machines across different update domains, Azure ensures that updates and maintenance activities don't affect all instances at once, thereby maintaining service continuity.

Availability sets and zones don't protect against in-guest failures, such as an OS or RDBMS crash; which is why you need to implement other solutions such as AGs or FCIs to ensure you meet RTOs and RPOs. Both availability sets and zones are designed to limit the impact of environmental problems at the Azure level such as datacenter failure, physical hardware failure, network outages, and power interruptions.

For a multi-tier application, you should put each tier of the application into its own availability set. For example, if you were building a web application that has a SQL Server backend along with Active Directory Domain Services (AD DS), you would create an availability set for each tier (web, database, and AD DS).

Availability sets aren't the only way to separate IaaS VMs. Azure also provides Availability Zones, but the two can't be combined. You can pick one or the other.

## Availability zones

Availability zones account for data center-level failure in Azure. Each Azure region consists of many data centers with low latency network connections between them. Regions that support availability zones have at least three zones, and some have more. The zones available for a VM depend on the region and VM size. An availability zone is a logical grouping of one or more physically separate data centers within an Azure region, with independent power, cooling, and networking.

Zone numbers are logical representations. For example, if two Azure subscribers both deploy a VM into Zone 1 in their own subscriptions, that doesn't mean those VMs exist in the same physical Azure data center. Cross-zone deployment can introduce additional latency. Test latency and synchronous-replication performance between your VMs against the workload's requirements rather than assuming submillisecond round trips. You can also deploy Azure SQL Database into Availability Zones.

## Azure Site Recovery

Azure Site Recovery provides enhanced availability for VMs at the Azure level and can work with VMs hosting SQL Server. Azure Site Recovery replicates a VM from one Azure region to another to create a disaster recovery solution for that VM. You can configure application-consistent recovery points that use Volume Shadow Copy Service (VSS) to coordinate with SQL Server. These recovery points don't provide the transaction-log-based point-in-time recovery available through SQL Server backups. Test the recovery point frequency, replication lag, and recovery process against your RTO and RPO requirements. For details, see [Azure to Azure disaster recovery architecture](/azure/site-recovery/azure-to-azure-architecture).