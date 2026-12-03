SQL Server 2025 introduces deployment, edition, and licensing options that support hybrid, cloud-native, and AI scenarios. This unit explores deployment methods, containerization features, and differences from earlier versions.

## Choose deployment options for SQL Server 2025

SQL Server 2025 expands deployment flexibility, supporting Windows and Linux operating systems, virtual machines, and a wide range of cloud platforms. New in this release are advanced containerization features, improved orchestration for Kubernetes and Azure Arc, and seamless integration with Azure for hybrid and multicloud scenarios.

Key deployment enhancements in SQL Server 2025 include:

- **Enhanced containerization**: Native support for containerized deployments with improved scalability, security, and orchestration using Kubernetes, Azure Arc, and other cloud-native tools.
- **Cloud-connected options**: Deploy SQL Server 2025 on Azure Virtual Machines or connect instances hosted elsewhere to Azure Arc. Azure SQL Database and Azure SQL Managed Instance are separate, fully managed Azure services.
- **Immutable infrastructure**: Support for immutable deployments and automated scaling, making it easier to manage and update SQL Server instances in DevOps and CI/CD pipelines.
- **Simplified provisioning**: Streamlined setup and configuration for both on-premises and cloud environments, with unified tooling and improved upgrade paths.

SQL Server 2025 is supported on the latest versions of Windows and Linux, and is available through Azure Marketplace images, container registries, and traditional installation methods.

## Compare editions of SQL Server 2025

SQL Server 2025 offers editions to meet different requirements, with updates to support new features and deployment models:

| Edition | Purpose | Key Limitations | Production Use |
|---------|---------|-----------------|----------------|
| Evaluation | Feature testing | 180-day limit | No |
| Enterprise Developer | Development and testing | None (feature-wise) | No |
| Standard Developer | Development and testing | Standard edition feature set | No |
| Express | Basic applications | 50 GB database size, CPU and memory limits | Yes |
| Standard | General business use | Feature and capacity limits | Yes |
| Enterprise | Mission-critical systems | None | Yes |

For a full list of capabilities for each edition, see [What's new in SQL Server 2025](/sql/sql-server/what-s-new-in-sql-server-2025).

## Understand licensing for SQL Server 2025

SQL Server 2025 paid editions have core-based licensing options. Standard edition also offers Server + Client Access License (CAL) licensing. Software Assurance (SA) and Azure Arc-enabled pay-as-you-go licensing provide additional options. Review the [SQL Server licensing guidance](https://www.microsoft.com/licensing/product-licensing/sql-server) for applicable terms.

## Identify feature differences from previous releases

SQL Server 2025 includes these key changes from previous releases:

- AI-powered analytics and built-in machine learning integration
- Advanced cloud-connected and hybrid capabilities
- Intelligent query processing and performance improvements
- Enhanced security, compliance, and data protection
- Expanded data virtualization and support for S3-compatible object storage
- New T-SQL language features and developer productivity tools

> [!TIP]
> Stay up to date with all the latest release notes at [SQL Server 2025 release notes](/sql/sql-server/sql-server-2025-release-notes).

### Plan supported feature choices

Use the following options when you plan a SQL Server 2025 deployment:

- **Data virtualization**: Use [PolyBase](/sql/relational-databases/polybase/polybase-guide) with Azure Blob Storage, Azure Data Lake Storage Gen2, or S3-compatible object storage. Size the SQL Server host for a single-node configuration.
- **Machine Learning Services**: Install and configure external R, Python, or Java runtimes and packages separately from SQL Server Setup. See [Machine Learning Services installation changes](/sql/machine-learning/what-s-new-in-sql-server-machine-learning-services).
- **Workload validation**: Use [Query Store](/sql/relational-databases/performance/query-store-usage-scenarios) to compare query plans and runtime statistics before and after a database upgrade. Query Store records performance history; it doesn't replay workloads.
- **Large-database storage**: Evaluate [Azure SQL Database Hyperscale](/azure/azure-sql/database/service-tier-hyperscale) for workloads that need scalable, managed SQL storage. This option requires a database migration rather than transparent remote table tiering.
- **Security and management**: Choose the current security, compliance, and management capabilities available in your SQL Server edition.

> [!TIP]
> Review the [SQL Server feature comparison](/sql/sql-server/editions-and-components-of-sql-server-2025) documentation to understand detailed capabilities of each feature across editions.

## Enable preview features

SQL Server 2025 provides a preview feature option to test upcoming capabilities before they become generally available. Enable this option in a development or test database to evaluate capabilities such as vector indexing and change event streaming. Enabling the option doesn't isolate resource usage from other databases on the same instance.

The `PREVIEW_FEATURES` switch is a database-scoped configuration. You can enable preview features for specific databases rather than for the whole instance. Review the support terms and limitations of each preview feature before testing it.

> [!IMPORTANT]
> Preview features are not intended for production environments and may change before final release. Use them only in development or test environments.
