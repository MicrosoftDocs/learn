The Chat view in Visual Studio Code provides a way to use GitHub Copilot to generate, run, and refine unit tests. You can use an agent to inspect your project's existing testing framework, identify test cases, create test files, and run the tests to verify the results.

This unit focuses on using **Agent mode** with the Copilot harness to generate and execute unit tests. You can also use **Ask mode** to investigate testing options and review potential test cases without modifying project files.

## Open the Chat view

Open the Chat view using either of the following options:

- Press **Ctrl+Alt+I** (Windows/Linux) or **Control+Cmd+I** (macOS).
- Select the **Chat** menu in the title bar, and then select **Open Chat**.

The Chat view opens in the Secondary Side Bar. Select **New Chat** (+) to start a new session.

Before sending your first prompt, configure the following controls:

- **Session Target:** Selects the agent harness or execution target for the session. Select **Copilot** to use the current GitHub Copilot workflow.
- **Agent:** Selects the agent responsible for the task. Use **Ask** to investigate your testing options, **Plan** to develop a testing strategy, or **Agent** to create and run tests.
- **Language model:** Select **Auto** to let GitHub Copilot choose a model, or select an available model that suits your task.
- **Permissions:** Controls how the agent obtains approval to use tools. Start with **Manual permissions** so you can review and approve actions that require confirmation. Other available permission levels depend on your environment and configuration.

For unit test generation, start with **Copilot**, **Agent**, **Auto**, and **Manual permissions**. Agent can inspect files, modify test files, and execute terminal commands. Review approval requests and validate the generated tests before keeping the changes.

> [!IMPORTANT]
> The Local harness is deprecated and scheduled for removal in February 2027. Use the Copilot harness for new workflows.

## Optionally, use Ask mode to explore testing options first

Ask mode provides conversational assistance without modifying project files. You can use it to investigate the codebase, compare testing approaches, and identify scenarios that should be covered before generating tests.

Use Ask when you want to:

- Compare candidate test cases for a complex method.
- Identify edge cases and boundary conditions.
- Get recommendations for a testing framework or assertion style.
- Review an example test without creating or modifying files.

To use Ask mode:

1. Open the Chat view and select **Ask** from the agent picker.
2. Attach the relevant source file or code selection using **Add Context** or a context reference such as `#selection`.
3. Ask an analysis question. For example:

   ```text
   What edge cases should I cover when testing the
   CalculateDiscount method?

   List the scenarios, expected results, and explain
   why each one matters.
   ```

4. Review the response and clarify any requirements that need further investigation.
5. Switch to **Agent** when you're ready to generate the tests.

## Inspect and prepare the testing framework

Before generating tests, identify the testing framework, existing test files, test helpers, and commands used by the project.

Reusing the existing testing setup helps ensure that generated tests follow established conventions and can be executed using the project's existing workflow.

Follow these steps:

1. Open the Chat view and select **Agent** from the agent picker. Confirm that the Session Target is **Copilot**.
2. Use **Add Context** to attach the application project file and an existing test file, if available.
3. Ask the Agent to inspect the testing setup before making changes:

   ```text
   Inspect this project's testing setup.

   Identify the test framework, where tests belong, and the
   commands for running an individual test and the related
   test suite.

   Include the runtime, working directory, required
   environment setup, and test runner options.

   Find an existing test that demonstrates the project's
   naming, assertions, and mocking conventions.

   Do not edit files or install dependencies.
   ```

