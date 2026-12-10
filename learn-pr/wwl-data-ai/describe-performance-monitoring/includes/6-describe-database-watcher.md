One of the benefits of using any of the products part of the Azure SQL family is the monitoring capability that is built into Azure platform. 

[Database watcher](/azure/azure-sql/database-watcher-overview) is a robust monitoring solution designed specifically for [Azure SQL Database](https://azure.microsoft.com/products/azure-sql/database/) and [Azure SQL Managed Instance](https://azure.microsoft.com/products/azure-sql/managed-instance/). This tool provides comprehensive insights into the performance, configuration, and overall health of your databases. It collects detailed monitoring data from various sources, including databases, elastic pools, and SQL managed instances, and ensures that you have a clear and detailed view of your SQL estate.

> [!IMPORTANT]
> Database watcher remains in preview and retires on April 30, 2027. Since November 9, 2026, you can't create new watcher resources or edit existing ones. Existing watchers continue collecting data until retirement. Plan a transition to Database Hub in Microsoft Fabric. For the timeline and transition guidance, see the [database watcher overview](/azure/azure-sql/database-watcher-overview).

## How database watcher works

One of the key features of Database watcher is its ability to gather and store monitoring data in a central data store within your Azure subscription. This data can then be analyzed using tools like Azure Data Explorer or Real-Time Intelligence in Microsoft Fabric, allowing for quick ingestion and analysis of time-series monitoring data.

Existing watchers collect predefined datasets at dataset-specific intervals, such as every 10 seconds for SQL performance counters or every five minutes for database configuration. Retention is configured in the data store. For details, see [Database watcher data collection and datasets](/azure/azure-sql/database-watcher-data).

This tool also offers a range of dashboards in the Azure portal, providing a single-pane-of-glass view of your entire SQL estate. These dashboards offer detailed insights into each monitored resource, allowing you to quickly identify and address any issues. Additionally, Database Watcher supports parameterized templates for common alert rules, and the ability to create custom alerts, ensuring that you're always notified of critical events.

:::image type="content" source="../media/database-watcher.png" alt-text="Diagram showing database watcher components and data flow from monitored resources to watcher to data store to Azure portal dashboards.":::

Database watcher requires a data store for the monitoring data it collects. You can use a database on an [Azure Data Explorer](/azure/data-explorer/data-explorer-overview) cluster or on a free Azure Data Explorer cluster or you can use a [Real-Time Intelligence](/fabric/real-time-intelligence/overview) database in Microsoft Fabric.

## Plan for database watcher retirement

The creation procedure is no longer available. Review your existing watchers and follow the transition guidance in the [database watcher overview](/azure/azure-sql/database-watcher-overview) before retirement.

Retirement doesn't delete the Azure Data Explorer or Fabric data store, and retained resources can continue to incur charges. Review retention settings and recreate and test any required alerts in the replacement monitoring solution.