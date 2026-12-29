When you run at **cloud scale**, you need intelligent logging and monitoring tools that scale to your needs and provide real-time insight into your data. Traditional monitoring approaches that work for a few servers break down when managing hundreds or thousands of resources across multiple regions.

## Understanding Azure Monitor and Log Analytics

**Azure Monitor** is Microsoft's **native cloud monitoring solution** that provides comprehensive observability across your entire estate. Azure Monitor collects monitoring telemetry from different kinds of **on-premises and Azure sources**, creating a unified view of your infrastructure and applications regardless of where they run.

### Azure Monitor architecture and capabilities

**Data collection sources:**

- **Azure resources:** Platform metrics, resource logs, activity logs
- **Applications:** Application Insights SDK telemetry
- **Virtual machines:** Performance counters, event logs, syslog
- **Containers:** Container logs, Kubernetes metrics
- **Custom sources:** [Logs Ingestion API](/azure/azure-monitor/logs/logs-ingestion-api-overview), custom agents

**Management tool integrations:**

Azure Monitor provides **management tools integration**, such as those in Azure Security Center and Azure Automation, enabling ingestion of custom log data to Azure:

- **Azure Security Center:** Security alerts and recommendations flow into Azure Monitor
- **Azure Automation:** Runbook execution logs and automation telemetry
- **Azure Backup:** Backup job status and recovery point information
- **Azure Site Recovery:** Replication health and failover events
- **Third-party tools:** SIEM integrations, ITSM connectors, custom applications

### The Log Analytics data store

The service aggregates and stores this telemetry in a **log data store optimized for cost and performance**. Unlike traditional databases designed for transactional workloads, Log Analytics is specifically built for:

**Performance characteristics:**

- **Fast ingestion:** Handle billions of events per day across thousands of sources
- **Efficient storage:** Columnar compression reduces storage costs by 90% or more
- **Query speed:** Execute complex analytics across terabytes in seconds
- **Scalability:** Automatically scale to handle workload variations
- **Retention flexibility:** Retention varies by table plan and configuration; total retention can be up to 12 years

**Cost optimization features:**

