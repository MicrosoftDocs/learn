GitHub Copilot integrates with Visual Studio Code to provide AI-powered assistance throughout the development process. It helps developers write code, understand existing implementations, generate new features, and improve applications.

GitHub Copilot provides several ways to generate and modify code:

- **Inline suggestions:** GitHub Copilot generates code completion suggestions based on the code you enter in the editor, existing code, and comments.
- **Chat interactions:** Use natural-language prompts in Copilot Chat to generate code, explore implementation approaches, and solve coding problems.
- **Inline Chat:** Work directly in the editor to generate or modify code without switching to the Chat view.
- **Smart actions:** Use predefined AI actions, such as Explain and Fix, to perform specific tasks without writing an initial prompt.

> [!NOTE]
> In this module, you use GitHub Copilot to develop new code features and applications. Separate modules cover using GitHub Copilot to create unit tests and improve existing code.

## GitHub Copilot tools in Visual Studio Code

Visual Studio Code provides access to several GitHub Copilot features that support different stages of software development:

- **Code completions:** Use inline suggestions to write code more efficiently. This includes *ghost text suggestions* that appear at your cursor and *next edit suggestions (NES)* that predict where additional changes are needed and suggest the corresponding edits.
- **Inline Chat:** Start a conversation directly in the editor to generate code, make targeted changes, or ask questions about the code you're working on.
- **Chat view:** Open the Chat view to interact with Copilot alongside your code. You can ask questions, explore your codebase, generate features, and delegate multi-step development tasks to agents.
- **Quick Chat:** Ask short questions and get answers without opening the full Chat view. Use `Ctrl+Shift+Alt+L` on Windows or Linux, or `Shift+Option+Command+L` on macOS, to open Quick Chat.
- **Smart actions:** Run predefined AI actions from the editor, terminal, or Source Control view. Examples include explaining selected code, fixing coding errors, generating symbol names, and reviewing code changes.
- **Context references:** Add relevant files, folders, code symbols, selections, and other workspace information to your prompts using the `#` symbol or the Add Context button.

GitHub Copilot integrates AI assistance into the Visual Studio Code environment, allowing you to choose the interaction method that best fits your development task.

## Generate code using code line completions with GitHub Copilot

GitHub Copilot generates two kinds of inline suggestions as you write code.

**Ghost text suggestions** appear at your cursor position as you type. The code already in your application provides context that GitHub Copilot uses to generate relevant suggestions.

For example, suppose you're working on a class that processes customer expenditures. The class uses a list that contains expenditures for all customers. You need to create a method that returns the sum of all expenditures. If you start entering the method signature, GitHub Copilot generates a suggestion that completes the code.

![Screenshot showing a code line completion based on code.](../media/code-line-completion-1.png)

If you're satisfied with the suggestion, press the Tab key to accept it. You can also review and accept available suggestions using the editor's suggestion controls.

Autocompletions save you time and help you write code by supplying variable names, method calls, and other code elements based on the surrounding implementation.

You can also use code line completions to explore different ways of constructing your code. For example, if you start typing a method call, GitHub Copilot might suggest different implementations based on the available method overloads. You can review the suggestions and accept the one that matches your requirements.

GitHub Copilot also generates code completion suggestions from comments. For example, if you type a comment describing a method you want to create, GitHub Copilot can suggest the corresponding method signature and implementation.

![Screenshot showing a code line completion based on a comment.](../media/code-line-completion-2.png)

Notice that the suggested code completion uses information from your existing code and the comment describing the method.

Developers use ghost text suggestions to accelerate the development of initial code structures and reduce repetitive typing.

**Next edit suggestions (NES)** take inline suggestions further by predicting not just what comes next, but *where* your next edit might be needed, even if it's elsewhere in the file.

For example, when you rename a variable, change a method signature, or modify a data type, GitHub Copilot can suggest related edits elsewhere in your code to help maintain consistency.

A gutter arrow in the editor indicates when a next edit suggestion is available. Press **Tab** to navigate to the suggested edit, review the proposed change, and press **Tab** again to accept it. Press **Escape** to dismiss the suggestion.

You'll explore ghost text completions and next edit suggestions in more detail in the next unit.

## Generate code using GitHub Copilot Chat

GitHub Copilot Chat helps you create and modify code using natural-language prompts and AI-powered interactions.

For example, you can enter a prompt asking Copilot to create a new method. Copilot can generate a proposed method signature and implementation based on your requirements and the available code context. You can review the suggested changes and keep or undo them.

> [!NOTE]
> GitHub Copilot in Visual Studio Code provides conversational interfaces for interacting with AI. This module uses the terms *question* and *prompt* to describe the input you provide during a chat interaction.

GitHub Copilot Chat is particularly helpful when you need to work with unfamiliar resources, such as a new library, framework, or API. You can describe what you want to accomplish and ask Copilot to demonstrate how to use the relevant resources. Reviewing the generated suggestions can also help you understand unfamiliar APIs and implementation patterns.

Providing clear prompts that describe your requirements and include relevant context helps Copilot generate more useful responses. You can use natural language to explain the problem, specify the desired behavior, and describe any implementation constraints.

### Provide context to Copilot Chat

You can improve Copilot's responses by providing relevant context with your prompts. In Visual Studio Code, type `#` in the chat input field to browse available context references, or use the **Add Context** button to attach relevant information.

Examples of context references include:

- **Files and folders:** Reference specific files or folders that Copilot should consider when generating a response.
- **Code selections:** Use `#selection` to include the currently selected code in your prompt.
- **Workspace search:** Use `#codebase` to ask Copilot to search the workspace for relevant code.
- **Terminal output and tools:** Reference available tools and terminal information to provide additional context when investigating or resolving issues.
- **Code symbols:** Reference classes, methods, functions, and other symbols in your project.

