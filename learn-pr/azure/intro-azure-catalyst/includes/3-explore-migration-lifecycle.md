Azure Catalyst organizes the migration journey around three phases: Decide, Plan, and Execute. Each phase answers a different question, and findings can lead you to revisit earlier decisions.

## Decide: understand your environment

Discovery identifies the workloads in your environment. The Azure Catalyst appliance collects server configuration and performance data and sends it to the service. This ongoing collection helps you understand both what resources exist and how they behave.

Other discovery approaches include importing inventory data and using Azure Catalyst Collector for a snapshot of an environment without continuous Azure connectivity. The appropriate approach depends on your source environment, connectivity restrictions, and the data you need.

For the ordering application, discovery helps replace separate spreadsheets with an inventory the migration team can review. You still need application owners to confirm business context, ownership, and whether an asset should move at all.

A business case uses inventory and cost assumptions to compare staying on-premises with moving to Azure. It can help you examine total cost of ownership, estimated savings, and the financial effect of different migration strategies.

A business case isn't a price guarantee. Review the assumptions and scope with the people responsible for finance, licensing, and operations before using it to justify an investment.

## Plan: evaluate targets and dependencies

An assessment evaluates discovered workloads for a selected Azure target. Its main outputs help you understand:

- Readiness: Whether the workload is suitable for the target and which issues need attention.
- Sizing: The recommended Azure resource configuration, based on the selected sizing approach and available data.
- Estimated costs: The estimated cost of running the assessed workload on the selected target.

For example, you might assess servers for Azure VMs, SQL Server workloads for Azure SQL targets, and supported web applications for Azure App Service. Check the current assessment documentation for the available targets and discovery requirements.

Assessments are point-in-time results. Their recommendations depend on source configuration, collected performance data, and settings such as the target region, pricing options, performance history, and sizing buffer. If the ordering application has seasonal demand, a short period of quiet activity might not represent its needs.

Dependency analysis helps you understand network connections between servers. These connections inform application boundaries and migration sequencing. A web server that appears ready in isolation might still rely on a database that the team hasn't included in its migration plan.

Review the technical findings with application owners. An assessment doesn't prove that every business workflow will function after migration, so application testing remains part of your plan.

## Execute: coordinate the move

During execution, migration tools move supported workloads to Azure. Azure Catalyst integrates migration capabilities and works with other Microsoft and partner tools. The method and prerequisites vary by workload and target.

For coordinated migrations, a wave groups resources that you intend to move together. Azure Catalyst generates a wave execution plan from the resources, target services, and migration methods. Teams review the generated steps and dependencies, supply required inputs, and customize the plan before starting it.

> [!NOTE]
> Wave planning and execution are in preview. Confirm current support and organizational policies before depending on these capabilities.

For the ordering application, a wave can help coordinate database and web-tier work rather than treating each server as an unrelated task. People remain responsible for application-specific validation and critical approval decisions.

Wave orchestration can run independent work in parallel while respecting dependencies. It doesn't mean every workload has a fully automated migration path. Unsupported migrations require work outside Azure Catalyst, with manual coordination and completion tracking.

> [!IMPORTANT]
> Pausing or canceling a wave doesn't undo underlying migration operations. Plan recovery procedures separately; don't treat execution controls as automatic rollback.

Azure Catalyst also supports direct server migration without creating a wave. Choose the supported execution approach that fits the coordination needs of your migration.

For more information, see [assessment types](/azure/migrate/concepts-assessment-overview) and [wave migrations](/azure/migrate/wave-migrations-overview).
