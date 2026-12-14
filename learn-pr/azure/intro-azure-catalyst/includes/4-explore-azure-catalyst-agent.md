Azure Catalyst agent provides a conversational way to explore migration questions using data in your Azure Catalyst project. It helps you interpret inventory, assessments, and business cases instead of reviewing each result in isolation.

The agent is available through Azure Copilot and Azure Catalyst in the Azure portal. Access requires an Azure subscription with appropriate permissions and Azure Copilot enabled for your tenant. 

> [!NOTE]
> The Azure Catalyst overview identifies Azure Catalyst agent as a preview experience. Its documentation also labels application discovery and analysis, business case analysis, and wave planning and execution as preview capabilities. Confirm current availability before planning adoption.

## Ask questions grounded in your project

For the ordering application, you might ask the agent to:

- Summarize the discovered inventory and identify workloads with operating systems that are no longer supported.
- Explain assessment blockers and the rationale behind target sizing recommendations.
- Compare rehosting on Azure virtual machines with modernizing to managed services.
- Summarize the factors behind estimated savings in a business case.

The agent uses available project data to make these conversations relevant to your environment. Missing discovery data or incomplete assessments still need attention; asking a question doesn't replace gathering the evidence.

## Use guidance to develop a plan

Azure Catalyst agent can help identify application groupings using workload metadata, software inventory, and network dependencies. Review these groupings with application owners, especially when shared services or unclear ownership affect application boundaries.

The agent can also propose migration waves and explain the grouping and sequencing. You review and configure proposed waves before committing them. Wave planning and migration execution are distinct activities: you still need to choose migration methods, satisfy prerequisites, and prepare execution.

Another capability is generating an Azure landing zone configuration based on requirements such as target regions, compliance needs, and connectivity. A landing zone provides a foundation for the Azure environment where workloads run. Treat a generated configuration as material for architecture and governance review, not proof that your target environment is approved or deployed.

## Keep recommendations separate from authorization

Use the agent to explain and compare options, not as evidence that a migration has already happened.

For example, a recommendation to move the ordering database to a managed service doesn't establish that the application is compatible, the database has migrated, or the business has approved the change. Review assessment evidence, confirm requirements, and follow the migration workflow.

During execution, the agent can summarize status and provide contextual guidance. Migration execution continues through Azure Catalyst's migration workflows, where teams prepare the work and make required approval decisions.

For more information and example prompts, see [Azure Catalyst agent](/azure/migrate/azure-copilot-migration-agent).
