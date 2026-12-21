GitHub Copilot in Visual Studio Code supports the following chat interfaces:

- The **Chat View** provides an AI assistant that's available to help you at any time.

- The **Quick Chat** window can be used to ask a quick question and then get back into what you're doing.

- The **Inline Chat** interface opens directly in the editor for contextual interactions while you're coding.

The Chat view and Quick Chat window enable interactive multi-turn conversations with the AI. Both of these interfaces provide a way to ask questions, get help with a coding problem, and generate code. The Chat view is a more robust interface that provides a full chat experience, while the Quick Chat window is designed for quick interactions.

The Inline chat interface is designed to provide contextual help and code suggestions while you're coding. The inline chat interface is available in the editor, and it allows you to ask questions and get help with specific code snippets.

## Generate code using the Chat view

The Chat view provides a managed environment for conversations between you and the AI pair programmer. You can use the Chat view to ask questions, get help with coding problems, and generate code. The Chat view is designed to be a more interactive and conversational experience than the inline chat interface.

By default, the Chat view is located in the Secondary Side Bar on the right side of the Visual Studio Code window.

When you start a chat session, three choices shape how the AI responds:

- **Agent type**: determines where the agent runs. Select a type from the **Agent Target** dropdown in the Chat view. Select **Local** to run the agent interactively in the editor with full access to your workspace, tools, and models. Other options include Copilot CLI, Cloud, and third-party providers.
- **Agent**: determines the role or persona of the AI. Select an agent from the **agent picker** in the Chat view. The three built-in local agents are Ask, Plan, and Agent.
- **Permission level**: controls how much autonomy the agent has for invoking tools and terminal commands. Options are **Default Approvals**, **Bypass Approvals**, and **Autopilot**.

### Use Ask mode to explore and generate code suggestions

Ask mode is designed to help you understand your code, investigate implementation options, and explore potential solutions before making changes. GitHub Copilot acts as a conversational assistant, answering coding questions, explaining programming concepts, and suggesting code implementations.

Unlike Agent mode, Ask mode does not autonomously modify project files or execute development tasks. Instead, it provides explanations, recommendations, and code snippets that you can review and use in your implementation.

Use the following process to explore and generate code suggestions with Ask mode:

1. **Open the Chat view and select Ask.**

   Start a new chat session and select **Ask** from the agent picker.

2. **Add relevant context to the chat.**

   Provide Copilot with the information it needs to understand your project and requirements. You can use the **Add Context** button to attach relevant files, folders, and other available resources.

   You can also use context references in your prompts. For example, use `#codebase` to ask Copilot to search your workspace for relevant implementation details or reference a specific file using `#` followed by its name.

   You can also open relevant files in the editor or select code to provide additional context.

3. **Ask questions to explore the feature you want to implement.**

   Use natural-language prompts to investigate implementation approaches, understand unfamiliar libraries, and evaluate possible solutions.

   For example:
   - How do I add a login page to this application?
   - What are the best practices for implementing authentication in React?
   - How do I use the `@mui/material` library to create a login form?

4. **Describe the code feature you want Copilot to generate.**

   Once you understand the implementation requirements, enter a prompt describing the code you need.

   For example:

   ```text
   Create code to obtain a book title. Prompt the user with
   "Enter a book title to search for". Read the user's input
   and validate that the book title is not null or empty.
   ```

5. **Review the suggested code in the Chat view.**

   Copilot generates a response that can include explanations, implementation recommendations, and code snippets.

   Review the suggested implementation to ensure that it meets your requirements. You can submit follow-up prompts to request changes, ask for additional details, or explore alternative implementations.

6. **Use the suggested code in your project.**

   When Copilot provides a code block, use the available response actions to copy or insert the suggested code into your editor. The available actions depend on the response and the current editor context.

   Review the code in the editor and make any necessary adjustments before using it in your application.

   If you want Copilot to implement the feature directly, switch to Agent mode and provide the implementation requirements. Review the resulting changes before keeping them.

    - **Apply**: Applies the code suggestion to the current file in the editor.
    - **Insert**: Inserts the code suggestion at the current cursor position in the editor.
    - **Copy**: Copies the code suggestion to the clipboard.

7. Continue to iterate and refine the new feature with more prompts if needed.

### Use the Plan agent to plan before coding

The Plan agent is designed to help you research and plan a task before writing any code. When you use the Plan agent, GitHub Copilot analyzes your codebase, asks clarifying questions, and creates a structured, step-by-step implementation plan. Once the plan is finalized, you can hand it off to an implementation agent.

