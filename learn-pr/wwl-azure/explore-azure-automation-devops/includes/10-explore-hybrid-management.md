The **Hybrid Runbook Worker** feature of **Azure Automation** allows you to run runbooks that manage local resources in your private data center on machines located in your data center. **Azure Automation** stores and manages the runbooks and then delivers them to one or more on-premises machines.

The following graphic illustrates a hybrid environment. **DSC** configuration is separate from **Hybrid Runbook Worker** setup:

:::image type="content" source="../media/dsc9-4ce36ece.png" alt-text="Diagram of Azure Automation Hybrid Runbook Worker workflow containing Runbooks, DSC Configurations, Local Server and Local Resources icons.":::

## Hybrid Runbook Worker workflow and characteristics

The following are characteristics of the **Hybrid Runbook Worker** workflow:

- **Worker selection:** You can select one or more computers in your data center to act as a **Hybrid Runbook Worker** and then run runbooks from **Azure Automation**.
- **Worker groups:** Each user **Hybrid Runbook Worker** belongs to a **Hybrid Runbook Worker group**, which you specify when you install the worker.
- **High availability:** A group can include a single worker or multiple workers for high availability.
- **Firewall requirements:** Workers use outbound **Transmission Control Protocol (TCP) 443** to communicate with **Azure Automation**. See [Azure Automation network configuration](/azure/automation/automation-network-configuration#network-planning-for-hybrid-runbook-worker) for required endpoints.
- **Worker communication:** Each active worker polls **Azure Automation** for jobs.
- **Runbook execution:** A worker in the selected group picks up an available job and runs the runbook.

## Deploying Hybrid Runbook Workers

Use the extension-based platform to deploy user **Hybrid Runbook Workers**. For non-Azure machines, use Azure Arc-enabled servers. Onboarding a machine as an **Azure Automation State Configuration** node is a separate, optional configuration-management process, not a prerequisite for a worker. Azure Automation State Configuration retires on September 30, 2027; transition to [Azure Machine Configuration](/azure/governance/machine-configuration/overview) by that date. For deployment steps, see [Deploy an extension-based Hybrid Runbook Worker](/azure/automation/extension-based-hybrid-runbook-worker-install).

## Additional resources

For more information on installing and removing **Hybrid Runbook Workers** and groups, see:

- [Automate resources in your datacenter or cloud by using Hybrid Runbook Worker.](/azure/automation/automation-hybrid-runbook-worker#hybrid-runbook-worker-installation)
- [Hybrid Management in Azure Automation](/azure/automation/automation-hybrid-runbook-worker)
