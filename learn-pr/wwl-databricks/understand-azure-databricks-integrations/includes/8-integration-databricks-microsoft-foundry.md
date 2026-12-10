::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=5498396c-edf0-47a7-b369-cf809e92ee9e]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer's engineering team builds an assistant in Microsoft Foundry that combines several capabilities. The Databricks integration lets that assistant use Genie analytics as a tool rather than requiring a separate copy of the sales data.

## What does Genie add to a Foundry agent?

A Foundry agent manages a conversation and uses tools to perform tasks. The **Azure Databricks Genie tool** supplies an analytical capability backed by Databricks data and curated business context.

For the retailer, an assistant might combine product information from one tool with sales comparisons from Genie. The tools contribute different capabilities to a single conversation. Genie doesn't replace the agent, and the agent doesn't replace the Databricks analytical engine.

:::image type="content" source="../media/foundry-data-flow.svg" alt-text="Diagram showing a Foundry agent sending analytical requests through MCP to Databricks Genie." border="false" lightbox="../media/foundry-data-flow.svg":::

## What connects the agent to Databricks analytics?

The integration uses **Model Context Protocol (MCP)**, a standard for communication between agents and tools. Foundry sends an analytical request to Genie and uses the returned result in its response.

The responsibilities remain distinct:

| Component | Main responsibility | Retail example |
| --- | --- | --- |
| Foundry agent | Manage the conversation and use relevant tools | Combine product context with a sales explanation |
| Genie | Interpret analytical questions using curated business context | Compare net sales across periods |
| Databricks | Process data and enforce source access | Query the authorized sales data |

MCP supplies the connection between capabilities. It doesn't define the retailer's sales metrics, make every answer correct, or grant access to restricted data.

## How does this relate to Copilot Studio and governance?

Both Foundry and Copilot Studio can consume Genie analytics. The difference in this module is where the agent is built and managed, not a requirement for each platform to own a separate sales dataset.

This illustrates **reuse of an analytical capability**: more than one agent experience can rely on curated Databricks analytics. The platform hosting the conversation and the platform answering the data question don't have to be the same.

Access to an agent and access to its underlying data are still separate. Databricks evaluates the identity used by the tool request. A conversational interface doesn't remove source permissions, and a shared application identity doesn't automatically represent each person using the assistant.

## Which responsibility belongs to each platform?

1. An assistant combines product information with a Genie sales comparison. Which component manages the conversation?
2. Does using the same analytics from Foundry and Copilot Studio inherently require two copies of the sales tables?

**Reasoning:** The Foundry agent manages the conversation and uses the tools' results. Both agent platforms can consume the analytical capability; a different conversation host doesn't inherently require a different copy of the data.

::: zone-end
