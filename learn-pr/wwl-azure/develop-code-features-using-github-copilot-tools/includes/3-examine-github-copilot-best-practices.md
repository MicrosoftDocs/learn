GitHub Copilot for Visual Studio Code helps developers write code faster and with fewer errors.

However, GitHub Copilot is an AI pair programmer, not a programmer. To get the most out of GitHub Copilot, you need to follow best practices.

## Choose the right GitHub Copilot tool for the job

GitHub Copilot provides several ways to assist with software development. Although these features share some functionality, each is best suited to different tasks.

**Inline suggestions** provide the most value when you want to:

- Complete code snippets, variable names, and functions as you write them.
- Generate repetitive code and boilerplate.
- Generate code from comments written in natural language.
- Explore implementation patterns and generate test code while working in the editor.

**Inline Chat** is useful when you want to:

- Make targeted changes to code without leaving the editor.
- Refactor a function or add error handling.
- Ask questions about a specific code selection.
- Generate or modify code using instructions written in natural language.

**Copilot Chat and agents** provide the most value when you want to:

- Ask questions about code, programming concepts, and technology.
- Generate larger sections of code and refine the implementation through follow-up prompts.
- Explore a codebase, investigate problems, and understand relationships between files.
- Delegate multi-step tasks, such as implementing a feature across multiple files.
- Plan complex development tasks before implementation.
- Use available tools and context references to investigate and resolve coding problems.

**Smart actions** are useful when you want to perform specific tasks without composing a prompt from scratch. For example, you can use the Explain action to understand selected code or the Fix action to investigate and address coding problems.

Choose the interaction that best matches the scope of your task. You can combine inline suggestions, Inline Chat, and agents as your development work progresses.

## Get the most out of GitHub Copilot inline suggestions

GitHub Copilot generates inline suggestions automatically as you write code. The quality and relevance of these suggestions depend partly on the context available in your editor.

The following practices can help Copilot generate suggestions that better match your requirements and existing implementation.

### Provide context for GitHub Copilot

GitHub Copilot uses the surrounding code and available editor context to generate relevant suggestions. Providing clear information about what you're implementing helps Copilot understand your intentions.

You can improve the available context by keeping related files open, writing descriptive comments, using meaningful identifiers, and including relevant dependencies.

### Open related files

For inline code completions, GitHub Copilot considers the current file and other open files in the editor when establishing context.

Having related files open in Visual Studio Code can help Copilot understand the broader implementation, including related classes, methods, and dependencies.

For example, if you're implementing a method that interacts with an existing service, opening the service implementation and its related interfaces can provide useful context for generating compatible suggestions.

### Write top-level comments

A top-level comment can provide a high-level description of a file, class, or component.

For example, a comment describing the purpose of a class can help Copilot understand the functionality you're implementing and generate suggestions that are consistent with that purpose.

Use comments to explain the intended behavior, important constraints, and relationships that might not be obvious from the code itself.

### Include appropriate dependencies and references

Manually include the imports, dependencies, and module references required by your implementation.

Existing imports help GitHub Copilot identify the frameworks, libraries, and APIs that your project uses. They can also help guide suggestions toward the appropriate implementation patterns.

When working with a particular library version, ensure that your project configuration and dependency references accurately identify the version you're using.

### Use meaningful function and variable names

Descriptive names help GitHub Copilot understand the purpose of your code.

For example, a method named `fetchData()` provides little information about what data it retrieves or how it is used. A more descriptive name, such as `getCustomerPurchaseHistory()`, communicates its purpose more clearly.

Use meaningful names for classes, methods, variables, and other code elements to make your implementation easier to understand and provide better context for Copilot suggestions.

### Write specific function comments

Function names communicate intent, but comments can provide additional details about expected behavior.

Use focused comments to describe:

- The purpose of a function.
- Expected input parameters and return values.
- Important validation requirements.
- Constraints or edge cases that the implementation must handle.

For example, a comment that specifies how a function should handle empty collections or invalid input can help Copilot generate a more appropriate implementation.

Avoid writing comments that simply repeat what the code already does.

### Provide representative code examples

Representative code can help GitHub Copilot understand the implementation patterns you want it to follow.

For example, when working with an unfamiliar library, you can reference an existing implementation that demonstrates the correct API usage, coding conventions, or error-handling approach.

Having accurate examples in related files can help Copilot generate suggestions that are consistent with your project's conventions.

If you're experimenting with a new library version, make sure that your examples use the correct APIs and version-specific patterns. Review generated suggestions rather than assuming that Copilot has learned or retained the information from an example.

### Maintain consistent code quality

GitHub Copilot uses surrounding code and project context to generate suggestions. As a result, existing implementation patterns can influence the suggestions it produces.

Maintaining consistent coding standards, naming conventions, and error-handling practices helps Copilot generate code that aligns with your project.

However, Copilot can also reproduce mistakes or outdated patterns found in existing code. Review generated suggestions for correctness, security, performance, and maintainability before accepting them.

If you want to temporarily stop receiving inline suggestions while working, you can snooze them from the GitHub Copilot menu in the Visual Studio Code Status Bar. You can resume suggestions using the same menu.

## Get the most out of GitHub Copilot Chat

When using GitHub Copilot Chat and agents, the quality of your prompts and the context you provide can significantly affect the results.

The following practices can help you get more accurate and useful responses.

### Start general, then get specific

When writing a prompt, begin by describing the overall goal or problem. Then provide specific requirements, constraints, and expected behavior.

Consider the following sequence of prompts:

1. Write a function that determines whether a number is prime.
2. The function should accept an integer and return `true` if the number is prime.
3. The function should reject non-positive integers and handle invalid input appropriately.

