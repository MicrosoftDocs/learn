::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=1bdefe94-190e-4e5e-9638-30d59d13e24c]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Before creating an agent, explore whether a model can perform the intended task. A **playground** is an interactive test environment in which you submit prompts, inspect responses, and refine configuration without first building an application.

## Browse the model catalog

The **model catalog** in Foundry Toolkit helps you find a model for your task. Before choosing one, consider:

- **Capabilities**: Does the model support tool calling and, if required, image input?
- **Availability**: Is it supported in your project's region, with sufficient quota?
- **Quality, latency, and cost**: Does it meet the needs of your users at an acceptable response time and price?

![Screenshot of the Foundry Toolkit model catalog in Visual Studio Code.](../media/model-catalog.png)

## Deploy a model

Select or create a Foundry project in **My Resources**, then use the model catalog to deploy your chosen model to that project. A **model deployment** makes the model available for inference: processing prompts and generating responses.

Before deploying, confirm that you're using the intended project and that the model is available in its region with sufficient quota. After deployment, you can test the model in the chat playground and later select the deployment when configuring an agent.

> [!NOTE]
> A model deployment and a saved agent are separate resources: deploying the model doesn't create your agent.

## Test prompts in the model chat playground

Open the deployed model in the model chat playground. Start with an ordinary question, such as asking about a historical figure related to computing. Then ask a follow-up that refers to the previous response. The playground includes conversation context so that the model can interpret references such as "her work".

![Screenshot of the Foundry Toolkit model playground in Visual Studio Code.](../media/chat-response.png)

Conversation history isn't permanent model learning. Clear the conversation to test a request without earlier messages influencing it.

Use these tests to assess whether the model meets your task's needs before creating a prompt agent that adds instructions and tools.

::: zone-end
