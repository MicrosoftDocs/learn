::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8659af33-3b16-40de-9b05-12ccf6b33e74]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer wants an agent that answers sales and inventory questions in natural language. Copilot Studio provides the conversational experience, while Databricks supplies business data or an analytical capability.

## What is the difference between knowledge and a tool?

A **knowledge source** supplies information that helps ground an agent's answers. Databricks tables can serve as knowledge for a Copilot Studio agent, connecting its responses to selected business data.

A **tool** provides a capability the agent can invoke. **Genie** is a Databricks analytical capability that interprets natural-language questions using curated data and business context. Connecting Genie as a tool lets the agent delegate analytical questions rather than treating every source as general knowledge.

| Role | Contribution to the agent | Retail example |
| --- | --- | --- |
| Databricks knowledge source | Information that grounds an answer | Selected inventory reference data |
| Genie analytical tool | A capability that answers analytical questions | Comparing weekly sales using agreed metric definitions |

Both support natural-language experiences. The distinction is whether the integration supplies information or delegates an analytical task.

## What does each platform do?

Copilot Studio manages the business agent's conversation and determines when to use a tool. Genie handles the analytical request using its Databricks data and business context. The agent incorporates the returned result into its response.

:::image type="content" source="../media/connect-genie-as-tools.svg" alt-text="Screenshot showing an Azure Databricks Genie tool configured in Copilot Studio." border="false" lightbox="../media/connect-genie-as-tools.svg":::

The Genie tool integration uses **Model Context Protocol (MCP)**, a standard for communication between agents and tools. MCP connects the capabilities; it doesn't define what the retailer means by net sales or how returns affect a comparison. Those meanings belong to the analytical context.

For the retailer, reusing curated Genie analytics helps different conversations rely on the same business definitions instead of recreating them in each agent.

## Does an agent automatically inherit each user's data access?

No. Databricks evaluates the identity associated with the data or tool request. A shared application connection represents that application, not automatically the person chatting with the agent.

Conversational access also doesn't guarantee a correct analytical answer. The source data, business definitions, and the agent's interpretation all affect the result. Governance and answer quality remain important even when the interface is natural language.

## Which concept fits the retailer's question?

1. The business already maintains Genie analytics with agreed sales definitions. Which integration reuses that capability?
2. Does calling a tool over MCP define what the retailer means by net sales?

**Reasoning:** A Genie tool reuses the analytical capability. MCP provides a communication standard, while business definitions come from the curated analytical context.

::: zone-end