- **Table plans:** Analytics, Basic, and Auxiliary support KQL with different costs, query scopes, and features. See [table plans](/azure/azure-monitor/logs/data-platform-logs#table-plans) and [Basic and Auxiliary query considerations](/azure/azure-monitor/logs/basic-logs-query).
- **Commitment tiers:** Discounts for predictable ingestion volumes
- **Long-term retention:** Retain older data at lower cost according to the table plan
- **Data collection rules:** Filter data before ingestion to reduce costs

### Capabilities of Azure Monitor

With Azure Monitor, you can **analyze data**, **set up alerts**, and get **end-to-end views** of your applications. The platform uses **machine-learning-driven insights** to identify and resolve problems quickly:

**Analysis capabilities:**

- **Log Analytics queries:** Use Kusto Query Language (KQL) to analyze telemetry
- **Workbooks:** Create interactive reports combining queries and visualizations
- **Dashboards:** Pin important metrics and queries to shared dashboards
- **Power BI integration:** Export data to Power BI for advanced reporting

**Alerting capabilities:**

- **Metric alerts:** Trigger on threshold violations or anomalies
- **Log alerts:** Fire when query results meet conditions
- **Activity log alerts:** Notify on Azure resource operations
- **Smart detection:** Automatically identify abnormal patterns

**Insights capabilities:**

- **Application Insights:** APM with distributed tracing and profiling
- **Container Insights:** Kubernetes cluster health and performance
- **VM Insights:** Virtual machine dependencies and process monitoring
- **Network Insights:** Network topology and connectivity analysis

**Machine learning features:**

- **Anomaly detection:** Automatically identify unusual metric patterns
- **Root cause analysis:** Suggest likely causes for performance issues
- **Smart groups:** Cluster related alerts to reduce noise
- **Predictive analytics:** Forecast resource utilization trends

:::image type="content" source="../media/azure-monitor-68847a2c.png" alt-text="Screenshot of Azure Monitor and services covering Insights, Visualize, Analyze, Respond and Integrate monitoring.":::

## Hands-on walkthrough: Collect VM data

Use a Log Analytics workspace, Azure Monitor Agent, and a data collection rule (DCR) to collect Windows performance counters for the next unit. A DCR specifies the data to collect and its destination. The Azure portal can install the agent and associate the DCR with the selected VM.

### Prerequisites

- An Azure subscription and a Log Analytics workspace, with the permissions described in [Collect guest log data from virtual machines](/azure/azure-monitor/vm/data-collection#prerequisites).
- A running Azure Windows VM with an [operating system supported by Azure Monitor Agent](/azure/azure-monitor/agents/azure-monitor-agent-supported-operating-systems) and permission to install the agent and configure its managed identity. See [agent requirements](/azure/azure-monitor/agents/azure-monitor-agent-requirements).
- Permission to create and associate a DCR. Data ingestion and retention can incur charges.

### Create and associate the data collection rule

1. In the Azure portal, open **Monitor** > **Data Collection Rules**, then select **Create**. Choose a subscription, resource group, and a region that matches the destination workspace.
2. On **Resources**, add the Windows VM. Review the managed identity selection: the portal defaults to a system-assigned identity unless a user-assigned identity is specified.
3. On **Collect and deliver**, add a **Performance Counters** data source. Use **Custom** to select the Windows counters `\Processor(_Total)\% Processor Time` and `\Process(*)\% Processor Time`; choose a sampling interval appropriate for your environment. These counters support the CPU and process queries in the next unit.
4. Add an **Azure Monitor Logs** destination and select the Log Analytics workspace. Review and create the rule. The portal installs Azure Monitor Agent if necessary and associates the rule with the VM.
5. Optionally add a Windows events data source. If IIS is installed and writes W3C logs locally, add an [IIS Logs data source](/azure/azure-monitor/vm/data-collection-iis) to collect those logs. These sources require their own DCR configuration; they aren't collected automatically by the performance counter selection.

For detailed portal steps, see [Collect guest log data](/azure/azure-monitor/vm/data-collection) and [Collect performance counters](/azure/azure-monitor/vm/data-collection-performance). For deployment at scale, see [Enable VM monitoring](/azure/azure-monitor/vm/vm-enable-monitoring). Azure Monitor Agent uses managed identity and DCR associations, not a workspace shared key.

### Verify collection

In the workspace, open **Logs**. Check **Heartbeat** to verify that the agent is communicating, then check **Perf** for the selected counters. The following unit provides queries for both tables. If records don't appear, verify the VM extension, managed identity, DCR association, and destination as described in [Verify operation](/azure/azure-monitor/vm/data-collection#verify-operation).

Allow time for data to arrive after creating the rule. [Ingestion latency](/azure/azure-monitor/logs/data-ingestion-time) varies with the source, collection, and network; check the actual records rather than assuming a fixed delay. You can compare performance during normal VM activity and an authorized test workload. Avoid stressing a production VM.

### How the data flows

Azure Monitor Agent collects the data selected by associated DCRs and sends it to the configured destination. Performance counters sent to a Log Analytics workspace appear in **Perf**; Windows events appear in **Event**, and IIS logs appear in **W3CIISLog** when configured. Agent disk requirements vary by operating system; see [agent requirements](/azure/azure-monitor/agents/azure-monitor-agent-requirements#disk-space).

## Summary

You used a Log Analytics workspace and configured an Azure Monitor Agent data collection rule for a Windows VM. The rule selects performance counters and routes them to the workspace. You also learned how to verify agent heartbeats and collected records, and how to add Windows event or IIS logs when needed.

### Next steps

In the next unit, use Kusto Query Language (KQL) to query and visualize the collected performance counters.

### Key takeaways

- Azure Monitor Agent uses managed identity and associated DCRs to collect selected data.
- Performance counters sent to Log Analytics are stored in the **Perf** table.
- Collection frequency affects data volume and cost. Ingestion latency varies by source.
