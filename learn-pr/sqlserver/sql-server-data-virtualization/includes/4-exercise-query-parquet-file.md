In this exercise you: 

- Install and enable PolyBase.
- Create a database.
- Create a database master key to secure the database scoped credential.
- Create a database scoped credential for private sample storage.
- Create the data source.
- Query and manipulate the prepared sample in Azure Blob Storage.
- Create an external file format and external table.

## Install PolyBase

> [!NOTE]
> In SQL Server 2025, installing the **PolyBase Query Service for External Data** feature is not required to query Parquet, Delta, or CSV files on Azure Blob Storage, Azure Data Lake Storage, or S3-compatible object storage. These capabilities are native to the SQL Server 2025 engine. The installation and enablement steps in this section are only required if you also need to connect to RDBMS sources (SQL Server, Oracle, Teradata, MongoDB, ODBC).

You can install PolyBase with the SQL Server installation executable during initial setup, or add it as a feature later. On the **Feature Selection** page of SQL Server *setup.exe*, select **PolyBase Query Service for External Data**.

:::image type="content" source="../media/polybase-setup-during-sql-server-install.png" alt-text="Diagram of the setup executable of SQL Server showing the PolyBase option." lightbox="../media/polybase-setup-during-sql-server-install.png":::

> [!NOTE]
> SQL Server 2025 uses a single-node PolyBase configuration. Size the SQL Server host for your workload and ensure that it can connect to the external data source. See [PolyBase overview](/sql/relational-databases/polybase/polybase-guide).

PolyBase setup installs two PolyBase services, **SQL Server PolyBase Engine** and **SQL Server PolyBase Data Movement**. For complete information and prerequisites for PolyBase installation, see:

- [Install PolyBase on Windows](/sql/relational-databases/polybase/polybase-installation)
- [Install PolyBase on Linux](/sql/relational-databases/polybase/polybase-linux-setup)

## Enable PolyBase

Once you install the service, connect to your SQL Server 2025 instance in SQL Server Management Studio (SSMS) and run the following command to enable PolyBase.

```sql
EXEC SP_CONFIGURE @CONFIGNAME = N'POLYBASE ENABLED', @CONFIGVALUE = 1;
RECONFIGURE;
```

:::image type="content" source="../media/enable-polybase-t-sql.png" alt-text="Diagram of enabling PolyBase using T-SQL in SQL Server Management Studio.":::

> [!NOTE]
> In SQL Server 2025, you don't need to install or enable PolyBase to query Parquet files from Azure Blob Storage—these capabilities are native to the SQL Server 2025 engine. If you skipped the installation and enablement steps above, you can proceed directly to creating the database. The Install and Enable steps only apply when you also need RDBMS connectivity (SQL Server, Oracle, Teradata, MongoDB, ODBC).

## Create a database

Run the following command in SSMS to create a database for this exercise named `Demo1`. If the database was already created, the script drops and recreates it.

```sql
USE MASTER;

IF EXISTS (SELECT * FROM sys.databases WHERE [name] = N'Demo1')
BEGIN
    ALTER DATABASE Demo1 SET SINGLE_USER WITH ROLLBACK IMMEDIATE
    DROP DATABASE IF EXISTS Demo1
END;

CREATE DATABASE Demo1;

USE Demo1;
```

## Create the database master key

You must create a database master key to ensure database scoped credential security. The following example creates the key with a randomly generated password, and a backup is required.

```sql
DECLARE @randomWord VARCHAR(64) = NEWID();
DECLARE @createMasterKey NVARCHAR(500) = N'
IF NOT EXISTS (SELECT * FROM sys.symmetric_keys WHERE name = ''##MS_DatabaseMasterKey##'')
    CREATE MASTER KEY ENCRYPTION BY PASSWORD = '  + QUOTENAME(@randomWord, '''')
EXECUTE sp_executesql @createMasterKey;

SELECT * FROM sys.symmetric_keys;
```

To better understand and maintain encryption keys on a production environment, see:

- [CREATE MASTER KEY (Transact-SQL)](/sql/t-sql/statements/create-master-key-transact-sql)
- [Encryption hierarchy](/sql/relational-databases/security/encryption/encryption-hierarchy)

## Prepare the sample data

> [!IMPORTANT]
> As of December 2, 2026, the former `pandemicdatalake` sample endpoint returns `PublicAccessNotPermitted`. Instead, prepare the historical Bing sample below and upload it to private storage you can access. You need Python with `pandas` and `pyarrow`, and an existing Azure Storage account and container where you have permission to upload blobs and obtain a container SAS. Storage charges can apply. The SQL Server host must be able to reach that account's Blob endpoint; a SAS doesn't bypass storage network restrictions.

