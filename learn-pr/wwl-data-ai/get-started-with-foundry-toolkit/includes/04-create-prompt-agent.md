::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8a280eb0-f106-4b85-a88c-a6eea7d0d950]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

After testing a deployed model, you can create a **prompt agent** that combines the model with instructions and tools. Microsoft Foundry manages the agent's execution, while Foundry Toolkit provides an interface for configuring and testing it.

## Create a prompt agent

In Foundry Toolkit, select the Foundry project that contains your model deployment, then use **Create Agent** to create an agent.

![Screenshot of the Create Agent page in Visual Studio Code.](../media/create-agent-page.png)

You can create agents using code, by programming against the Microsoft Foundry Agent Service API or other agent frameworks; or you can build a prompt agent directly in Foundry by using rhe Foundry Toolkit *agent builder* interface.

## Explore the Agent Builder interface

The **Agent Builder** in Foundry Toolkit enables you to configure and test a prompt agent in an interface similar to the model playground.

![Screenshot of the Foundry Toolkit agent builder in Visual Studio Code.](../media/agent-builder.png)

Use the interface to:

- Select the **model deployment** that generates responses.
- Edit **Instructions** to define the agent's role, scope, and response guidelines.
- Attach capabilities in the **Tool** section, such as retrieving information or executing code.
- Submit **test prompts** and inspect responses and tool activity.

Start with the model and instructions. You can connect knowledge and tools after checking the agent's basic behavior.

## Specify instructions

A **user prompt** expresses the current request. A **system prompt** provides higher-level guidance about how the model should behave throughout the interaction. In Agent Builder, the **Instructions** field serves this guiding role.

Useful instructions define the role and scope of the agent, as well as guidelines for how it should respond.

For example:

```text
You are an expert in the history of computing and AI. You only answer questions about significant people and events in the development of computing, and about notable vintage computers. Do not engage in conversations on any topic that is unrelated to computing history.
```

Test an in-scope question, an unrelated question, and an ambiguous question. Refine the instructions based on observed behavior rather than assuming that a written rule will always be followed.

> [!IMPORTANT]
> Instructions guide behavior; they aren't a security boundary or a guarantee of factual accuracy. Use service permissions, tool controls, and application validation to enforce access and protect data.

## Save and test changes

You can iterate on your agent, changing its instructions, adding tools, and testing with interactive prompts.

When you change instructions or tools:

1. Save the updated configuration.
1. Start a fresh conversation to avoid relying on earlier responses.
1. Repeat the relevant test prompts.
1. Check both the final answer and any tool activity.

Keep a small set of representative prompts so that an improvement to one response doesn't hide a regression elsewhere.

::: zone-end
