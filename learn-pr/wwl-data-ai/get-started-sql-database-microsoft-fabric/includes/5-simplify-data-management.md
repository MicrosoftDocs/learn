::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=626c4b83-adcb-4595-a2d6-193165d76b8d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Organizations often face challenges in managing and analyzing their data due to the complexity of integrating various data sources, ensuring data consistency, and maintaining real-time data availability. SQL Database in Microsoft Fabric addresses these challenges by providing a unified platform that simplifies data integration, enhances data consistency, and ensures near real-time data availability.

## Integrate with mirroring

SQL Database in Fabric automatically mirrors its supported tables and columns into OneLake for analytics, with data continuously replicated in near real-time. Mirroring starts when you create the SQL database, with no manual setup required. Mirroring an existing Azure SQL database is a separate Fabric capability, not a way to create a SQL database in Fabric.

:::image type="content" source="../media/5-mirroring.png" alt-text="Diagram of Fabric Database Mirroring for Azure SQL Database." lightbox="../media/5-mirroring.png":::

This mirroring process ensures that data is continuously replicated in near real-time, eliminating the need for complex Extract, Transform, Load (ETL) processes. By doing so, it reduces the total cost of ownership and accelerates the time-to-insight, allowing businesses to unlock business intelligence, artificial intelligence, data engineering, data science, and data sharing scenarios.

You can monitor the replication status by selecting the **Monitor replication** option from the **Replication** tab.

:::image type="content" source="../media/5-monitor.png" alt-text="Screenshot of how to monitor a mirroring process for SQL database in Fabric." lightbox="../media/5-monitor.png":::

To learn more about the differences between these capabilities, see [Mirroring Fabric SQL database in Microsoft Fabric](/fabric/database/sql/mirroring-overview).

## Explore data virtualization

[Data virtualization in SQL Database in Fabric](/fabric/database/sql/data-virtualization) is a preview capability that provides read-only access to external files in a Fabric lakehouse without moving or copying them. Queries can join the external data with relational data stored in the SQL database.

Supported file formats include Parquet and CSV, not Delta tables. Access uses Microsoft Entra ID passthrough authentication and requires permission to the lakehouse and file location. In the following examples, replace the workspace, tenant, and lakehouse placeholders with your lakehouse's ABFS path values.

| Capability | Definition | Query Example |
|---------|-------------|---------------|
| [**Database scoped credential**](/sql/t-sql/statements/create-database-scoped-credential-transact-sql?azure-portal=true) | Allows you to create credentials that can be used to access external data sources securely. | ```CREATE DATABASE SCOPED CREDENTIAL MyCredential WITH IDENTITY = 'USER IDENTITY'; ``` |
| [**External data source**](/sql/t-sql/statements/create-external-data-source-transact-sql?azure-portal=true) | This enables you to define external data sources, such as files stored in OneLake. | ```CREATE EXTERNAL DATA SOURCE MyExternalDataSource WITH ( LOCATION = 'abfss://<workspace-id>@<tenant>.dfs.fabric.microsoft.com/<lakehouse-id>/Files/' ); ``` |
| [**External file format**](/sql/t-sql/statements/create-external-file-format-transact-sql?azure-portal=true) | This capability lets you specify the format of external files, such as Parquet or CSV files. | ```CREATE EXTERNAL FILE FORMAT MyFileFormat WITH ( FORMAT_TYPE = DELIMITEDTEXT, FORMAT_OPTIONS ( FIELD_TERMINATOR = ',', STRING_DELIMITER = '"' ) ); ``` |
| [**External table**](/sql/t-sql/statements/create-external-table-transact-sql?azure-portal=true) | This allows you to create tables that reference data stored outside the SQL database. | ```CREATE EXTERNAL TABLE MyExternalTable ( Column1 INT, Column2 NVARCHAR(50) ) WITH ( LOCATION = 'myfolder/myfile.csv', DATA_SOURCE = MyExternalDataSource, FILE_FORMAT = MyFileFormat ); ``` |

::: zone-end
