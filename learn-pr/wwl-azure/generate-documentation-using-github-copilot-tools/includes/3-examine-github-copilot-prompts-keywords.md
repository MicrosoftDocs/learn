GitHub Copilot's chat interface uses natural language processing and machine learning to interpret your prompts and provide relevant responses. Your prompts and the context that you provide are essential for generating accurate and useful responses.

## Prompt quality

When you write prompts for GitHub Copilot, consider the following guidelines to improve the quality of the responses:

- The prompts that you submit should be clear, concise, and specific. For example, instead of asking "How do I use this function?", you could ask "Can you explain how the `calculateTotal` function works in the `shoppingCart.js` file?".

- When you need to write a longer prompt, the prompt should be written using several short sentences. Start with an overview that describes your goal and then provide specific details.

- Consider breaking complex prompts into smaller, more manageable parts. Breaking down complex prompts helps the AI to understand your intent and provide more accurate responses. Subsequent prompts can build on the previous ones, allowing you to refine your request and get more specific answers. Working with the peer programmer is similar to working with a person. It's better to frame your conversation first, and then describe the specific details rather than sending everything in a single request that may be misinterpreted.

## Use prompt keywords and context references

GitHub Copilot Chat supports special syntax that helps you communicate your intent and provide relevant context when writing prompts.

In Visual Studio Code, you can use slash commands to invoke common workflows and context references to provide additional information to Copilot.

The main prompt features include:

- **Slash commands:** Use `/` followed by a command to invoke a built-in workflow, plan a task, or run an installed agent skill.
- **Context references:** Use `#` to reference files, folders, code symbols, tools, terminal output, and other information that Copilot can use when responding to your prompt.

### Slash commands

Slash commands provide shortcuts for common tasks and workflows. To see the commands available in your environment, type `/` in the chat input field.

Examples of slash commands available in the Copilot harness include:

- `/plan`: Research a task and create an implementation plan before making changes.
- `/compact`: Summarize earlier conversation context to make room for additional work.
- `/fork`: Create a separate conversation using the current conversation history to explore another approach.
- `/automate`: Create a recurring automation from a task or idea in the Agents window.
- `/<skill-name>`: Invoke an installed agent skill by its name.

The available commands depend on your environment, installed skills, and configuration. Type `/` to see the commands available in your current session.

### Context references

Context references allow you to provide specific information that Copilot should consider when responding to your prompt.

In Visual Studio Code, type `#` in the chat input field to browse available context references. You can also select the Add Context (+) button to attach relevant information.

Common context references include:

- **Files:** Use `#` followed by a file name to include a specific file in your prompt.
- **Folders:** Reference a folder to provide relevant project context.
- **Code symbols:** Reference classes, functions, methods, or other code symbols.
- **Code selections:** Use `#selection` to include the currently selected editor text in your prompt.
- **Workspace search:** Use `#codebase` to ask Copilot to search your workspace for relevant code.
- **Tools:** Reference available tools to perform operations such as searching files, retrieving terminal output, or accessing external resources.

For example, the prompt `Explain how authentication works in #auth.py` asks Copilot to consider the specified file when answering.

You can also use the Add Context (+) button to attach files, folders, symbols, images, GitHub issues, and pull requests where supported.

### What's `#codebase`?

The `#codebase` context reference asks Copilot to search across your workspace for code relevant to your prompt.

Copilot uses workspace search and indexing to locate relevant implementation details. It does not automatically include the entire codebase in the model's context.

For example, you can use prompts such as:

- `#codebase Explain how authentication is implemented across this project.`
- `#codebase Find the components responsible for handling user notifications.`
- `#codebase Identify existing input validation implementations that can be reused.`

The search results provide relevant code context that Copilot can use to answer questions, investigate implementation details, or plan code changes.

> [!NOTE]
> Available commands, tools, and context references depend on the selected agent harness, installed extensions, enabled MCP servers, and session configuration. Type `/` or `#` in the chat input to discover the options available in your environment.

When you return to documentation work in a new session, **Copilot Memory** can reduce repeated instructions about your writing preferences. With this optional paid-plan feature enabled, you could say: "Across my repositories, remember that I prefer a short usage example before a detailed API explanation." This is a user preference, not a rule for every contributor. Keep the repository's agreed documentation standards in checked-in instructions. Memory doesn't retain all the source context from a previous chat: still attach the current implementation and verify that the explanation matches it. See [About GitHub Copilot Memory](https://docs.github.com/copilot/concepts/prompting-and-context/copilot-memory).

## Summary

GitHub Copilot's chat interface uses natural language processing and machine learning to interpret your prompts and provide relevant responses. Your prompts and the context that you provide are essential for generating accurate and useful responses. You can improve the quality of the responses by using clear, concise, and specific prompts, breaking complex prompts into smaller parts, and using keywords such as chat participants, slash commands, and chat variables.
