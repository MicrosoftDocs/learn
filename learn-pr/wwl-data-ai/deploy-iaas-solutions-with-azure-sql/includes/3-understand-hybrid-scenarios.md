::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=c6289885-3ba8-47c0-98e5-d0806cd33987]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose your organization has a significant investment in SQL Server infrastructure on-premises and in local data centers. In that case, it's crucial to be aware that using the cloud isn't an all-or-nothing proposition. There are ways to use existing on-premises infrastructure in a hybrid capacity with Azure to improve operational resiliency and reduce costs.

Adopting a hybrid infrastructure is an excellent initial step for organizations that rely on on-premises solutions and are cautious about transitioning to the cloud. Many modern organizations use a combination of physical and virtualized SQL Server deployments on-premises, which can be extended to the cloud as part of a hybrid solution. The hybrid SQL Server platform combines the advantages of both on-premises and cloud services, serving as a complementary middle ground. Typically, the cloud component uses IaaS services such as storage or SQL Server virtual machines.

:::image type="content" source="../media/module-22-plan-implement-final-10.png" alt-text="Diagram depicting on-premises infrastructure and cloud infrastructure bridged by a hybrid solution.":::

In addition to extending on-premises solutions, the same patterns apply to existing alternative cloud solutions, enabling cloud-to-cloud hybrid implementations. Let's review some of the most common hybrid scenarios for SQL Server.

## Hybrid scenarios for SQL Server

Let's review a few strategies for when deploying a hybrid solution for SQL Server.

### Disaster Recovery

Disaster Recovery is the most common scenario for a hybrid deployment of SQL Server. It ensures business continuity if catastrophic events occur. Organizations can distribute deployments across multiple data centers for failover in an on-premises approach. These data centers typically reside within the same geographic region as the organization, making them susceptible to significant regional disasters. Physical data centers are also costly to deploy, monitor, and maintain. Arguably, the cost of spinning up Azure virtual machines running SQL Server in various geographical regions is much less than establishing a new physical data center in another geography.

:::image type="content" source="../media/module-22-plan-implement-final-13.png" alt-text="Diagram depicting local failover from headquarters to physical data center and a hybrid failover to Azure from the on-premises network.":::

In this hybrid approach, Azure is used for [DR failover](/azure/azure-sql/virtual-machines/windows/business-continuity-high-availability-disaster-recovery-hadr-overview#hybrid-it-disaster-recovery-solutions) (to one or more regions) while the regular day-to-day processing continues to use on-premises servers for local high availability.

### SQL Server Backups

SQL Server Backups is another common hybrid scenario. Backups may be done directly into Azure Storage via URL or Azure file share (SMB). This scenario protects against data loss when on-site backup storage fails. In addition, these backups may also be restored to virtual machines in Azure and tested as part of Disaster Recovery procedures.

Another scenario uses Azure Storage to store on-premises **SQL Server data files for user databases**. These are user files and not system databases. If the local storage fails, the user files are safely stored in the cloud, preventing data loss. In addition, by using Azure storage, there are [built-in reliability guarantees](https://techcommunity.microsoft.com/t5/azure-storage-blog/understanding-azure-storage-redundancy-offerings/ba-p/1431700) so storing these files in the cloud is more resilient. For this hybrid scenario, keep network communication secure and evaluate network latency. For [SQL Server data files in Azure Storage](/sql/relational-databases/databases/sql-server-data-files-in-microsoft-azure), configure a container access policy and a SQL Server credential containing a shared access signature (SAS).

### Azure Arc-enabled SQL Servers

Having [**Azure Arc-enabled SQL Servers**](/sql/sql-server/azure-arc/overview) extends and centralizes Azure management services to SQL Server instances hosted on-premises, in your data centers, on the edge, and in multicloud environments. In this hybrid scenario, Azure Arc enables the inventory of all registered SQL Server deployments and assesses their configurations, usage patterns, and security to provide actions and recommendations based on best practices. By using [SQL Server enabled by Azure Arc](/sql/sql-server/azure-arc/overview), you gain the benefits of centralized server management. Enable Microsoft Defender for SQL Servers on Machines for database vulnerability assessments and threat alerts. Host operating system protection requires separate capabilities, such as [Microsoft Defender for Servers](/azure/defender-for-cloud/defender-for-servers-overview).

:::image type="content" source="../media/module-22-plan-implement-final-14.png" alt-text="A diagram depicting a sample Azure Arc-enabled SQL Server architecture.":::

## Security considerations

When deploying a hybrid SQL solution, plan the required identity and DNS integration for your scenario. If the scenario requires private connectivity between the on-premises network and Azure, you can use a [site-to-site (S2S) VPN](/azure/vpn-gateway/tutorial-site-to-site-portal) or [ExpressRoute](/azure/expressroute/expressroute-introduction). Other scenarios, such as Azure Arc-enabled servers, use outbound connections to Azure services. When evaluating different connectivity methods, it's vital to determine the amount of latency acceptable for your organization. Regardless of the solution chosen, network security must also be at the forefront of the implementation.

:::image type="content" source="../media/module-22-plan-implement-final-12.png" alt-text="A connection diagram depicting an ExpressRoute connection to Azure.":::

ExpressRoute connections tend to be more costly, but they provide private connectivity independent of the public internet and can offer lower, more consistent latency. ExpressRoute traffic isn't encrypted by default. Use [ExpressRoute encryption options](/azure/expressroute/expressroute-about-encryption), such as IPsec, when you require encryption for this connection.

::: zone-end
