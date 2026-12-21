GitHub Copilot Chat is an advanced feature of the GitHub Copilot ecosystem, designed to provide developers with an interactive, conversational AI assistant directly within their development environment. It allows developers to have natural language conversations about their code, ask questions, and receive intelligent responses and suggestions in real-time.
In this unit, we cover:

- How to generate code using GitHub Copilot Chat.
- Debugging using GitHub Copilot Chat.
- How to get code explanations using GitHub Copilot Chat.
- Using slash commands to perform actions with GitHub Copilot.
- Using an agent in Copilot Chat to scaffold a new project.

To open Copilot Chat in Visual Studio Code, select the **Chat** icon in the title bar, or press Ctrl+Alt+I (Windows or Linux) or Ctrl+Cmd+I (macOS).

:::image type="content" source="../media/chat.png" lightbox="../media/chat.png" alt-text="Screenshot of the empty Chat view in Visual Studio Code.":::

GitHub Copilot Chat is beneficial in certain scenarios:

- **Complex code generation**
  When you need to implement complex algorithms, data structures, or generate boilerplate code for specific design patterns, Copilot Chat can help streamline the process. It can help create intricate regular expressions, construct detailed SQL queries, or develop advanced data structures like a Bubble sort in Python. 

  :::image type="content" source="../media/chat-code-generation.png" alt-text="Screenshot of the Chat view in Visual Studio Code with a bubble sort function that Copilot generated." lightbox="../media/chat-code-generation.png" :::

- **Debugging assistance**
  If you encounter errors in your code, Copilot Chat can be valuable in analyzing error messages and suggesting potential fixes. It can help identify logical errors and provide step-by-step explanations of problematic sections of code. 
  One way to achieve this result is to use inline chat: select the code that contains the error, and then press Ctrl+I (Windows or Linux) or Cmd+I (macOS).
  
  :::image type="content" source="../media/selection-code-chat-debugging.png" lightbox="../media/selection-code-chat-debugging.png" alt-text="Screenshot of selected code in Visual Studio Code with inline chat open.":::

  For example, you might ask, "I'm getting a `NullReferenceException` in this method. Can you help me debug it?" Copilot shows the proposed change in the editor. Review it, and then select **Keep** to accept the change or **Undo** to discard it.

  :::image type="content" source="../media/generating-code-chat-debugging.png" alt-text="Screenshot of a code change that Copilot proposed in inline chat, with the Keep and Undo buttons.":::
  
- **Code explanations**
  Copilot Chat can also be used to better understand complex code snippets. It can break down code into simpler terms, explain the purpose and functionality of unfamiliar code, and offer insights into best practices and potential optimizations. For example, you could ask: - "Can you explain how this async/await code works in Python?"

  :::image type="content" source="../media/chat-code-explanations.png" lightbox="../media/chat-code-explanations.png" alt-text="Screenshot of the Chat view in Visual Studio Code explaining async and await code in a Python file.":::


## How to improve GitHub Copilot Chat responses
You can significantly improve the quality and relevance of GitHub Copilot Chat's responses with certain key features. Let's dive into them.

### Scope referencing

To enhance the accuracy and relevance of the responses provided by GitHub Copilot Chat, it’s important to properly scope your questions using references. Here’s how you can do that:

- **File references:** You can reference a file in your question. Type `#` followed by the file name, and then select the file from the list. You can also select **Add Context** in the Chat view.

  :::image type="content" source="../media/chat-scope-file-referencing-pick.png" lightbox="../media/chat-scope-file-referencing-pick.png" alt-text="Screenshot of the chat input with #contr typed and the file controller.js selected in the list.":::

  :::image type="content" source="../media/chat-add-context.png" lightbox="../media/chat-add-context.png" alt-text="Screenshot of the Add Context menu of the chat input in Visual Studio Code.":::

  For example, if you work with a file named `controller.js`, type `#controller.js`, and then select the file from the list. This feature tells Copilot Chat to focus on the contents of that file when generating a response. Attached files appear as chips in the chat input. The file that's open in the editor can also appear there automatically as context.

  :::image type="content" source="../media/chat-scope-file-referencing.png" lightbox="../media/chat-scope-file-referencing.png" alt-text="Screenshot of the chat input with the file controller.js attached as context.":::

