GitHub Copilot includes several features that you can use to analyze, refactor, and improve an existing codebase.

## GitHub Copilot tools for implementing code improvements

Visual Studio Code provides easy access to the following GitHub Copilot features:

- **Chat view**: Have an AI assistant on the side to help you at any time.
- **Inline chat**: Start an inline chat conversation directly from the editor for help while you're coding.
- **Smart actions**: Run smart actions to complete certain tasks without even having to write a prompt.

### Chat view

The Chat view is a dedicated panel in Visual Studio Code that allows you to interact with GitHub Copilot Chat. You can use the Chat view to submit prompts, receive suggestions, and implement updates to your codebase. The Chat view provides a user-friendly interface for managing chat conversations and accessing GitHub Copilot's features. The Chat view includes the following built-in agents:

- Agent: Use the Agent to autonomously plan and implement changes across files, run terminal commands, and invoke tools.
- Plan: Use the Plan agent to create a structured, step-by-step implementation plan before writing any code. When the plan looks right, hand it off to an implementation agent to execute it.
- Ask: Use Ask to answer questions about coding concepts, your codebase, or VS Code itself without making file changes.

> [!IMPORTANT]
> Copilot Chat uses GitHub AI Credits based on the model's rates for input, output, and cached tokens. Agent mode can make multiple model calls within one task, so usage includes more than the prompts you enter. Monthly included allowances depend on your plan; Copilot Business and Copilot Enterprise share included credits across the organization or enterprise. Review your usage and spending controls before starting a large code improvement task. See [usage-based billing for individuals](https://docs.github.com/copilot/concepts/billing-and-usage/individuals/billing) and [usage-based billing for organizations and enterprises](https://docs.github.com/copilot/concepts/billing-and-usage/organizations-and-enterprises/billing).

### Inline chat

Suggestions generated using the inline chat feature are displayed directly in the code editor. Suggestions appear as updates to your code, without natural language explanations or guidance. The suggested updates are presented like a commit in Git. The deleted code isn't displayed by default, but can be shown inline with the updates.

You can review the suggestions, evaluate their relevance, and accept or reject them directly in the code editor. Inline chat provides a quick way to see how your code can be improved and make changes without switching to a separate panel.

### Fix smart action

The Fix smart action is a contextual action that can be used to fix coding errors without writing a prompt. To use it, right-click selected code in the editor and select **Generate Code** > **Fix**.

### Review smart action

The Review smart action provides a way to review and analyze your code. It can help you identify areas for improvement, suggest refactoring updates, and provide guidance on best practices. To use it, right-click selected code in the editor and select **Generate Code** > **Review**. Review comments appear in the **Comments** panel and inline in the editor. Where possible, Copilot's feedback includes suggested code changes that you can apply or discard with a single click.

### Additional smart actions

Several other smart actions support the code improvement workflow:

- **Explain**: Right-click and select **Explain** to understand unfamiliar code before refactoring.
- **Generate Tests**: Right-click and select **Generate Code** > **Generate Tests** to create tests that validate your refactored code.
- **Generate Docs**: Right-click and select **Generate Code** > **Generate Docs** to add documentation to improved code.

> [!NOTE]
> The Visual Studio Code context menu for GitHub Copilot is undergoing updates. Some smart actions may not appear in the context menu locations described in this unit. If a smart action isn't available in the context menu, you can perform the same action by entering a prompt directly in the Chat view. For example, select your code and ask GitHub Copilot to "fix this code" or "review this code." Additionally, the **Review** option may appear at the top level of the context menu rather than under **Generate Code**.

## Summary

GitHub Copilot can be used to analyze, refactor, and improve an existing codebase. The Chat view, inline chat, and smart actions provide various ways to interact with GitHub Copilot and implement code improvements. By using these features, you can enhance the quality of your code and streamline your development process.
