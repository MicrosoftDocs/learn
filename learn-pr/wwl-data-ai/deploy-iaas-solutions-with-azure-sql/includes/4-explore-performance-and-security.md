::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=cc0ffbec-2db8-4ee3-b5b9-9d0ba1319751]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The Azure ecosystem offers several performance and security options for SQL Server instances on Azure virtual machines. Each option provides various capabilities, such as different disk types that meet the capacity and performance requirements of your workload.

## Storage considerations

SQL Server requires good storage performance to deliver robust application performance, whether it be an on-premises instance or installed in an Azure VM. Azure provides a wide variety of storage solutions to meet the needs of your workload. While Azure offers various types of storage (blob, file, queue, table), in most cases SQL Server workloads will use Azure managed disks. The exceptions are that a Failover Cluster Instance can be built on file storage and backups will use blob storage. Azure-managed disks act as a block-level storage device that is presented to your Azure VM. Managed disks offer a number of benefits including 99.999% availability, scalable deployment (you can have up to 50,000 VM disks per subscription per region), and integration with availability sets and zones to offer higher levels of resiliency in case of failure.

Azure-managed disks all offer two types of encryption. Azure Server-side encryption is provided by the storage service and acts as encryption-at-rest provided by the storage service. Azure Disk Encryption uses BitLocker on Windows, and DM-Crypt on Linux to provide OS and Data disk encryption inside of the VM. Both technologies integrate with Azure Key Vault and allow you to bring your own encryption key.

Each VM has an operating system disk. Depending on the VM size, it can also have a temporary disk:

- **Operating System disk** – Each virtual machine will require an operating system disk that contains the boot volume. This disk would be the C: drive in the case of a Windows platform virtual machine, or /dev/sda1 on Linux. The operating system will be automatically installed on the operating system disk.

- **Temporary disk** – Many VM sizes include a disk used for temporary storage. This storage is intended for data that doesn't need to be durable, such as page files or swap files. Don't store persistent database or transaction log files on this disk, because data can be lost during maintenance, redeployment, or when you stop the VM. Data persists during a successful standard restart. This drive is typically mounted as D:\ on Windows, and /dev/disk/azure/resource on Linux.

Additionally, you can and should add additional data disks to your Azure VMs running SQL Server.

- **Data disks** – The term data disk is used in the Azure portal, but in practice these are just additional managed disks added to a VM. These disks can be pooled to increase the available IOPS and storage capacity, using Storage Spaces on Windows or Logical Volume Management on Linux.

Furthermore, each disk can be one of several types:

| Feature | Ultra Disk | Premium SSD v2 | Premium SSD | Standard SSD | Standard HDD |
|------------|-------------|-------------|-------------|-------------|-------------|
| **Disk type** | SSD | SSD | SSD | SSD | HDD |
| **Best for** | IO-intensive workloads | Performance-sensitive workloads | Performance-sensitive workloads | Lightweight workloads | Backups, non-critical workloads |
| **Max disk size** | 65,536 GiB | 65,536 GiB | 32,767 GiB | 32,767 GiB | 32,767 GiB |
| **Max throughput** | 10,000 MB/s | 2,000 MB/s | 900 MB/s | 750 MB/s | 500 MB/s |
| **Max IOPS** | 400,000 | 80,000 | 20,000 | 6,000 | 2,000 |

The best practices for SQL Server on Azure recommend using Premium Disks pooled for increased IOPs and storage capacity. Data files should be stored in their own pool with read-caching on the Azure disks.

Transaction log files won't benefit from this caching, so those files should go into their own pool without caching. TempDB can optionally go into its own pool, or using the VM’s temporary disk, which offers low latency since it's physically attached to the physical server where the VMs are running. Properly configured Premium SSD will see latency in single digit milliseconds. For mission critical workloads that require latency lower than that, you should consider Ultra SSD.

## Security considerations

There are several regulations and standards that Azure complies with that makes it possible to build a compliant solution with SQL Server running in a virtual machine.

### Microsoft Defender for SQL

[Microsoft Defender for SQL](/azure/azure-sql/database/azure-defender-for-sql) provides Microsoft Defender for Cloud security features such as vulnerability assessments and security alerts.

Microsoft Defender for SQL servers on machines can be used to identify and mitigate potential vulnerabilities in your SQL Server instance and database. The vulnerability assessment feature can detect potential risks in your SQL Server environment and help you remediate them. It also provides insight into your security state and actionable steps to resolve security issues.

### Microsoft Defender for Cloud

Microsoft Defender for Cloud is a unified security management system that evaluates and offers opportunities for improving several security aspects of your data environment. Microsoft Defender for Cloud is a security management tool that allows you to gain insight into your security state across hybrid cloud workloads, reduce your exposure to attacks, and respond to detected threats quickly.

## Performance considerations

Most of the existing on-premises SQL Server performance features are also available on Azure virtual machines (VMs). Among the options offered is data compression, which can improve the performance of I/O-intensive workloads while decreasing the size of the database. Similarly, table and index partitioning can improve query performance of large tables, while improving performance and scalability.

### Table partitioning

[Table partitioning](/sql/relational-databases/partitions/partitioned-tables-and-indexes) provides many benefits, but often this strategy is only considered when the table becomes large enough that starts compromising query performance. Identifying which tables are candidates for table partitioning is a good practice that could lead to fewer disruptions and interventions. When you filter your data using your partition column, only a subset of the data is accessed, not the entire table. Similarly, maintenance operations on a partitioned table will reduce maintenance duration, for example, by compressing specific data in a particular partition or rebuilding specific partitions of an index.

