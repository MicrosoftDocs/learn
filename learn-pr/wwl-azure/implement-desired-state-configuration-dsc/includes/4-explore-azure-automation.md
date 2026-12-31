> [!IMPORTANT]
> Azure Automation State Configuration will retire on September 30, 2027. Use [Azure Machine Configuration](/azure/governance/machine-configuration/overview) for new deployments, and plan to transition existing nodes before that date.

**Azure Automation State Configuration (DSC)** is an **Azure** cloud-based implementation of **PowerShell DSC**, available as part of **Azure Automation**. **Azure Automation State Configuration** allows you to write, manage, and compile **PowerShell DSC** configurations, import **DSC Resources**, and assign configurations to target nodes, all in the cloud.

## Capabilities for existing deployments

If you already use **Azure Automation State Configuration**, it provides the following capabilities until it retires:

### Built-in pull server

**Azure Automation State Configuration** provides a **DSC pull server** similar to the **Windows Feature DSC service** so that target nodes automatically receive configurations, conform to the desired state, and report back on their compliance. The built-in pull server in **Azure Automation** eliminates the need to set up and maintain your own pull server.

### Centralized management

You can manage all your **DSC configurations**, **resources**, and target nodes from the **Azure portal** or **PowerShell**. This centralized management simplifies configuration deployment and monitoring across your entire infrastructure.

### Integration with Log Analytics

Nodes managed with **Azure Automation State Configuration** send detailed reporting status data to the built-in pull server. You can configure **Azure Automation State Configuration** to send this data to your **Log Analytics workspace** for advanced monitoring, alerting, and compliance reporting.

## Configuration workflow

The general process for how **Azure Automation State Configuration** works is as follows:

### Step 1: Create a PowerShell configuration script

Create a **PowerShell** script with the **configuration** element. This script defines the desired state for your target nodes using **DSC** syntax.

### Step 2: Import and compile the configuration

Run the [`Import-AzAutomationDscConfiguration`](/powershell/module/az.automation/import-azautomationdscconfiguration) cmdlet with the `-Published` parameter to import the script into **Azure Automation**, and then compile the configuration into a **MOF file**. The **MOF (Managed Object Format) file** is transferred to the **DSC pull server**, provided as part of the **Azure Automation** service.

### Step 3: Assign configurations to nodes

Define the nodes that will use the configuration, and then apply the configuration. The nodes automatically pull the configuration from the **DSC pull server** and apply it to maintain the desired state.

:::image type="content" source="../media/dsc1-127af77c.png" alt-text="Diagram showing DSC workflow from configurations to node configurations to nodes.":::

## Understanding MOF files

For more information about **Managed Object Format (MOF) files**, visit [Managed Object Format (MOF) file](/windows/win32/wmisdk/managed-object-format--mof-).
