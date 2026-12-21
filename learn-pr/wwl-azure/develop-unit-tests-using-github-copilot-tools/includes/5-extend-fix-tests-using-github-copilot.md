After your test project contains a few test cases, GitHub Copilot can help you extend coverage and investigate failures without leaving Visual Studio Code. Inline suggestions provide code completions as you write, while Test Explorer and the Chat view give you ways to investigate failing tests and request changes. You can also ask an agent to run tests, inspect the output, and help fix problems across multiple files.

## Extend test coverage with inline suggestions

Inline suggestions, also called ghost text, appear as dimmed code in the editor while you type. Copilot uses the code in your current and open files to suggest completions, including additional test cases that follow the patterns already in your test file.

To extend a test file with inline suggestions:

1. Open a test file that contains at least one or two complete test cases.
2. Position the cursor where you want to add another test and press **Enter** to start a new line.
3. Start typing a test method or add a descriptive comment, such as:

   ```csharp
   // Test that ProcessOrder throws when the order total is negative.
   ```

4. Review the ghost text suggestion that appears. Copilot might suggest part of a line or a larger block of code.
5. Press **Tab** to accept the suggestion, or press **Esc** to dismiss it.
6. Review and refine the generated test. Run it to confirm that it checks the intended behavior.

Inline suggestions work best when:

- The test file contains examples of the conventions you want Copilot to follow, such as Arrange-Act-Assert or parameterized tests.
- The surrounding code provides useful context about the method and types being tested.
- Your comments describe the expected behavior and the scenario to cover.

> [!TIP]
> Use inline suggestions to add focused test cases to an existing test file. For larger tasks, such as creating a new test class or extending coverage across several files, use the Agent in the Chat view.

## Fix failing tests from Test Explorer

Visual Studio Code's Test Explorer provides a way to discover and run tests through language-specific testing extensions. When GitHub Copilot is available, you can also use the **Fix Test Failure** smart action to investigate a failing test.

1. Run your tests from Test Explorer or use the play control next to a test in the editor.
2. In Test Explorer, hover over a failing test.
3. Select **Fix Test Failure** (sparkle icon).

   Copilot starts an investigation using the failing test and its available failure context.

4. Review the suggested changes. Determine whether the failure comes from test setup, an incorrect expectation, or a defect in the application code. Copilot might suggest changes to the test, the application code, or both.
5. Check the proposed changes against the requirements. Don't accept a change simply because it makes the test pass.
6. Rerun the failing test and the relevant test suite to verify the result.

The availability of this action depends on your VS Code version, GitHub Copilot setup, and testing extension. If it isn't available, you can use the Chat view instead.

## Investigate failing tests in the Chat view

The Chat view is useful when you need to provide additional context, investigate several failures, or work with a testing extension that doesn't expose the **Fix Test Failure** action.

1. Run the tests from Test Explorer or use the integrated terminal. For a .NET project, for example, run:

   ```bash
   dotnet test
   ```

2. Copy the relevant failure message, stack trace, and test output.
3. Open the Chat view and select **Agent** from the agent picker.
4. Use **Add Context** to attach the failing test file, related application code, and any relevant requirements. Include the failure output in your message.
5. Ask Copilot to investigate the failure. For example:

   ```text
   Diagnose this test failure using the attached files and output.
   Explain the cause and propose a fix that preserves the expected behavior.
   Do not weaken assertions or change expected values just to make
   the test pass.
   ```

6. Review the explanation and proposed changes. Check whether the suggested fix addresses the underlying problem rather than hiding the failure.
7. Rerun the failing test, followed by the relevant test suite, to check for regressions.

## Use Agent to run tests and investigate failures

You can also ask the Agent to run tests as part of a larger development task. The Agent can use available tools, such as the integrated terminal, to execute test commands and inspect their output. Based on the results, it can investigate failures and propose changes.

To use the Agent for test execution and failure investigation:

1. Open the Chat view and select **Agent** from the agent picker.
2. Provide a prompt that specifies the test command, the expected behavior, and how failures should be handled. For example:

   ```text
   Run the xUnit tests in Calculator.Tests and report the command
   and results.

   Compare the results with the baseline, if available. For each
   failure, diagnose the cause against the requirements before
   proposing a fix. Do not weaken assertions, skip tests, or change
   expected values just to make the suite pass.

   Explain each proposed fix. After I approve a fix, apply it and
   rerun the relevant tests.
   ```

3. Review the Agent's proposed tool calls and terminal commands. Depending on your permission settings, you might need to approve actions before they run.
4. Inspect the test output and the Agent's explanation of any failures.
5. Review the proposed code changes. Confirm that they preserve the intended test behavior before keeping them.
6. Rerun the relevant tests and inspect the results.

The Agent doesn't automatically monitor every test run or guarantee that it will fix every failure. Its ability to execute commands and make changes depends on the tools available in the session and your permission settings. Give it explicit instructions about when to run tests, what to investigate, and when to wait for your approval.

## Choose the right tool for the job

Use the following guidance to choose the appropriate Copilot feature:

- **Inline suggestions** are useful for adding test cases to an existing file when you want to follow its established patterns.
- **Fix Test Failure in Test Explorer** is useful for starting an investigation from an individual failing test when the action is available.
- **Failure output in the Chat view** is useful when you need to provide additional context or investigate multiple failures.
- **Agent-driven test runs** are useful for tasks that involve running test commands, inspecting results, and proposing changes across multiple files.

Together, these features support an iterative unit testing workflow. Use Ask or Plan to investigate requirements and design a test strategy, Agent to create and run tests, inline suggestions to extend coverage, and Test Explorer or the Chat view to investigate failures. Always review generated tests and proposed fixes against the expected behavior before relying on the results.