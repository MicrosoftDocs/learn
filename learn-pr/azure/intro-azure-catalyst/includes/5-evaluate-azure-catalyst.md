Azure Catalyst is a useful starting point when you need evidence for a migration decision and a way to connect planning with execution. Evaluate it against your requirements rather than assuming that a central migration hub supports every workload or removes all migration work.

## Apply decision criteria

| Criterion | Azure Catalyst can be a fit when... | Investigate further or consider alternatives when... |
| --- | --- | --- |
| Destination | You plan to assess or move workloads to Azure. | Your primary goal is a move to a non-Azure destination. |
| Workload coverage | Your source environment, workload type, and intended target are supported. | Your application or migration method falls outside the supported scenarios. You might need specialist or partner tools. |
| Discovery data | You can supply inventory and the configuration or performance data needed for your assessment. | Access restrictions or incomplete data prevent a representative assessment. Resolve those gaps before relying on recommendations. |
| Migration scope | You need to compare targets, understand dependencies, or coordinate several workloads. | You only need an application-specific deployment process and already have an approved target design. Evaluate the target service's deployment tools. |
| Operational goal | You need migration and modernization planning and execution. | You need ongoing disaster recovery, backup, or production monitoring rather than a migration. Evaluate services designed for those needs. |
| Feature availability | The required capabilities are available in your environment and acceptable under your policies. | You depend on preview capabilities that your organization doesn't permit for the intended use. |

For ongoing disaster recovery, evaluate Azure Site Recovery rather than treating a migration project as a failover solution. Azure Catalyst focuses on assessing and moving workloads; it doesn't replace a recovery strategy for the environment you operate afterward.

## Weigh rehosting against modernization

Developers and solution architects bring different information to the decision:

- Developers identify application dependencies, compatibility issues, required code changes, and tests that establish functional correctness.
- Solution architects evaluate target services, connectivity, security, availability, and operational responsibilities.

Rehosting on Azure virtual machines can be worth evaluating when a near-term move and limited application changes are priorities. Modernizing to managed services can be worth evaluating when reducing infrastructure management is important and the team can address compatibility and application changes.

Neither approach guarantees a lower cost or a shorter project. Compare the assessment results with the business case, deadlines, and the effort needed to remediate blockers. Different components of the same application can require different decisions.

## Account for data, access, and cost

Before adopting the service, confirm that you can meet discovery and migration prerequisites. Review required permissions, credential handling, network connectivity, and the data collected for your chosen discovery approach.

Don't equate a free migration service with a free migration project. Azure resources used for replication, testing, and production can incur charges, and partner tools can have separate charges. Use current pricing and tool documentation to evaluate your scenario.

Review estimated costs with their assumptions. A target that looks inexpensive under one region, licensing choice, or utilization pattern might not meet your actual requirements.

## Apply the criteria to the ordering application

The ordering team has a clear Azure destination, an incomplete inventory, and dependencies across tiers. Azure Catalyst is a reasonable starting point for discovery and assessment, provided the workloads and intended targets are supported.

The team shouldn't approve a full migration based only on an agent summary. It should gather representative data, review dependencies and blockers, compare target options, and validate the application in the target environment before a production move.

Use the [Azure Catalyst support matrix](/azure/migrate/migrate-support-matrix) to check coverage and [common questions](/azure/migrate/resources-faq) to review the distinction between migration and disaster recovery.
