Configuring an Availability Group (AG) in Azure is quite similar to doing so on-premises, with most considerations remaining the same, such as initializing secondary replicas. Azure-specific considerations depend on your network configuration. A single-subnet deployment using a virtual network name listener requires an Internal Load Balancer (ILB). A multi-subnet deployment within the same virtual network doesn't require a load balancer, and a supported distributed network name (DNN) listener is another option for single-subnet deployments. Just like with the Windows Server Failover Cluster (WSFC), you must ensure that no other resource claims a listener's virtual IP address, as this could lead to network conflicts and availability issues.

Avoid placing any permanent databases on temporary storage. All virtual machines (VMs) participating in an AG should have identical storage configurations. It's crucial to size disks appropriately based on the application's workload to ensure optimal performance.

Before an AG can be configured, the AG feature must be enabled. This can be done in SQL Server Configuration Manager as shown in the image below or via PowerShell with the cmdlet [Enable-SqlAlwaysOn](/powershell/module/sqlps/enable-sqlalwayson). Enabling the AG feature will require a stop and start of the SQL Server service.

:::image type="content" source="../media/module-77-high-availability-final-10.png" alt-text="Enabling the Availability Groups Feature in SQL Server Configuration Manager":::

## Create the Availability group

Creating an AG in Azure is the same as it is on premises. SQL Server Management Studio (SSMS), T-SQL, or PowerShell can be used.

For a single-subnet deployment using a virtual network name listener, configure an Azure load balancer and the associated WSFC settings whether you create the listener during or after the initial AG configuration.

## Create an Internal Azure load balancer

The following load balancer configuration applies to a single-subnet deployment using a virtual network name listener. Without an ILB, clients outside the VM that hosts the primary replica can't use that listener.

Use a [Standard Load Balancer](/azure/load-balancer/load-balancer-overview). The listener IP address and the port used for the listener are what is configured as part of the load balancer. A single load balancer supports more than one IP address, so depending on your standards, you may not need a different load balancer for each AG configured on those nodes.

Another consideration for the load balancer is the probe port. Without the probe port, the listener won't work properly as it isn't enough just to create the load balancer. Each IP address that will use the load balancer requires a unique probe port. If there are going to be two listeners, there must be two probe ports. Probe ports are high numbers such as 59999.

The probe port is set on the IP address(es) associated with the listener with the following syntax:

```powershell
Get-ClusterResource IPAddressResourceNameForListener | Set-ClusterParameter ProbePort PortNumber
```

To apply the probe configuration, take the listener IP resource offline and online and perform an AG failover as described in the [load balancer configuration procedure](/azure/azure-sql/virtual-machines/windows/availability-group-vnn-azure-load-balancer-configure#configure-a-cluster-probe). These operations interrupt client connections, so configure the probe before production use or during a planned maintenance window.

If you deploy the replicas to multiple subnets within the same virtual network, the listener doesn't need an Azure load balancer or its probe configuration. See the [multi-subnet availability group tutorial](/azure/azure-sql/virtual-machines/windows/availability-group-manually-configure-tutorial-multi-subnet).

If you can't directly connect to the listener, then you need to use the PowerShell cmdlet Test-NetConnection to verify that it's configured correctly. The syntax is as follows:

```powershell
Test-NetConnection NameOrIPAddress -Port PortNumber
```

You should run this command from somewhere other than the VM that is hosting the primary replica.

Some environments may also require that the IP address for the WSFC and selected ports (such as 445) must be accessible for administration or other purposes, which mean to configure those as part of the same or a different load balancer.

Once the load balancer is confirmed to be working, you can begin to test AG failover and connectivity to the AG via the listener.

## Distributed availability groups

Planning for and configuring a distributed AG is the same on premises as it is in Azure, with any Azure-specific considerations for the individual AGs. Ensure that the database mirroring endpoints are reachable between the participating AGs. If a load balancer routes endpoint traffic, configure it for the endpoint port, which is commonly 5022.

A traditional availability group has resources configured in a Windows Server Failover Cluster (WSFC) or if on Linux, Pacemaker. A distributed availability group does not need WSFC or Pacemaker, everything about it is maintained within SQL Server.

## Azure Site Recovery

Azure Site Recovery is an option that work with the Virtual Machine, whether or not SQL Server is running inside of it. It works with SQL Server but isn't designed specifically to account for nuances that may be required when you have a specific RPO. The disks of a VM configured to use Azure Site Recovery are replicated to another region. This replication can be seen in the image below, noted by the “Data flow” arrow.

:::image type="content" source="../media/module-77-high-availability-final-11.png" alt-text="Replication of disks configured to use Azure Site Recovery":::

Disk changes are replicated asynchronously. Azure Site Recovery can use application-consistent recovery points that coordinate with SQL Server through Volume Shadow Copy Service (VSS). However, these recovery points don't provide the transaction-log-based point-in-time recovery available through SQL Server backups. Recovery point frequency and replication lag affect the achievable RPO.

If it isn't possible to deploy one of the in-guest options for IaaS solutions, Azure Site Recovery is a viable option to manage disaster recovery.

Additionally, Azure Site Recovery can potentially protect you against ransomware. If infected, you could roll the VM back to a point before the infection was introduced. That could also mean data loss from a SQL Server perspective, but some data loss, especially in this case, may be more than acceptable. Up and running is often better than down for hours, days, or weeks trying to remove ransomware from your network.

The key things to know when replication is enabled on a VM:

- There's a Site Recovery Mobility extension configured on the VM.

- Changes are sent continually unless Azure Site Recovery is unconfigured or replication is disabled

- Crash consistent recovery points are generated every five minutes, and application-specific recovery points are generated according to what is configured in the replication policy.

:::image type="content" source="../media/module-77-high-availability-final-12.png" alt-text="An example replication policy":::

For SQL Server, the **App consistent snapshot frequency** value is what you may want to adjust to reduce your RPO. However, due to the nature of how Azure Site Recovery works – it's using Volume Shadow Service (VSS) – lowering this value could potentially cause problems for SQL Server since there's a brief freeze and thaw of I/O when the snapshots are taken. The impact of the freeze and thaw could be magnified if other options such as an AG are configured. Most won't encounter issues, but if Azure Site Recovery interferes with SQL Server, you may want to consider other availability options.

If multiple VMs are part of an overall solution, they can be replicated together to create a shared crash- and application-consistent recovery points. This is known as multi-VM consistency and will affect performance. Unless VMs must be restored in this way, it's recommended not to configure this option.

One major benefit of Azure Site Recovery is that you can test disaster recovery without needing to bring down production.

A consideration for Azure Site Recovery is if there's a failover to another region, the replica VMs aren't protected when they're brought online. They'll have to be reprotected.
