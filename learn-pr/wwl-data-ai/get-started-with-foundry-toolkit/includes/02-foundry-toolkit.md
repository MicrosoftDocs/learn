::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=d7110ab3-6902-4e14-ba0b-818fae6ccfbf]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Building an AI application often involves switching between code, model configuration, and tools for testing responses. Visual Studio Code and the Microsoft Foundry Toolkit extension bring these activities into one development environment.

## Visual Studio Code

**Visual Studio Code** is a free code editor for Windows, macOS, and Linux. You can use it to open a project folder, edit source files, run commands in an integrated terminal, and debug applications without switching to a separate tool for each task. Integration with GitHub Copilot makes it a great choice for AI-assisted software development, including the development of AI apps and agents.

![Screenshot of Visual Studio Code.](../media/github-copilot-chat.png)

The interface includes an editor area for working with files and an **activity bar** for switching between views, such as the file Explorer, source control, and extensions. The **Command Palette** provides a searchable way to find and run commands.

**Extensions** add support for languages, services, and development workflows. You install them from the Extensions view to tailor the editor to the work you need to do.

## Extend Visual Studio Code with Foundry Toolkit

**Microsoft Foundry Toolkit** is an extension that adds AI development capabilities to Visual Studio Code. It brings model exploration, interactive testing, and agent configuration alongside your application code, so you can experiment with AI capabilities before integrating them into an application.

With Foundry Toolkit, you can:

- **Explore models**: Browse the model catalog and choose a model for your task.
- **Test prompts**: Use playgrounds to submit prompts, inspect responses, and refine instructions.
- **Build agents**: Use Agent Builder to configure instructions and connect tools that retrieve information or perform actions.
- **Work with Foundry resources**: Access your project's model deployments, agents, tools, and knowledge sources from the editor.

For example, you can test how a model answers computing history questions, configure an agent with a defined scope and access to reference material, and then write client code that calls the agent, all within Visual Studio Code.

The extension provides the development interface; Microsoft Foundry provides the cloud services used in this module. To work with those services, you sign in to Azure and select a Foundry project. Your account needs appropriate permissions, and model availability depends on region, quota, and supported capabilities.

> [!IMPORTANT]
> Models and tools can incur Azure charges. A playground in Visual Studio Code can call a cloud service; using a local editor doesn't make inference local or free. Review costs and remove lab resources when you're finished.

When installed in Visual Studio, the Foundry Toolkit extension is accessed in the activity bar on the left edge of the Visual Studio Code interface.

![Screenshot of the Foundry Toolkit extension in Visual Studio Code.](../media/create-project.png)

The extension separates resources from development activities:

- **My Resources** shows the selected project and its models, agents, tools, and knowledge sources.
- **Developer Tools** provides activities such as browsing the model catalog, using playgrounds, and creating agents.
- **Help And Feedback** provides guidance and links to documentation.

Setting the correct project is important. A model or index in another project might not appear when you configure your agent. Check the subscription, project, and model deployment before troubleshooting an apparently missing resource.

::: zone-end
