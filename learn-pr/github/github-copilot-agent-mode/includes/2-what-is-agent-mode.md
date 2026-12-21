:::image type="content" source="../media/agent-mode.png" alt-text="Screenshot of the GitHub Copilot icon with the words agent mode at the top." border="false":::

GitHub Copilot Agent Mode can help with coding tasks that involve multiple steps. It can use relevant workspace context and available tools to suggest or make changes. The context and actions available depend on the task, IDE, and permissions; review and test changes before relying on them.

With Agent Mode, GitHub Copilot can create applications from scratch, refactor code across multiple files, write and run tests, and migrate legacy code to modern frameworks. It can also generate documentation, integrate new libraries, and answer complex questions about a codebase. This allows you to focus on higher-level problem-solving while Copilot handles many of the repetitive or time-consuming aspects of software development.

## How GitHub Copilot agent mode works

Agent Mode can use relevant workspace context, files, and tools to work on tasks that involve multiple files. The context it can access depends on the IDE, task, and available tools. Review suggested changes to confirm they fit the project and its requirements.

Unlike traditional AI-powered code completion, which provides static suggestions, Agent Mode works dynamically by processing requests in iterative cycles. When given a task, it:

- Determines the relevant files and dependencies before making edits.
- Suggests and can apply code changes across relevant files in the workspace.
- Runs terminal commands as needed, such as compiling code, installing dependencies, and running tests.
- Monitors and refines its output, iterating multiple times to remediate issues and improve accuracy.

This iterative process enables Copilot to function as a truly collaborative AI, continuously improving its own suggestions while keeping the developer in full control.

## Interact with GitHub Copilot

GitHub Copilot offers multiple ways to assist you in your development workflow, each designed to support different levels of engagement and automation.

- **Inline Suggestions** function similarly to traditional autocomplete tools but with more advanced capabilities, offering real-time code completions as you type.

- **Copilot Chat** provides a dedicated chat panel where you can ask coding-related questions, and unlike generic AI chat assistants, it tailors responses based on the context of your project files and dependencies.

- If you need broader, more structured modifications, **Copilot Edits** allows you to apply changes across multiple files to align with specific goals, making it easier to implement large-scale updates efficiently.

- Lastly, **Agent Mode** takes automation to the next level by orchestrating development tasks dynamically—it not only refines its own outputs but also iterates multiple times to improve accuracy, making it a powerful AI collaborator that can handle complex workflows. Understanding how to leverage these different modes effectively can help you integrate Copilot seamlessly into your development process.

## Benefits of agent mode

Agent Mode can help with repetitive edits, dependency changes, and tests, leaving developers more time for design and problem-solving. It may run tools and revise its suggestions, but this doesn't guarantee correctness or remove the need to review and test changes.

Ultimately, GitHub Copilot Agent Mode acts as more than just an AI assistant—it serves as an intelligent, proactive collaborator that adapts to a developer’s workflow and enhances their ability to build, maintain, and optimize software efficiently.