Starting with the general objective and progressively adding requirements helps you refine the implementation without overwhelming the initial request.

You can also include all the requirements in a single prompt when they are already clear.

### Give examples

Examples help GitHub Copilot understand the expected inputs, outputs, and implementation behavior.

You can provide:

- Example input data.
- Expected output values.
- Representative code implementations.
- Examples of edge cases and error conditions.

For example, when asking Copilot to implement a function that calculates discounts, provide sample purchase amounts and the expected discount values.

This gives Copilot concrete examples to use when generating and evaluating the implementation.

### Break complex tasks into smaller tasks

For large or complex development tasks, divide the work into smaller, manageable steps.

For example, instead of asking Copilot to generate an entire word search puzzle application in one request, break the implementation into smaller tasks:

1. Write a function that generates a 10-by-10 grid of letters.
2. Write a function that searches the grid for words from a supplied list.
3. Write a function that generates a grid containing at least 10 valid words.
4. Add functionality to display the generated grid and a selection of words.

You can use follow-up prompts to refine each implementation before moving to the next task.

For larger tasks that involve multiple files, you can use Agent mode to coordinate the implementation and review the proposed changes.

### Avoid ambiguity

Avoid vague or ambiguous instructions that leave Copilot guessing about your requirements.

For example, asking "What does this do?" might refer to the active file, a selected code block, or a previous response.

Instead, specify the relevant code element:

- "What does the `createUser` function do?"
- "Explain how the `AuthenticationService` class validates user credentials."
- "Why does the `calculateTotal` method return an incorrect value when the collection is empty?"

Specific instructions help Copilot identify the intended subject and generate more relevant responses.

### Indicate relevant code and provide context

Providing relevant context helps Copilot understand the code you're working with and generate responses that better match your project.

You can provide context by:

- Opening related files in the editor.
- Selecting the relevant code before starting Inline Chat.
- Using the **Add Context** button in Copilot Chat.
- Referencing files, folders, and code symbols using the `#` syntax.
- Using `#codebase` to ask Copilot to search your workspace for relevant implementation details.
- Attaching relevant terminal output, test failures, or other available resources.

For example, you can ask:

"Review the implementation in #file:package.json and explain whether the dependencies are configured correctly."

Or:

"#codebase Identify where user authentication is implemented and explain how the related components interact."

Providing relevant context reduces ambiguity and helps Copilot focus on the parts of your project that matter.

### Use available tools and context references

Visual Studio Code provides tools and context references that help Copilot investigate your development environment.

Type `#` in the chat input field to discover available context references. Depending on your configuration, these can include files, folders, code symbols, terminal output, and workspace search.

You can also use the **Add Context** button to attach relevant information to a conversation.

For integrations and additional capabilities, Copilot can use configured tools, such as those provided by MCP servers and compatible extensions.

Rather than relying on the older `@` chat participant syntax, describe what you want Copilot to investigate and provide the relevant context or tools.

### Iterate and refine the results

You don't need to get every requirement into the first prompt. You can use follow-up prompts to refine Copilot's responses and correct issues.

For example, after Copilot generates a function, you might ask it to:

- Add input validation.
- Improve error handling.
- Optimize the implementation.
- Add support for additional edge cases.
- Follow an existing coding convention.

If Copilot takes an incorrect approach, explain what needs to change and provide additional constraints or examples.

For multi-step tasks, review the proposed changes as the work progresses and redirect the agent when necessary.

### Verify generated code

GitHub Copilot can generate suggestions that contain incorrect assumptions, outdated APIs, security vulnerabilities, or implementation errors.

Always review generated code before relying on it.

Depending on the task, you can:

- Inspect the generated implementation.
- Check that referenced APIs and dependencies are correct.
- Run relevant unit and integration tests.
- Review error messages and terminal output.
- Check for security and performance issues.
- Verify that the implementation satisfies the original requirements.

Treat Copilot's suggestions as assistance rather than a substitute for code review and testing.

### Experiment and iterate

If you don’t get the result that you want, iterate on your prompt and try again. Reference the previous response in your next request. You can also delete the previous response and start over.

### Keep history relevant

GitHub Copilot Chat uses the chat history to get context about your request. To ensure that GitHub Copilot is using a relevant chat history:

- Use threads to start a new conversation for a new task.
- Delete requests that are no longer relevant or that didn’t give you the desired result.

Starting a new conversation doesn't have to mean rediscovering every project convention. If **Copilot Memory** is enabled on your paid plan, ask Copilot to remember a verified repository fact after investigating it. For example, after locating the authentication implementation, ask: "Remember for this repository which existing authentication helper new routes should reuse, with references to its implementation and callers." Repository memories apply only to that repository and require write access to create. Copilot checks supporting citations when recalling facts, but you should still verify that the helper fits the new feature. This supplements, rather than replaces, the current task context and checked-in project guidance. See [About GitHub Copilot Memory](https://docs.github.com/copilot/concepts/prompting-and-context/copilot-memory).

### Follow good coding practices

If you aren't getting the responses that you want when you ask GitHub Copilot for suggestions, make sure that your existing code follows best practices and is easy to read. For example:

- Use a consistent code style and patterns.
- Use descriptive names for variables and functions.
- Comment your code.
- Structure your code into modular, scoped components.
- Include unit tests.

## Summary

GitHub Copilot is a powerful tool that can help you write code faster and with fewer errors. However, to get the most out of GitHub Copilot, you need to follow best practices. By choosing the right GitHub Copilot tool for the job, providing context, and following good coding practices, you can optimize your experience with GitHub Copilot.
