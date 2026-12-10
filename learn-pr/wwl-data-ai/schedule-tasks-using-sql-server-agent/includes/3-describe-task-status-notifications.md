A crucial part of automation is providing notifications for job failures or specific system errors. SQL Server Agent facilitates this through a set of objects, with alerting commonly done via email using SQL Server's Database Mail functionality. The key objects in this workflow are:

- **Operators**: Aliases for individuals or groups who receive notifications.
- **Notifications**: Inform an operator about the completion, success, or failure of a job.
- **Alerts**: Assigned to an operator for either a notification or a defined error condition.

## Operators

Operators act as aliases for users or groups configured to receive notifications of job completions or alerts from the error log. An operator is defined by a name and contact information, typically mapping to an email group. Using email groups provides redundancy, ensuring notifications aren't missed if someone is unavailable. It also simplifies updates when employees leave the organization. To send emails to an operator, you need to enable the SQL Server Agent's email profile, as shown below:

:::image type="content" source="../media/module-66-automation-final-08.png" alt-text="Screenshot showing how to enable mail profile in the SQL Server Agent properties.":::

## Notifications

Notifications are part of each SQL Server Agent job. You can choose to send a notification on job completion, failure, or success. Most DBAs notify only on failure to avoid an influx of notifications for successful jobs. Notifications depend on an existing operator to send the alert.

:::image type="content" source="../media/module-66-automation-final-09.png" alt-text="Screenshot showing how to assign a notification recipient for job failures.":::

## Alerts

> [!NOTE]
> SQL Server Agent alerts aren't supported in Azure SQL Managed Instance. Job email notifications are supported, but alert objects and proxy accounts aren't. See [SQL Server Agent differences in Azure SQL Managed Instance](/azure/azure-sql/managed-instance/transact-sql-tsql-differences-sql-server#sql-server-agent).

SQL Server Agent alerts enable **Proactive Monitoring** of your SQL Server. The agent reads the Windows application log and notifies an operator when it finds an error number for which an alert is defined. Besides monitoring the Windows application log, you can set up alerts for SQL Server performance conditions and Windows Management Instrumentation (WMI) events. You can specify alerts for one or more events. Severity-based alerts respond only to errors written to the Windows application log. Lower-severity errors might require explicit logging. Add alerts for specific critical storage errors or Availability Group failovers as needed. Another example is to alert on a SQL Server performance condition such as low Page Life Expectancy.

DBAs may also want to be notified when a SQL Server performance counter crosses a threshold, such as Page Life Expectancy falling below a specified value. Create a performance condition alert using a SQL Server performance object and counter. In Object Explorer, expand **SQL Server Agent**, right-click **Alerts**, and select **New Alert**.

:::image type="content" source="../media/module-66-automation-final-10.png" alt-text="Screenshot showing how to create an alert.":::

You have options for responding to performance conditions: notify an operator via email, which is the most common approach, or execute another SQL Server Agent job to resolve the issue. Executing another job is useful for well-known conditions that can be handled without manual intervention. For example, you could create an alert for SQL Server storage error conditions (errors 823, 824, 825) and execute a job to perform a database consistency check. Notifications for these alerts use the same SQL Server Agent subsystem.
