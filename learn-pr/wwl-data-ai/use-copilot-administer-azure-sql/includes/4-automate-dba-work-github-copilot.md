The new environment specification calls for a General Purpose Azure SQL Database with auditing to an existing storage account. Copilot can draft the Bicep, but you still verify resource types, authentication, and deployment permissions before using it.

A common DBA's daily work spans four different areas: Bicep for infrastructure provisioning, PowerShell for operational scripts that run across many databases, Azure CLI for pipeline automation, and T-SQL against `msdb` for SQL Server Agent jobs. The same Copilot workflow  applies to all four. This unit walks them one at a time, starting with the area you already opened: Bicep.

## Generate Bicep templates for Azure SQL infrastructure

Copilot can draft Bicep resource declarations from a plain-English description. A plausible template can still omit required configuration or use unsupported properties, so validate the result against the resource reference.

Describe your requirements in a comment block at the top of a `.bicep` file. Copilot generates the parameter declarations and resource blocks.

```bicep
// Deploy an Azure SQL Database, General Purpose tier, with auditing to an existing storage account
// Parameters: serverName, databaseName, storageAccountName, location

// GitHub Copilot generates:
param serverName string
param databaseName string
param storageAccountName string
param location string = resourceGroup().location
param administratorLogin string
@secure()
param administratorLoginPassword string

resource auditStorage 'Microsoft.Storage/storageAccounts@2023-05-01' existing = {
  name: storageAccountName
}

resource sqlServer 'Microsoft.Sql/servers@2023-08-01' = {
  name: serverName
  location: location
  properties: {
    administratorLogin: administratorLogin
    administratorLoginPassword: administratorLoginPassword
    version: '12.0'
    minimalTlsVersion: '1.2'
  }
}

resource sqlDatabase 'Microsoft.Sql/servers/databases@2023-08-01' = {
  parent: sqlServer
  name: databaseName
  location: location
  sku: {
    name: 'GP_Gen5_2'
    tier: 'GeneralPurpose'
  }
}

resource auditingSettings 'Microsoft.Sql/servers/auditingSettings@2023-08-01' = {
  parent: sqlServer
  name: 'default'
  properties: {
    state: 'Enabled'
    storageEndpoint: auditStorage.properties.primaryEndpoints.blob
    storageAccountAccessKey: auditStorage.listKeys().keys[0].value
    isStorageSecondaryKeyInUse: false
    retentionDays: 90
  }
}

```

This example declares the logical server, database, and [auditing policy](/azure/templates/microsoft.sql/2023-08-01/servers/auditingsettings). The existing storage account is in the deployment resource group and must allow the selected authentication and network access. The deployment identity needs permission to retrieve its keys. Use the documented managed-identity auditing configuration instead if your organization disables shared-key access.