For example, the following prompt asks Copilot to investigate how authentication is implemented across the project:

```text
#codebase Explain how authentication is implemented across this project.
Identify the main classes and methods involved.
```

You can also reference a specific file when you want Copilot to focus on a particular implementation:

```text
Explain how the authentication process works in #auth.py.
Identify the main functions and their responsibilities.
```

### Generate a new application using GitHub Copilot Chat

GitHub Copilot can also help scaffold new applications and project structures.

For example, you can use Agent mode to create a C# console application by entering a natural-language prompt:

```text
Create a new C# console application in this workspace.
Include the project configuration, a Program.cs entry point,
and a basic implementation that displays a welcome message.
```

Copilot can also scaffold more complex projects. For example, the following prompt requests a Node.js application that uses the Express framework, the Pug template engine, and TypeScript:

```text
Create a Node.js application using Express, Pug, and TypeScript.
Set up the project structure, configure the dependencies,
and create a basic Express server with a Pug view.
```

Review the generated project structure and code before accepting the changes. You can provide additional instructions to refine the implementation or correct any issues.

### Generate code with GitHub Copilot Chat using the Chat view

The Chat view in Visual Studio Code provides access to an AI assistant that helps you develop code. You can ask questions and get help from your AI assistant without leaving the Visual Studio Code environment. The Chat view provides assistance when you're developing code and when you're exploring approaches to solving difficult coding problems. You can also use the Chat view to ask questions about existing code, to get help with errors or coding logic, and to get information about using project resources. The Chat view can help you learn new coding techniques, explore different coding styles, and improve your coding skills.

The Chat view opens in its own panel to the right of Visual Studio Code's code editor. To open the Chat view, select **Chat** from the Visual Studio Code title bar or use the **Ctrl+Alt+I** keyboard shortcut.

If you need more screen space in Visual Studio Code, you can open the Chat view in a separate window by selecting **Move Chat into Editor Area** or **Move Chat into New Window** from the Chat view's context menu.

![Screenshot of the Chat view's "More Actions" menu showing the options to move the chat into the editor area or a new window.](../media/chat-view-2.png)

GitHub Copilot Chat provides rich and interactive results that include the following elements:

- Simple text. For example, to provide a natural language response to a question.
- Images. For example, to show a diagram or a screenshot.
- Buttons. For example, to trigger an action.
- References. For example, Uniform Resource Identifiers (URIs) where you can find more information.
- File trees. For example, to show a workspace preview when a chat participant proposes to create a new workspace.

The following example shows the response for a prompt that's used to create an Express app. GitHub Copilot Chat provides a simple text explanation, a tree view showing a suggested workspace structure, and a button that can be used to create the new workspace.

![Screenshot showing the Chat view with the "Create Workspace" button displayed.](../media/chat-view-3.png)

GitHub Copilot maintains a history of your conversation. The history is used to improve the responses and follow-up questions suggested by GitHub Copilot Chat.

#### Manage code blocks in the Chat view

Depending on your question, GitHub Copilot Chat may return source code in the response. Source code is displayed as a code block, and you can manage the code in a few different ways.

If you hover the mouse pointer over the code block, options for managing the code block are displayed. Your initial options are **Apply in Editor**, **Insert At Cursor (Ctrl+Enter)**, and **Copy**. The following image shows the Copy option selected.

![Screenshot showing a code block in the Chat view with the Copy option selected.](../media/chat-view-4.png)

The More Actions (...) button displays the options to **Insert into Terminal (Ctrl+Alt+Enter)** and **Insert into New File**.

If GitHub Copilot Chat detects that a code block contains a command, you can run it directly in the integrated terminal with **Insert into Terminal (Ctrl+Alt+Enter)**. This option creates or opens the active terminal and inserts the command text, ready for you to run.

![Screenshot showing the Insert into Terminal option in the Chat view.](../media/chat-view-6.png)

### Generate code with GitHub Copilot Chat using inline chat

The inline chat interface provides access to powerful AI features while keeping you focused on your code. When you're working in the code editor, you can open the inline chat by pressing **Ctrl+I** on the keyboard.

You can use inline chat in the following ways:

- To ask questions about existing code.
- To modify or replace existing code.
- To generate new code.

#### Create a new feature using inline chat

The inline chat interface can be used to develop new code features. For example, you can use inline chat to create a new user interface component, a new API endpoint, or a new data processing pipeline.

To create a new code feature using inline chat:

1. Position your cursor in the editor where you want to insert the new code.

1. Open inline chat by pressing **Ctrl+I** on the keyboard.

1. Enter a prompt that describes the feature you want to create. For example:

    ```plaintext
    Create a method that reads a list of sales records and calculates the total revenue by product category.
    ```

1. Review the suggestion and refine your prompt if the result doesn't match your intent.

1. Select **Accept** to apply the suggestion.

#### Create regular expressions using inline chat

Regular expressions are patterns used to match character combinations in strings. Some developers find regular expressions challenging to write because they can be complex and difficult to understand.

The inline chat interface can be used to generate regular expressions quickly and accurately. For example, you can use inline chat to generate regular expressions for validating email addresses, phone numbers, postal codes, and other data patterns.

To create a regular expression using inline chat:

1. Select the code in the editor where you want to add the validation.

1. Open inline chat by pressing **Ctrl+I** on the keyboard.

1. Enter a prompt that describes the data pattern you need to validate. For example:

    ```plaintext
    I want to create a regular expression to validate email addresses.
    ```

1. Review the suggestion and select **Accept** once you're satisfied.

## Summary

GitHub Copilot helps developers write code faster and with fewer errors. It generates inline code completion suggestions using the code you enter in the editor or your code comments, and generates code suggestions based on chat interactions or smart actions that act on selected code.