The [Microsoft Bing COVID-19 repository](https://github.com/microsoft/Bing-COVID-19-Data) provides a historical CSV and its [column descriptions](https://github.com/microsoft/Bing-COVID-19-Data/blob/master/data/README.md). Publishing ended in 2023; this exercise doesn't use current public-health counts. Review the [dataset license](https://github.com/microsoft/Bing-COVID-19-Data/blob/master/LICENSE.txt), use it for the permitted educational/testing purpose, and keep your copy private. Attribute the data to [Bing COVID-19 Tracker](https://www.bing.com/covid).

Install the preparation dependencies in your Python environment:

```powershell
python -m pip install pandas pyarrow
```

Run the following Python in a writable working folder. It downloads an approximately 10-MB CSV from an immutable Microsoft repository commit, selects April 20, 2020, and writes the Parquet file used throughout this exercise. It renames the documented CSV columns to the external-table names below. The CSV has no `iso_subdivision` or `load_time` columns, so preparation adds a nullable subdivision field and a UTC preparation timestamp.

```python
import pandas as pd
import pyarrow as pa
import pyarrow.parquet as pq

source_url = (
    "https://raw.githubusercontent.com/microsoft/Bing-COVID-19-Data/"
    "831b3781c98105c428843b7aebfa941aed71bd3c/data/Bing-COVID19-Data.csv"
)
data = pd.read_csv(
    source_url, keep_default_na=False, na_values=[""]
).rename(columns={
    "ID": "id", "Updated": "updated",
    "Confirmed": "confirmed", "ConfirmedChange": "confirmed_change",
    "Deaths": "deaths", "DeathsChange": "deaths_change",
    "Recovered": "recovered", "RecoveredChange": "recovered_change",
    "Latitude": "latitude", "Longitude": "longitude",
    "ISO2": "iso2", "ISO3": "iso3", "Country_Region": "country_region",
    "AdminRegion1": "admin_region_1", "AdminRegion2": "admin_region_2",
})
data["updated"] = pd.to_datetime(data["updated"]).dt.date
data = data.loc[
    data["updated"] == pd.Timestamp("2020-04-20").date()
].copy()
data["iso_subdivision"] = None
data["load_time"] = pd.Timestamp.now(tz="UTC").tz_localize(None)

schema = pa.schema([
    ("id", pa.int32()), ("updated", pa.date32()),
    ("confirmed", pa.int32()), ("confirmed_change", pa.int32()),
    ("deaths", pa.int32()), ("deaths_change", pa.int16()),
    ("recovered", pa.int32()), ("recovered_change", pa.int32()),
    ("latitude", pa.float64()), ("longitude", pa.float64()),
    ("iso2", pa.string()), ("iso3", pa.string()),
    ("country_region", pa.string()), ("admin_region_1", pa.string()),
    ("iso_subdivision", pa.string()), ("admin_region_2", pa.string()),
    ("load_time", pa.timestamp("us")),
])
table = pa.Table.from_pandas(data, schema=schema, preserve_index=False)
pq.write_table(
    table, "bing_covid-19_data.parquet", compression="snappy", version="1.0"
)
print(f"Prepared {table.num_rows} rows.")
```

The script prepares 2,547 rows. To make the file available to SQL Server:

1. In the Azure portal, open your existing storage account, select **Data storage** > **Containers**, and select your private container.
1. Select **Upload**, choose `bing_covid-19_data.parquet`, and set **Advanced** > **Upload to folder** to `covid`. Upload the file. See [Upload a block blob](/azure/storage/blobs/storage-quickstart-blobs-portal#upload-a-block-blob).
1. Generate or obtain a short-lived, container-scoped SAS with **Read** and **List** permissions, valid for the exercise. See [Grant limited access using shared access signatures](/azure/storage/common/storage-sas-overview). Don't make the container public or share the SAS.

## Create the database scoped credential

A database scoped credential stores authentication information for the external data source. In `Demo1`, run the following command after replacing the placeholder with your actual SAS token, without its leading `?`. Don't use a storage account key or the full SAS URL as the secret.

```sql
CREATE DATABASE SCOPED CREDENTIAL CovidStorageCredential
WITH IDENTITY = 'SHARED ACCESS SIGNATURE',
     SECRET = '<container_SAS_without_leading_question_mark>';
```

## Create the data source

Replace `<container>` and `<storage_account>` with the existing container and account used for the upload. The `CovidSample` data source reads the private `covid` folder using your credential.

LOCATION values:

- Prefix: `abs`
- Azure Storage account: `<storage_account>`
- Container name: `<container>`
- Folder within the container: `covid`

```sql
IF EXISTS (SELECT * FROM sys.external_data_sources WHERE name = N'CovidSample') DROP EXTERNAL DATA SOURCE CovidSample;
 
CREATE EXTERNAL DATA SOURCE CovidSample
WITH (
    LOCATION = 'abs://<container>@<storage_account>.blob.core.windows.net/covid',
    CREDENTIAL = CovidStorageCredential
);
```

For the supported prefixes and SAS credential syntax, see [CREATE EXTERNAL DATA SOURCE](/sql/t-sql/statements/create-external-data-source-transact-sql).

## Query the data with OPENROWSET

You can use OPENROWSET to access and explore the data. OPENROWSET is optimized for ad-hoc workload and data exploration scenarios.

OPENROWSET values:

- BULK: File name and extension. BULK appends to the data source information, so the full file location is `abs://<container>@<storage_account>.blob.core.windows.net/covid/bing_covid-19_data.parquet`.
- FORMAT: `PARQUET`
- DATA_SOURCE: Connection information, in this case your new data source `CovidSample`

```sql
SELECT TOP 1000 *
FROM OPENROWSET 
     (BULK 'bing_covid-19_data.parquet'
     , FORMAT = 'PARQUET'
     , DATA_SOURCE = 'CovidSample')
     AS [COVID_Dataset]
```

The following example queries the prepared snapshot like a regular table. To return confirmed cases for its US state-level records in descending order, execute the following query. Exclude county records so they aren't added to the state totals.

```sql
SELECT [COVID_Dataset].admin_region_1, 
       SUM(CAST([COVID_Dataset].confirmed AS BIGINT)) AS Confirmed
FROM OPENROWSET 
     (BULK 'bing_covid-19_data.parquet'
     , FORMAT = 'PARQUET'
     , DATA_SOURCE = 'CovidSample')
     AS [COVID_Dataset]
WHERE [COVID_Dataset].country_region = 'United States' AND 
      [COVID_Dataset].admin_region_1 IS NOT NULL AND
      [COVID_Dataset].admin_region_2 IS NULL
GROUP BY [COVID_Dataset].admin_region_1 
ORDER BY Confirmed DESC
```

For the prepared snapshot, this query returns 51 groups. These are historical counts for April 20, 2020, not current totals.

## Create and query an external table

OPENROWSET is optimized for ad-hoc execution and data exploration. External tables are better suited for recurring access, because they can also use statistics.

### Discover the schema of the external table

To create an external table, first determine the columns and type. The schema comes from an external file, so it might be time consuming to precisely determine the data types and ranges. Fortunately, you can use the stored procedure [sp_describe_first_result_set (Transact-SQL)](/sql/relational-databases/system-stored-procedures/sp-describe-first-result-set-transact-sql) to speed up this process.

```sql
DECLARE @tsql NVARCHAR(MAX) = 'SELECT TOP 1000 *
FROM OPENROWSET 
    (BULK ''bing_covid-19_data.parquet''
    , FORMAT = ''PARQUET''
    , DATA_SOURCE = ''CovidSample'')
    AS [COVID_Dataset]';
EXEC sys.sp_describe_first_result_set @tsql;
```

:::image type="content" source="../media/schema-discovery.png" alt-text="Diagram of the schema results of the external Parquet data source in SQL Server Management Studio.":::

You can see that `sp_describe_first_result_set` returned the column names, types, length, precision, and even the collation of the data source.

### Create the external file format

Because you have to reference the Parquet file to the external table, you first need to run `CREATE EXTERNAL FILE FORMAT` to add the Parquet file format. The file format definition is important for external tables because it specifies the actual layout and compression type.

Run the following command:

```sql
IF EXISTS (SELECT * FROM sys.external_file_formats WHERE name = N'ParquetFileFormat')
      DROP EXTERNAL FILE FORMAT ParquetFileFormat;

CREATE EXTERNAL FILE FORMAT ParquetFileFormat WITH(FORMAT_TYPE = PARQUET);
```

### Create the external table

Finally, with all the information you just acquired, and the external file format created, you can create the external table by using the following script:

```sql
-- 8.3 CREATE EXTERNAL TABLE
IF OBJECT_ID(N'ext_covid_data', N'ET') IS NOT NULL
      DROP EXTERNAL TABLE ext_covid_data;
 
CREATE EXTERNAL TABLE ext_covid_data
(
id                            int,
updated                       date,
confirmed               int,
confirmed_change  int,
deaths                        int,
deaths_change           smallint,
recovered               int,
recovered_change  int,
latitude                float,
longitude               float,
iso2                    varchar(8000),
iso3                    varchar(8000),
country_region          varchar(8000),
admin_region_1          varchar(8000),
iso_subdivision         varchar(8000),
admin_region_2          varchar(8000),
load_time                     datetime2(7)
)
WITH
(
LOCATION = 'bing_covid-19_data.parquet'
     , FILE_FORMAT = ParquetFileFormat
     , DATA_SOURCE = CovidSample
);
 
CREATE STATISTICS [Stats_ext_covid_data_updated] ON ext_covid_data([updated]);
 
SELECT TOP 1000 * FROM ext_covid_data;

SELECT COUNT(*) AS RowsRead, MIN(updated) AS SnapshotDate
FROM ext_covid_data;
```

The final query returns `2547` for `RowsRead` and `2020-04-20` for `SnapshotDate`.

> [!NOTE]
> The column names must match the columns that are stored in the Parquet file, or SQL Server can't identify the columns and returns `NULL`.

After you create the external table `ext_covid_data`, you can add statistics on the updated columns for efficiency. For more information about statistics on external table, see [CREATE STATISTICS (Transact-SQL)](/sql/t-sql/statements/create-statistics-transact-sql).

In this unit, you used SQL Server 2025 native file access to query a prepared Parquet sample with OPENROWSET and an external table. In the next exercise, you use PolyBase services to connect to and create an external table from a database in Azure SQL Database.