The password uses [`@secure()`](/azure/azure-resource-manager/bicep/parameters#secure-parameters), which protects the parameter value in deployment history and logs. It doesn't make it safe to return the password in outputs or write it to application logs. Don't assume that Copilot always adds the decorator.

The template doesn't configure a geo-secondary or enable the [Microsoft Defender for SQL plan](/azure/azure-sql/database/azure-defender-for-sql). Configure those requirements separately using their documented workflows. A SQL security alert policy isn't a substitute for confirming the Defender plan's coverage and billing configuration.

> [!IMPORTANT]
> Validate API versions and property names against the Azure resource reference, compile the Bicep, and review a deployment what-if before use. `az provider show` lists provider metadata and supported API versions; it doesn't validate a template's property schema.

## Generate PowerShell for DBA operational tasks

You used Copilot to generate Bicep for provisioning. Operational tasks (backup verification, encryption audits, anything that loops across all your databases at once) call for PowerShell instead. The workflow is the same one you used for Bicep: describe the intent in a comment, then review the script Copilot generates. Only the language is different.

PowerShell is the standard for multi-resource operational scripts in Azure SQL environments. Copilot generates `Az.Sql` module commands from descriptive comments with the same accuracy it applies to T-SQL.

### List available geo-redundant backups

Use [Get-AzSqlDatabaseGeoBackup](/powershell/module/az.sql/get-azsqldatabasegeobackup) to list available geo-restorable backups. This isn't an inventory of every database's latest local backup or proof of complete backup coverage.

```powershell
# List available geo-redundant database backups in the current subscription
# GitHub Copilot generates:
$geoBackups = Get-AzSqlServer -ErrorAction Stop | ForEach-Object {
    Get-AzSqlDatabaseGeoBackup -ServerName $_.ServerName `
        -ResourceGroupName $_.ResourceGroupName -ErrorAction Stop
}
$geoBackups | Format-Table -AutoSize
```

Confirm the Azure account and subscription before you run the read-only script. Databases configured with local or zone-redundant backup storage don't provide geo-restorable backups. Review backup redundancy and restore requirements separately; don't interpret an absent geo-backup row as a failed local backup.

### Enable TDE on databases that are missing it

A compliance audit finds that some databases in a resource group have Transparent Data Encryption disabled. Rather than checking each database manually in the portal, you describe the remediation in a comment.

```powershell
# Enable TDE on all Azure SQL databases in a resource group that have TDE disabled
# GitHub Copilot generates:
$resourceGroup = "rg-nonproduction"
Get-AzSqlServer -ResourceGroupName $resourceGroup -ErrorAction Stop | ForEach-Object {
    $server = $_
    Get-AzSqlDatabase -ServerName $server.ServerName -ResourceGroupName $resourceGroup -ErrorAction Stop |
    Where-Object { $_.DatabaseName -ne 'master' } |
    ForEach-Object {
        $tde = Get-AzSqlDatabaseTransparentDataEncryption `
                   -ServerName $server.ServerName `
                   -ResourceGroupName $resourceGroup `
                   -DatabaseName $_.DatabaseName -ErrorAction Stop
        if ($tde.State -ne 'Enabled') {
            Set-AzSqlDatabaseTransparentDataEncryption `
                -ServerName $server.ServerName `
                -ResourceGroupName $resourceGroup `
                -DatabaseName $_.DatabaseName `
                -State 'Enabled' -ErrorAction Stop
            Write-Output "Enabled TDE on $($_.DatabaseName)"
        }
    }
}
```

Copilot structures the script with a read-then-conditionally-write pattern, ensuring you only call `Set-AzSqlDatabaseTransparentDataEncryption` on databases that actually need remediation. Review the output message logic and test against a nonproduction resource group before running at scale.

## Generate Azure CLI commands for common DBA operations

PowerShell handles ad-hoc operations across many databases from a workstation. For automation that runs in build pipelines or scheduled jobs, most teams reach for the Azure CLI instead. It's lighter, scripts in bash, and has cleaner exit-code handling for pipeline gates. Same Copilot workflow, different shell.

For teams that prefer the Azure CLI in pipelines or in the terminal, Copilot generates `az sql` commands from comments in `.sh` or `.azcli` files, and in VS Code's terminal when the shell is active.

### Create a database on an existing logical server

```bash
# Create a Standard S0 database on an existing nonproduction logical server
# GitHub Copilot suggests:
az sql db create \
  --resource-group rg-nonproduction \
  --server sql-server-nonproduction \
  --name app-db \
  --service-objective S0
```

The [az sql db create](/cli/azure/sql/db#az-sql-db-create) command requires an existing logical server. Confirm its resource group, subscription, and the desired service objective. For elastic job agents, use the [documented portal or PowerShell workflow](/azure/azure-sql/database/elastic-jobs-tutorial) rather than assuming an `az sql elastic-job agent create` command exists.

### Configure long-term retention

```bash
# Set 5-year long-term retention for monthly backups on a compliance database
# GitHub Copilot suggests:
az sql db ltr-policy set \
  --resource-group rg-nonproduction \
  --server sql-server-nonproduction \
  --name compliance-db \
  --monthly-retention P5Y
```

The `P5Y` ISO 8601 duration format is easy to forget. Copilot applies it correctly when the comment describes retention in plain English.

> [!TIP]
> When Copilot generates Azure CLI commands, verify the parameter names against `az sql --help` output or the Azure CLI reference documentation. Parameter names occasionally change between minor releases, and Copilot's training data may be slightly behind the current release.

## Write SQL Server Agent job scripts with Copilot

The last area in the rotation is the one closest to home: T-SQL. SQL Server Agent jobs live in `msdb` and are created through a sequence of system stored procedure calls. Same Copilot workflow, but this time the generated output uses the language you already write every day.

SQL Server Agent applies to SQL Server and Azure SQL Managed Instance, not Azure SQL Database. For Azure SQL Database, use elastic jobs or another supported scheduler. Before using the following sample, create the procedure in the target database and configure Database Mail and the `DBATeam` operator. Replace `YourDatabase` with that database's name.

SQL Server Agent job creation involves a sequence of `msdb` system stored procedure calls with nonobvious parameters, particularly the `@freq_interval` bitmask for weekly schedules. Copilot generates the full sequence from a natural-language description.

The `@freq_interval` parameter encodes a weekly schedule as a bitmask: each day is a power of 2 (Sunday = 1, Monday = 2, Tuesday = 4, Wednesday = 8, Thursday = 16, Friday = 32, Saturday = 64), and you add the values together to select multiple days. The encoding works in reverse too: if you inherited a job with `@freq_interval = 42`, which days does it run on? Work out your answer before you read on.

```sql
-- Create a SQL Server Agent job named "Weekly Index Maintenance"
-- that runs every Saturday at 01:00 AM and calls dbo.usp_CheckIndexFragmentation
-- Notify the DBATeam operator on failure

-- GitHub Copilot generates:
USE msdb;
GO
EXEC sp_add_job
    @job_name = N'Weekly Index Maintenance',
    @notify_level_email = 2,
    @notify_email_operator_name = N'DBATeam';

EXEC sp_add_jobstep
    @job_name       = N'Weekly Index Maintenance',
    @step_name      = N'Run fragmentation check',
    @subsystem      = N'TSQL',
    @command        = N'EXEC YourDatabase.dbo.usp_CheckIndexFragmentation @FragmentationThreshold = 30.0;',
    @database_name  = N'YourDatabase',
    @on_fail_action = 2;

EXEC sp_add_schedule
    @schedule_name         = N'Weekly Saturday 01:00',
    @freq_type             = 8,      -- weekly
    @freq_interval         = 64,     -- Saturday (bitmask: Sun=1, Mon=2, Tue=4, Wed=8, Thu=16, Fri=32, Sat=64)
    @active_start_time     = 010000; -- 01:00 AM

EXEC sp_attach_schedule @job_name = N'Weekly Index Maintenance', @schedule_name = N'Weekly Saturday 01:00';
EXEC sp_add_jobserver   @job_name = N'Weekly Index Maintenance';
GO
```

Copilot produces the full five-procedure sequence, including the `@on_fail_action = 2` (quit with failure) setting on the job step and the correct `@freq_interval` value of `64` for Saturday. To check the decode question: `42` is `32 + 8 + 2`, which is Friday, Wednesday, and Monday. Because the values add together, the same parameter handles any schedule, from a single day (`64`) to Monday through Friday (`62`).

> [!NOTE]
> Always review Copilot-generated `msdb` scripts against the documented [`sp_add_job`](/sql/relational-databases/system-stored-procedures/sp-add-job-transact-sql?azure-portal=true) parameter list. Copilot occasionally may reference parameter names from older SQL Server versions or substitutes deprecated defaults.

Generating scripts quickly is only valuable if the output meets your standards for correctness and security. In the next unit, you learn how to evaluate what Copilot produces: what to look for, what to question, and when to iterate.
