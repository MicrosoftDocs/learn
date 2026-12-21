In this module, you learned how to use GitHub Copilot and Visual Studio Code to create and maintain unit tests for C# projects. You examined the Visual Studio Code testing environment provided by the .NET SDK and the C# Dev Kit extension, including Test Explorer, run and debug commands, and the supported test frameworks (xUnit, NUnit, and MSTest). You then used Agent mode with explicit source context and natural-language prompts to prepare a test project and generate tests. You also explored optional slash commands when available, the **Generate Code** > **Generate Tests** smart action, and Ask mode for analysis before changing files.

You also explored how the Plan agent and longer Agent sessions extend the workflow for larger testing tasks. The Plan agent produces a reviewable test strategy before any code is written, and the Agent automates multi-file workflows that scaffold projects, generate tests, and run the resulting suite. Finally, you learned how ghost text suggestions extend coverage from inside the editor. Test Explorer's **Fix Test Failure** button and failure output attached to chat help you diagnose and resolve failing tests.

The main takeaway is that GitHub Copilot lets you move through every stage of the unit testing workflow—setup, generation, extension, and repair—without leaving Visual Studio Code, while the C# Dev Kit keeps the test project organized and runnable.

You defined expected results from requirements, recorded baseline test results, and kept initial test generation separate from application fixes. These safeguards help your team improve code reliability without hiding failures behind weaker assertions.

## Learn more

- [GitHub Copilot documentation](https://docs.github.com/copilot)
- [Build with AI in VS Code](https://code.visualstudio.com/docs/agents/overview)
- [Test existing code with AI](https://code.visualstudio.com/docs/agents/guides/test-code-with-ai)
- [Set up a test-driven development flow in VS Code](https://code.visualstudio.com/docs/agents/guides/test-driven-development-guide)
- [AI features cheat sheet](https://code.visualstudio.com/docs/agents/reference/ai-features-cheat-sheet)
- [Testing with the C# Dev Kit](https://code.visualstudio.com/docs/csharp/testing)
