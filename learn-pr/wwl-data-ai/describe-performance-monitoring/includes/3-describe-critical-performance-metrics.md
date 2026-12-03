Let's learn how to create metrics in Azure Monitor, which allow you to trigger alerts or execute automated error responses.

## Review of Azure metrics

The Azure Monitor service includes the ability to track various metrics about the overall health of a given resource. Metrics are gathered at regular intervals and are the gateway for alerting processes that help to resolve issues quickly and efficiently. Azure Monitor Metrics is a powerful subsystem that allows you to not only analyze and visualize your performance data, but to also trigger alerts that notify administrators or automated actions that can trigger an Azure Automation runbook or a webhook. You can also archive your Azure Metrics data to Azure Storage, since active data is only stored for 93 days.

## Create metric alerts

Utilizing the Azure portal, you can create alert rules, based on defined metrics, in the overview section of the Azure Monitor blade. Azure Monitor Alerts can be scoped in three ways. For example, using Azure Virtual Machines as an example you can specify the scope as:

- A list of virtual machines in one Azure region within a subscription

- All virtual machines (in one Azure region) in one or more resource groups in a subscription

- All virtual machines (in one Azure region) in one subscription

In this manner, you can create an alert rule based on resources contained within resource groups as shown.

:::image type="content" source="../media/module-44-optimize-resources-final-04.png" alt-text="A screenshot of the alert page on Azure portal":::

The following example demonstrates creating an alert for a virtual machine named *SQL2019*, focusing on the scope of the individual virtual machine.

:::image type="content" source="../media/module-44-optimize-resources-final-05.png" alt-text="A screenshot of the alert page for a Virtual Machine":::

Regardless the scope of the alert, the creation process is the same.

From the alerts screen, select **Create** > **Alert rule**. If you create an alert from a resource, its scope is prepopulated. In this example, the resource is the *SQL2019* virtual machine, the subscription is *Dev-Test-Lab*, and the resource group is *SQLPlayground*.

On the **Condition** tab, select the signal to monitor:

:::image type="content" source="../media/module-44-optimize-resources-final-06.png" alt-text="A screenshot of the create rule page on Azure portal":::

Select the metric that you wish to alert on. The following image shows Percentage CPU, which you'll then see selected.

:::image type="content" source="../media/module-44-optimize-resources-final-07.png" alt-text="A screenshot of the Configure signal logic page when creating new alert":::

The alerts can be configured in a static manner (for example, raise an alert when CPU goes over 95%) or in a dynamic fashion using Dynamic Thresholds. Dynamic Thresholds learn the historical behavior of the metric and raise an alert when the resources are operating in an abnormal manner. These Dynamic Thresholds can detect seasonality in your workloads and adjust the alerting accordingly.

If Static alerts are used, you must provide a threshold for the selected metric. In this example, 80 percent was specified. This threshold means that if the CPU utilization exceeds 80 percentage over a given period, an alert is fired and reacts as specified.

Both types of alerts offer Booleans operators such as the 'greater than' or 'less than' operators. Along with Boolean operators, there are aggregate measurements to select from such as average, minimum, maximum, count, average, and total. With these options available, it’s easy to construct a flexible alert that will suit just about any enterprise level alerting.

:::image type="content" source="../media/module-44-optimize-resources-final-08.png" alt-text="A screenshot of the alert logic features on configure signal logic page":::

After you create the alert, in order to notify administrators or launch an automation process, an action group needs to be configured.

Defining an action group is optional. Without one, the alert appears in Azure Monitor, but no notifications or automated actions run. On the **Actions** tab, select an existing action group or create one.

:::image type="content" source="../media/module-44-optimize-resources-final-09.png" alt-text="A screenshot of where the create action group option is located when creating a new alert":::

When you create an action group, provide its name and configure its notifications and actions. In this example, the administrator receives an email notification if the alert condition is triggered.

:::image type="content" source="../media/module-44-optimize-resources-final-10.png" alt-text="A screenshot of add action group page when creating a new alert":::

On the action group's **Notifications** tab, select **Email/SMS message/Push/Voice** and configure the notification details.

:::image type="content" source="../media/module-44-optimize-resources-final-11.png" alt-text="A screenshot of email/SMS message/push/voice page used for notification preferences when creating a new alert":::

With an action group, there are several ways in which you can respond to the alert. The following options are available for defining the action to take:

- Automation Runbook
- Azure Function
- Email Azure Resource Manager Role
- Email/SMS/Push/Voice
- ITSM
- Azure Logic App
- Secure Webhook
- Webhook

There are two categories to these actions—notification, which means to notify an administrator or group of administrators of an event, and automation, which is taking a defined action to respond to a performance condition.

## Review past performance data

One of the benefits of utilizing the Azure Monitor is the ability to easily and quickly review past metrics that were gathered. If you examine a resource, you note a datetime picker in the upper right-hand corner. Azure Monitor Metrics will be retained for 93 days, after which they're purged, however you do have the option to archive them to Azure Storage.

:::image type="content" source="../media/module-44-optimize-resources-final-12.png" alt-text="A screenshot of the metrics dashboard where you can filter by different time range":::

You're also able to select a smaller window of time such as the last 30 minutes, last hour, last 4 hours, or last 12 hours as an example. The flexibility of Azure monitor allows administrators to quickly identify issues and to potentially diagnose past issues.

## SQL Server metrics that matter

Microsoft SQL Server is a well instrumented piece of software that collects a great deal of performance metadata. The database engine has metrics that can be monitored to help identify and improve performance-related issues. Some operating system metrics are only viewable from within performance monitor while others can be accessed through T-SQL queries, in particular, by selecting from the dynamic management views (DMVs). There are some metrics that are exposed in both locations so knowing where to identify specific metrics is important. For example, use the read/write counts and I/O stall times from [`sys.dm_io_virtual_file_stats`](/sql/relational-databases/system-dynamic-management-views/sys-dm-io-virtual-file-stats-transact-sql) to calculate average read/write latency for data and transaction log files. Performance Monitor provides average seconds per disk read and write for the disk volume. Combining file-level and volume-level measurements helps determine whether a performance issue is related to database activity or the underlying storage.
