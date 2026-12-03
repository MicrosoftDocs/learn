::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=25606830-ef7e-431d-bae0-456620ea9587]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

You can understand the seven integrations by the roles they play in the retailer's solution. Each extends a different part of the Databricks data lifecycle rather than replacing every other service.

## How do the integrations fit together?

Each integration has a different role in the solution:

- **Microsoft Fabric** uses Databricks data through references or curated OneLake outputs.
- **Power BI** provides semantic models and reports using Import or DirectQuery.
- **Visual Studio Code** supports the engineers developing Databricks workloads.
- **Power Platform** supplies business applications and connects events to data processing.
- **Copilot Studio** combines conversations with knowledge sources and analytical tools.
- **Microsoft Purview** supports discovery and lineage in existing governance environments.
- **Microsoft Foundry** hosts agents that use Genie alongside other capabilities.

## What are the main distinctions to remember?

Referencing data differs from storing a copy. A local development environment differs from the engine processing the data. A knowledge source supplies information, while an analytical tool provides a capability. Metadata discovery and lineage explain assets and dependencies, but don't grant query access.

Across all these patterns, a connection doesn't automatically transfer each user's permissions or guarantee a correct business answer. Understanding each service's responsibility helps you explain where an integration fits and what it doesn't provide.

## Where can you learn more about Genie?

Explore these modules for guidance on using Genie or preparing it for your organization:

- [Use Azure Databricks Genie in Microsoft Teams and Microsoft 365 Copilot](/training/modules/use-azure-databricks-genie-teams-m365-copilot/) focuses on asking data questions and interpreting answers as a business user.
- [Configure Azure Databricks Genie for Microsoft Teams and Microsoft Copilot](/training/modules/configure-azure-databricks-genie-teams-microsoft-copilot/) covers preparation and configuration for administrators and data engineers.

::: zone-end
