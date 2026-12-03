You work in IT Operations at Contoso. This month, you need to patch 16 Windows Server 2025 and Ubuntu Linux VMs across six business workloads without interrupting customer orders or a pay run. You use Azure Update Manager to schedule updates for the approved VMs and find out what each VM installed. Each workload owner decides whether the application has recovered. If it hasn't, you hold the next group of VMs rather than putting the rest of the workload at risk.

:::image type="content" source="../media/1-contoso-fleet-update-architecture.svg" alt-text="Diagram that shows Contoso patching 16 VMs across six workloads. Each workload owner decides whether the next wave can start.":::

Two of the 16 VMs you're responsible for serve customer orders. The patch operator updates one first: the **canary**. The other replica keeps serving customers, so even a successful order lookup through the load balancer can hide the canary's failure. Before approving the second replica, the orders owner needs to see a lookup succeed **on the patched instance**. That result says nothing about payroll or supplier payments: for those workloads, their owners might check that a payroll preview matches its control totals or that the payment service can read a pending batch without releasing funds.

:::image type="content" source="../media/1-orders-canary-architecture.svg" alt-text="Diagram that shows the load balancer sending orders to orders-02 while a direct lookup on the patched orders-01 times out.":::

> [!NOTE]
> A **canary** is a representative VM that receives an update first so the team can spot problems before patching the rest of the workload. Test the application on that VM directly. If an order lookup fails there, hold the next wave even if Azure reports that installation succeeded.

Azure Update Manager gives you one place to see which Windows and Linux VMs are missing security updates and to schedule their installation. You can check for updates on demand or enable an assessment every 24 hours. An assessment doesn't install anything: it asks the Windows Update client or Ubuntu's APT package manager which updates are available from the VM's configured source.

When you're ready to patch, you can install selected updates on demand or use a maintenance configuration to set the target VMs, update classifications, maintenance window, and reboot policy. After the run, Update Manager shows which updates installed, failed, or remain pending on each VM, along with its reboot status. A successful installation on `orders-01` doesn't tell you whether it can serve an order lookup. Keep `orders-02` on a separate schedule and wait for the orders owner's approval before scheduling its updates.

:::image type="content" source="../media/1-update-manager-patch-workflow.svg" alt-text="Diagram that shows Update Manager assessing, installing, and reporting updates before the orders owner tests the patched replica.":::

> [!NOTE]
> Update Manager is distinct from the retired Azure Automation Update Management solution and doesn't require its Log Analytics workspace or agent architecture. An Azure Automation runbook can handle maintenance events without being the patching engine.