For the authentication example below, model choice can support the planning work without changing the Plan agent's role. If available, select **Copilot Fusion** in the model picker and consider **Fusion High** for a plan that spans login screens, server routes, and token validation. Fusion routes the prompt to suitable models and can use additional model calls to critique the draft. Ask the Plan agent to identify affected components and verification steps before implementation. Model-assisted critique doesn't establish that authentication is secure, and the additional calls can increase response time and AI credit usage. See [About GitHub Copilot Fusion](https://docs.github.com/copilot/concepts/models/copilot-fusion) for availability and effort-level details.

1. Open the Chat view and select **Plan** from the agent picker.

1. Add context to the chat.

    The Plan agent uses read-only tools and codebase analysis to research your task. You can add files and folders to the chat to provide additional context.

1. Construct a prompt that describes the task you want to plan.

    Your prompt should include a description of the feature or task you want to implement. For example:

    ```plaintext

    Implement a user authentication system with OAuth2 and JWT.

    ```

1. Answer any clarifying questions that the Plan agent asks.

    The Plan agent researches your task and may ask questions to resolve ambiguities before drafting a plan.

1. Review the proposed plan.

    The Plan agent provides a high-level summary, a breakdown of implementation steps, verification criteria, and documented decisions. You can iterate on the plan by providing feedback.

1. Once the plan is finalized, use the buttons to start implementation or to open the plan in the editor for further review.

    You can choose to implement the plan in the same chat session, or start a background or cloud agent session to work on the implementation autonomously.

    For an authentication change you want to continue from another device, start a **Cloud** session and provide the approved plan, repository, branch, and verification criteria. The connected cloud experience and resumable cloud sandboxes are generally available on paid plans, subject to access policies. You can start the cloud task on GitHub.com or GitHub Mobile and continue the same session in a supported client such as VS Code, Copilot CLI, or the Copilot app. Cloud tasks can also start from Slack or Teams.

    The sandbox executes commands on GitHub-hosted infrastructure, not your computer, and preserves a snapshot when stopped so you can resume the work. Open the existing session to continue; starting another session creates a different task. Local uncommitted files, dependencies, and editor tools aren't automatically transferred. If the repository requires `copilot-setup-steps.yml`, a Windows environment, or self-hosted runners, use an **Actions** environment instead of assuming a cloud sandbox provides that setup.

    VS Code's cloud-sandbox session integration is currently experimental. Where available, enable `chat.agentHost.cloudSandbox.enabled` and select **Cloud** in the **Agents** window. Review changes and test results in the connected session before creating or merging a pull request. See [Run agent sessions in the cloud](https://code.visualstudio.com/docs/agents/run/cloud-sandbox-sessions).

    Cloud sandbox compute and memory costs draw from the same plan-specific, dollar-based included compute allowance as eligible GitHub Actions runner usage. Larger runners can draw from that pool on GitHub Team and GitHub Enterprise Cloud. The allowance resets each billing cycle; additional usage follows the account's rates, budgets, and payment settings. AI credits and snapshot-storage charges are separate. See [Billing for cloud and local sandboxes](https://docs.github.com/billing/concepts/product-billing/cloud-and-local-sandboxes).

### Use the Agent to generate code

When you use GitHub Copilot in Agent mode, GitHub Copilot acts as an autonomous agent that can take actions on your behalf. You can ask GitHub Copilot to perform specific tasks, and it generates code based on your requests.

> [!IMPORTANT]
> Copilot Chat uses GitHub AI Credits based on the model's rates for input, output, and cached tokens. Agent mode can make multiple model calls within one task, so usage includes more than the prompts you enter. Monthly included allowances depend on your plan; Copilot Business and Copilot Enterprise share included credits across the organization or enterprise. Review your usage and spending controls before starting a large coding task. See [usage-based billing for individuals](https://docs.github.com/copilot/concepts/billing-and-usage/individuals/billing) and [usage-based billing for organizations and enterprises](https://docs.github.com/copilot/concepts/billing-and-usage/organizations-and-enterprises/billing).

1. Open the Chat view and select **Agent** from the agent picker.

1. Construct a prompt that describes the task you want GitHub Copilot to perform.

    For example, you might ask GitHub Copilot to generate a new feature or create an entirely new app.

    - Create a meal-planning web app using React and Node.js
    - Add social media sharing functionality
    - Replace current auth with OAuth

1. The Agent might invoke multiple tools to accomplish different tasks. Optionally, select the Tools icon to configure which tools can be used for responding to your request.

1. Confirm tool invocations and terminal commands.

    Before GitHub Copilot runs a terminal command or a tool that isn't built in, it requests confirmation to continue. GitHub Copilot requests confirmation because tools might run locally on your machine and perform actions that modify files or data.

1. GitHub Copilot detects issues and problems in code edits and terminal commands and will iterate and perform actions to resolve them.

1. As GitHub Copilot processes your request, it streams the suggested code edits directly in the editor as inline diffs.

1. Review the suggested edits and accept or discard them.

    Open a changed file to see the diff overlay in the editor. Use the editor overlay controls to navigate between changes and select **Keep** or **Undo** for individual edits. Alternatively, staging your changes in the Source Control view automatically accepts all pending edits.

1. Continue to iterate and refine the new feature with more prompts if needed.

> [!TIP]
> Visual Studio Code automatically creates checkpoints (file snapshots) at key points during agent sessions. If the agent produces unwanted changes, you can roll back to a previous checkpoint. For more information, see [Chat checkpoints](https://code.visualstudio.com/docs/copilot/chat/chat-checkpoints).

## Generate code using an inline chat session

Inline chat session can be used to analyze and generate code. The inline chat interface is only accessible when a file is open in the code editor. It can be used to analyze selected code or create new code based on a prompt.

1. Open a file in the editor.

1. Open an inline chat session by using the **Ctrl+I** keyboard shortcut or selecting **Open Inline Chat** from the Chat menu in the title bar.

    The inline chat session opens at your cursor position in the editor.

1. Select a block of code in the editor.

    The selected code is used as context for the prompt. If no code is selected, the prompt uses the entire file as context.

1. Enter your prompt in the chat input field.

    For example:

    ```plaintext
    Update selection to include an option for the `CommonActions.SearchBooks` action. Use the letter "b" and the message "to check for book availability".
    ```

1. Code update suggestions are displayed as a diff in the editor.

1. Review the suggested code updates, and then accept or discard the changes.

    ![Screenshot showing an inline chat session updating code.](../media/inline-chat-code-suggestion-may-2025.png)

1. Continue to iterate and refine the new feature with more prompts if needed.

### Summary

GitHub Copilot Chat provides a powerful set of tools for generating code and assisting with coding tasks. The Chat view, Quick Chat window, and inline chat session all offer different ways to interact with the AI pair programmer and get help with coding problems. By using these tools effectively, you can improve your coding productivity and efficiency.
