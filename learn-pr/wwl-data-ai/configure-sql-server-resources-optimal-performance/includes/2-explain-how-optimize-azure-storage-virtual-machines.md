Storage performance is a critical component of an I/O heavy application like a database engine. Azure offers a broad array of storage options and can even build your storage solution to meet your workload requirements.

Azure Storage is a robust and secure platform designed to meet the diverse needs of various applications. It offers a wide range of scalable solutions, ensuring that all types of storage support encryption at rest. Users can choose between a Microsoft-managed encryption key or a user-defined encryption key for added security.

- **Blob Storage** - Blob storage is what is known as object-based storage and includes hot, cool, cold, and archive storage tiers. In a SQL Server environment, blob storage will typically be used for database backups, using SQL Server’s back up to URL functionality.

- **File Storage** - File storage is effectively a file share that can be mounted inside a virtual machine, without the need to set up any hardware. SQL Server can use File storage as a storage target for a failover cluster instance.

- **Disk Storage** - Azure managed disks offer block storage that is presented to a virtual machine. These disks are managed just like a physical disk in an on-premises server, except that they're virtualized. There are several performance tiers within managed disks depending on your workload. This type of storage is the most commonly used type for SQL Server data and transaction log files.

## Azure managed disks

Azure managed disks are block-level storage volumes that are presented to Azure Virtual Machines. Block level storage refers to raw volumes of storage that are created and can be treated as an individual hard drive. These block devices can be managed within the operating system, and the storage tier isn't aware of the contents of the disk. The alternative to block storage is object storage, where files and their metadata are stored on the underlying storage system. Azure Blob Storage is an example of an object storage model. While object storage works well for many modern development solutions, most workloads running in virtual machines use block storage.

The configuration of your managed disks is important to the performance of your SQL Server workloads. If you're moving from an on-premises environment, it's important to capture metrics like **average disk seconds/read** and **average disk seconds/write** from Performance Monitor as detailed earlier. Another metric to capture is the I/O Operations per Second, which can be captured using the **SQL Server: Resource Pool Stats Disk Read and Write IO/sec** counters, which show you how many IOPs SQL Server is serving at its peak. It's important to understand your workloads. You want to design your storage and virtual machine to meet the needs of those workload peaks without incurring significant latency. Each Azure Virtual Machine type has a limit on IOPs.

Azure managed disks come in five types:

**Ultra disk** - Ultra disks support high-IO workloads for mission critical databases with low latency.

**Premium SSD v2** - Premium SSD v2 disks deliver submillisecond latency at a lower cost than Ultra disk, and let you independently scale IOPS, throughput, and capacity on a single disk. They’re a strong default choice for most modern SQL Server data and log workloads.

**Premium SSD** - Premium SSD disks are high-throughput and low latency and can meet the needs of most database workloads running in the cloud.

**Standard SSD** - Standard SSDs are designed for lightly used dev/test workloads or web servers that do a small amount of IO, and require predictable latency.

**Standard HDD** - Standard HDDs are suitable for backups and file storage that is infrequently accessed.

Typically, production SQL Server workloads use Ultra disk, Premium SSD v2, or Premium SSD, or some combination of these. Ultra disks and Premium SSD v2 are typically used where you're looking for submillisecond latency in response time. Premium SSDs typically have single digit millisecond response time, but have lower costs, and more flexibility in design. Premium SSDs also support read-caching, which can benefit read-heavy database workloads by reducing the number of trips to the disk. The read cache is stored on the local SSD (the D:\ drive on Windows or /dev/sdb1/ on Linux) which can help reduce the number of round trips to the actual disk.

## Striping disks for maximum throughput

One of the ways to get more performance and volume out of Azure disks is to stripe your data across multiple disks. Ultra disks and Premium SSD v2 also let you scale IOPS, throughput, and capacity independently on a single disk, which can reduce the need for striping. With Premium SSDs, striping can increase both IOPS and storage volume. In Windows, attach the disks to the VM and create a pool using Storage Spaces with a simple layout, because Azure provides disk redundancy. The pool combines the capacity and performance of its disks, subject to the VM's IOPS and throughput limits. For example, 10 P30 disks that are each 1 TB and support 5,000 IOPS provide a 10-TB volume with up to 50,000 IOPS, if the VM supports that rate.

## SQL Server storage configuration best practices

There are few recommendations for best practices for SQL Server on Azure VMs and their storage configuration:

- Create a separate volume for data and transaction log files
- Enable read-only host caching on data file disks that support it. Ultra disks and Premium SSD v2 don't support host caching.
- Don't enable any caching on the log file volume
- Plan for an extra 20% of IOPs and throughput when building your storage for your VM to handle workload peaks
- Use the local temporary SSD, typically D:, for tempdb when the VM provides one with sufficient capacity. For VMs without a temporary disk, use a separate data disk for tempdb.
- Enable instant file initialization to reduce the impact of file-growth activities.
- Move trace file and error log directories to data disks
- For workloads requiring storage latency under 1 millisecond, consider Ultra disks or Premium SSD v2.

## Azure Virtual Machine resource provider

One way to reduce the complexity of building storage for your SQL Server on an Azure Virtual Machine is to use the SQL Server templates in Azure Marketplace, which allow you to configure your storage as part of your deployment. You can configure the IOPs as needed and the template performs the work of creating your storage spaces pools within Windows.

:::image type="content" source="../media/module-44-optimize-resources-final-23.png" alt-text="SQL Server VM Disk Configuration":::

This resource provider also supports adding TempDB to the local SSD drive and creates a scheduled task to create the folder on startup.