4. Review the findings. Confirm that the identified commands and test framework match the project's actual configuration.
5. If tests already exist, ask the Agent to run the relevant tests as a baseline. Record any existing failures so you can distinguish them from problems introduced by newly generated tests.

   After verifying the runner command, you can ask Copilot to retain it for later testing sessions: "Remember for this repository the verified command for running these tests, its working directory, required setup, and the project configuration that supports it." **Copilot Memory** is an optional paid-plan feature; creating repository memories requires write access and settings that permit Memory. Copilot can recall the command in a later session and check its citations against the current branch. Still verify the setup and run a fresh baseline—remembering a command doesn't establish that today's tests pass. Keep transient failures in the current task context, not persistent memory. See [About GitHub Copilot Memory](https://docs.github.com/copilot/concepts/prompting-and-context/copilot-memory).

6. If the project doesn't have a testing framework, ask the Agent to propose a minimal testing setup:

   ```text
   Propose an xUnit test project that references the
   application project.

   Explain the required packages, project configuration,
   and commands for running the tests.

   Do not create files or install dependencies yet.
   ```

7. Review the proposal before approving any changes or dependency installations. Build and run the test project to verify the setup.

> [!NOTE]
> You can also use `/setupTests` to help configure a testing framework when the experimental command is available in your session. Type `/` in the chat input to check whether it is offered. If it isn't available, use the natural-language workflow described above.

## Generate tests with a natural-language prompt

Once you've identified the testing framework and requirements, you can ask Agent to generate tests for an existing method or code file.

Start with a small scope, such as one method or function, so you can review the generated test cases before expanding coverage.

Follow these steps:

1. Open the application code file that contains the method you want to test.
2. Open the Chat view and confirm that **Agent** is selected.
3. Attach the source file using its active-file context chip or **Add Context**. You can also attach a representative test file and relevant requirements.
4. Ask the Agent to propose test cases before making changes.

   For example:

   ```text
   Propose xUnit tests for the CalculateDiscount method
   in the attached source file.

   Use the supplied requirements to define expected results
   and follow the existing test conventions.

   Include success, failure, and boundary cases.
   Identify any unclear requirements rather than inventing
   expected behavior.

   Do not edit files yet.
   ```

5. Review the proposed test cases and clarify the expected behavior. Use the documented requirements rather than relying exclusively on the existing implementation to determine what the tests should expect.

   If the `CalculateDiscount` requirements involve several interacting rules, you can optionally select **Copilot Fusion** in the model picker, when available, and use **Fusion High** to examine the proposed cases. Fusion can use additional models to critique a response; ask it to identify missing boundary cases and expectations that aren't supported by the requirements. This is a review aid, not proof of coverage. Resolve unclear discount rules yourself before generating tests. Additional model calls can take longer and consume more AI credits, so a small, straightforward method might not warrant this effort level. See [About GitHub Copilot Fusion](https://docs.github.com/copilot/concepts/models/copilot-fusion).

6. Once you've agreed on the test cases, ask the Agent to create them:

   ```text
   Add the agreed tests to Calculator.Tests using xUnit
   and the existing test helpers.

   Keep expected results independent of the method under
   test.

   Do not change application code, add dependencies, or
   refactor unrelated tests.

   Run the relevant tests and report the exact command,
   pass and fail counts, and any skipped tests.
   ```

7. Review any tool approval requests and inspect the generated test files.
8. Check that the tests call the intended methods and contain meaningful assertions. If a test fails, investigate whether the cause is an incorrect expectation, a test setup problem, or an issue in the application code.
9. Review the changes and select **Keep** to retain the tracked edits or **Undo** to revert them.

To target a specific method or block, select the code in the editor and attach it using `#selection`. Also include the source file and relevant requirements when necessary.

### Use available test-generation commands

GitHub Copilot can provide additional testing workflows through slash commands and installed agent skills.

For example, if `/tests` appears in your session's slash-command list, you can use it to request test generation:

```text
/tests Generate xUnit tests for the attached source file
using the supplied requirements.

Include boundary cases, follow existing test conventions,
and do not modify application code.
```

The availability of slash commands depends on the selected harness, installed skills, and configuration. Type `/` in the chat input to discover the commands available in your session. If `/tests` isn't listed, use a natural-language prompt instead.

## Add context to your prompts

The quality of generated tests depends partly on the context you provide. Supplying relevant source files, existing tests, and documented requirements helps Copilot understand what behavior needs to be tested.

You can add context to a Chat view prompt using the following options:

- **Add Context button:** Select the Add Context (+) button to browse and attach files, folders, symbols, or the current editor selection.
- **Active-file context chip:** If the active file appears as a suggested context chip above the chat input, select it to attach the file. If it isn't displayed, use **Add Context** to attach the file explicitly.
- **Drag and drop:** Drag files from the Explorer view or editor tabs into the Chat view to attach them.
- **Context references:** Type `#` followed by a file, folder, or symbol name to include it in your prompt. Use `#selection` to attach the current editor selection, or `#codebase` to ask Copilot to search the workspace for relevant code.
- **External files:** Open relevant Markdown files, such as contributor guidelines or testing conventions, in the editor and attach them using **Add Context**.

For example, attach the application file and ask:

```text
Write a unit test for the CalculateDiscount method
in the attached file.

Follow the conventions used in the existing test files.
```

To target a specific method or block, select the code first and use:

```text
#selection Propose unit tests for the selected code.
Include relevant boundary and error cases.
```

Don't assume that opening a file automatically attaches its entire contents to your prompt. Verify that the relevant context appears in the chat input.

## Review and refine the Agent's changes

Although Agent can create and run tests directly in your project, you remain responsible for reviewing the generated tests and verifying their results.

Use the following practices:

- **Review the diff:** Inspect the changed files from the Chat view. Check the actual code changes and confirm that application code and unrelated files haven't been modified unexpectedly.
- **Keep or Undo:** Agent edits are saved to disk as they are made. Select **Keep** to retain tracked edits and clear their pending-review status, or **Undo** to revert them. Keeping changes does not stage or commit them.
- **Build and run:** Build the test project and execute the relevant tests using the project's existing test commands, Test Explorer, or terminal. Review the actual execution results, including failures and skipped tests.
- **Investigate failures:** Determine whether a failure comes from test setup, an incorrect expectation, or a possible application bug. Don't weaken assertions, delete tests, or skip failing tests simply to obtain a passing result.
- **Iterate:** Use follow-up prompts in the same chat session to refine specific tests, add missing cases, or improve test names and assertions.

Start with the smallest test selection that covers the changes. Once those tests pass, run the related test suite to check for regressions.

If a testing extension exposes a failed test in Test Explorer, you can also hover over the failed test and select **Fix Test Failure** (sparkle icon) to request assistance from Copilot. Review the suggested changes against the expected behavior and rerun the test.

> [!IMPORTANT]
> Selecting **Keep** does not verify that the tests are correct. Review the assertions and actual test execution results before considering the work complete. Changes made through terminal commands or external tools might also require separate inspection; Keep and Undo do not reverse every external side effect.

## Personalize test generation with custom instructions

You can use custom instructions to help GitHub Copilot generate tests that follow your team's testing standards and project conventions.

Custom instructions can specify:

- Preferred testing frameworks, such as xUnit instead of NUnit.
- Naming conventions for test classes and methods.
- Code organization preferences, such as the Arrange-Act-Assert pattern.
- Preferred test helpers, fixtures, and mocking libraries.
- Requirements for testing boundary values and error conditions.
- Commands for running individual tests and the complete test suite.

For repository-level instructions in the Copilot harness, you can use `.github/copilot-instructions.md` or `AGENTS.md`. To define instructions that apply specifically to test files, create a targeted instructions file under `.github/instructions/`.

For example, create `.github/instructions/unit-tests.instructions.md` with the following content:

```markdown
---
applyTo: 'Calculator.Tests/**/*.cs'
---

# Unit testing conventions

- Use xUnit and the Arrange-Act-Assert pattern.
- Follow the existing test class and method naming conventions.
- Reuse existing test helpers and fixtures.
- Derive expected results from documented requirements,
  not from the method under test.
- Include relevant boundary and error cases.
- Keep application code unchanged when adding tests.
- Run the relevant tests after making changes.
- Report failures, skipped tests, and tests that could
  not be executed.
```

The `applyTo` pattern specifies which files the instructions target. Patterns are relative to the workspace or repository root, not the directory containing the instructions file. Adjust the pattern to match your test project's location.

To manage custom instructions:

1. Open the Command Palette using **Ctrl+Shift+P** (Windows/Linux) or **Shift+Cmd+P** (macOS).
2. Run **Chat: Open Customizations**.
3. Select **Instructions** to view or manage the available instruction files.
4. Verify that your new instructions file appears in the customization list.
5. Start a new Copilot chat session and ask the Agent to generate a test to verify that it follows the specified conventions.

Keep the instructions file in source control so that other developers working on the project can use the same guidance.

Custom instructions guide the Agent but don't guarantee that every instruction will be followed. Always review the generated tests and execution results.

## Summary

GitHub Copilot Agent mode can help you generate unit tests, execute them, investigate failures, and refine the results within Visual Studio Code.

A reliable testing workflow starts by identifying the project's existing testing framework and defining expected behavior from documented requirements. You can then ask Copilot to propose test cases, generate the agreed tests, and run them using the project's existing test commands.

Providing relevant source files, existing tests, and custom instructions helps Copilot follow your project's conventions. However, generated tests still require careful review to ensure that their assertions are meaningful, their expected results are correct, and the implementation behaves as intended.