Creating a partitioned table typically involves three required steps and an optional filegroup setup step:

- Optionally create filegroups and data files. You can also use an existing filegroup for all partitions.
- The partition function creation, which defines the partition rules based on the specified column.
- The partition scheme creation, which defines the filegroup of each partition.
- The table to be partitioned.

The example below illustrates how to create a partition function for January 1, 2021 through December 1, 2021, and distribute the partitions across different filegroups. It assumes that FILEGROUP1 through FILEGROUP13 already exist. The primary key includes the partitioning column, as required for an aligned unique clustered index.

```sql
-- Partition function
CREATE PARTITION FUNCTION PartitionByMonth (datetime2)
    AS RANGE RIGHT
    -- The boundary values defined is the first day of each month, where the table will be partitioned into 13 partitions
    FOR VALUES ('20210101', '20210201', '20210301',
      '20210401', '20210501', '20210601', '20210701',
      '20210801', '20210901', '20211001', '20211101', 
      '20211201');

-- The partition scheme below will use the partition function created above, and assign each partition to a specific filegroup.
CREATE PARTITION SCHEME PartitionByMonthSch
    AS PARTITION PartitionByMonth
    TO (FILEGROUP1, FILEGROUP2, FILEGROUP3, FILEGROUP4,
        FILEGROUP5, FILEGROUP6, FILEGROUP7, FILEGROUP8,
        FILEGROUP9, FILEGROUP10, FILEGROUP11, FILEGROUP12,
        FILEGROUP13);

-- Creates a partitioned table called Order that applies PartitionByMonthSch partition scheme to partition the OrderDate column  
CREATE TABLE [Order] ([Id] int NOT NULL, OrderDate datetime2 NOT NULL,
    PRIMARY KEY ([Id], OrderDate))
    ON PartitionByMonthSch (OrderDate) ;  
GO  
```

### Data compression

SQL Server offers different options of [data compression](/sql/relational-databases/data-compression/data-compression). While SQL Server still stores compressed data on 8 KB pages, when the data is compressed, more rows of data can be stored on a given page, which allows the query to read fewer pages. Reading fewer pages has a twofold benefit: it reduces the amount of physical IO performed and it allows more rows to be stored in the buffer pool, making more efficient use of memory. We recommend enabling database page compression where appropriate.

The tradeoffs to compression are that it does require a small amount of CPU overhead; however, in most cases, the storage IO benefits far outweigh any additional processor usage.

:::image type="content" source="../media/module-55-optimize-queries-final-16.png" alt-text="Query against non-compressed and page compressed table":::

The image above shows this performance benefit. These tables have the same underlying indexes; the only difference is that the clustered and nonclustered indexes on the *Production.TransactionHistory_Page* table are page compressed. The query against the page compressed object performs 72% fewer logical reads than the query that uses the uncompressed objects.

Compression is implemented in SQL Server at the object level. Each index or table can be compressed individually, and you have the option of compressing partitions within a partitioned table or index. You can evaluate how much space you'll save by using the sp_estimate_data_compression_savings system stored procedure. Prior to SQL Server 2019, this procedure didn't support columnstore indexes or columnstore archival compression.

- **Row compression** - Row compression is fairly basic and doesn't incur much overhead; however, it doesn't offer the same amount of compression (measured by the percentage reduction in storage space required) that page compression may offer. Row compression basically stores each value in each column in a row in the minimum amount of space needed to store that value. It uses a variable-length storage format for numeric data types like integer, float, and decimal, and it stores fixed-length character strings using variable length format.

- **Page compression** - Page compression is a superset of row compression, as all pages will initially be row compressed prior to applying the page compression. Then a combination of techniques called prefix and dictionary compression are applied to the data. Prefix compression eliminates redundant data in a single column, storing pointers back to the page header. After that step, dictionary compression searches for repeated values on a page and replaces them with pointers, further reducing storage. The more redundancy in your data, the greater the space savings when you compress your data.

- **Columnstore archival compression** - Columnstore objects are always compressed; however, they can be further compressed using archival compression, which uses the Microsoft *XPRESS* compression algorithm on the data. This type of compression is best used for data that is infrequently read but needs to be retained for regulatory or business reasons. While this data is further compressed, the CPU cost of decompression tends to outweigh any performance gains from IO reduction.

### Additional options

Below is a list of additional SQL Server features and actions to consider for production workloads:

- Enable backup compression
- Enable instant file initialization for data files
- Limit autogrowth of the database
- Disable autoshrink/autoclose for the databases
- Move all databases to data disks, including system databases
- Move SQL Server error log and trace file directories to data disks
- Set max SQL Server memory limit
- Enable lock pages in memory
- Enable optimize for adhoc workloads for OLTP heavy environments
- Enable Query Store.
- Schedule SQL Server Agent jobs to run DBCC CHECKDB, index reorganize, index rebuild, and update statistics jobs
- Monitor and manage the health and size of the transaction log files

For more information about performance best practices, see [Best practices for SQL Server on Azure VMs](/azure/azure-sql/virtual-machines/windows/performance-guidelines-best-practices-checklist).

::: zone-end