- **Environment References**: You can use Copilot Chat alongside your terminal to get help based on command output. This allows Copilot to assist with debugging and provide suggestions based on what is happening in your terminal. For example, attach the terminal output to your prompt, and then ask “How do I fix this error?” Copilot analyzes the output and suggests relevant solutions.


### Slash commands

Slash commands in GitHub Copilot Chat allow you to quickly specify the intent of your query. This can significantly improve the quality of the responses you receive by making your requests more focused. Here are some commonly used slash commands:

- **/explain:** Provides explanations for selected code. This command is useful when you need to understand what a particular piece of code does. For example, `/explain` with `#controller.js` gives you a detailed explanation of that file.

  :::image type="content" source="../media/explain-slash-commands.png" lightbox="../media/explain-slash-commands.png" alt-text="Screenshot of the Chat view in Visual Studio Code with the response to /explain for the file controller.js.":::

- **/fix:** Proposes fixes for problems in the selected code. If you're facing issues, you can highlight the problematic section and use `/fix` to receive suggestions for resolving the issue.

  :::image type="content" source="../media/fix-slash-commands.png" lightbox="../media/fix-slash-commands.png" alt-text="Screenshot of Visual Studio Code with the fix that Copilot proposed for the selected code after /fix.":::

- **/tests:** Automatically creates unit tests for the selected code. You can simply highlight the code and use `/tests using Mocha` to generate tests. Copilot might first ask a clarifying question, such as which code to test, before it writes the tests.

  :::image type="content" source="../media/tests-slash-commands.png" lightbox="../media/tests-slash-commands.png" alt-text="Screenshot of Visual Studio Code with unit tests that Copilot generated after /tests using Mocha.":::

To see the commands available in your current chat session, type `/` in the chat input. If no command fits your task, describe it in your own words. For example, to add documentation comments, select the code, open inline chat, and ask Copilot to add documentation comments to the selection.

### Model selection and AI credits

GitHub Copilot Chat offers different AI models to optimize your development workflow. AI credit usage depends on the model and tokens used. Some environments provide model selection options that let you choose a model based on your task. For example:

**General-purpose coding and agent tasks:**
- Provide fast, reliable responses for most development tasks
- Ideal for routine coding assistance, code explanations, and basic debugging
- Examples: Simple function generation, syntax help, basic refactoring suggestions

**Deep reasoning and debugging:**
- Offer enhanced reasoning capabilities for complex problems
- Better suited for sophisticated analysis, complex algorithms, and architectural decisions
- Examples: Advanced debugging of multi-threaded code, complex algorithm design, security analysis

For challenging problems, choose a model suited to deep reasoning. Consider AI credit usage when selecting models for different types of tasks.


### Scaffold a new project

You can also ask Copilot Chat to create a new project from scratch based on your requirements. Copilot Chat in VS Code runs in agent mode by default, so describe the project that you want in the Chat view. For example:

```text
Create a new project with HTML pages and JavaScript for advanced calculations.
```

The agent creates the files in your workspace. Review the changes, and then keep or undo them.

By effectively utilizing these tools and techniques, you can significantly improve the quality of responses you receive from GitHub Copilot Chat, making your coding experience more efficient and productive.

### Sharing feedback on GitHub Copilot Chat
Most IDEs with Copilot Chat integration have built-in feedback mechanisms. For example, in Visual Studio Code, buttons appear under a Copilot Chat response. In **Local** chat sessions, such as the ones that inline chat creates, these buttons include thumbs up and thumbs down. In the default **Copilot** chat session, a response might show only the **Copy** button.

:::image type="content" source="../media/thumbs-up-helpful-buttons.png" alt-text="Screenshot of the buttons under a Copilot Chat response, with the thumbs up button highlighted.":::

Click on the thumbs up to rate a suggestion as helpful. 

:::image type="content" source="../media/thumbs-down-unhelpful.png" alt-text="Screenshot of the buttons under a Copilot Chat response, with the thumbs down button highlighted.":::

Click on thumbs down to rate an unhelpful one.
