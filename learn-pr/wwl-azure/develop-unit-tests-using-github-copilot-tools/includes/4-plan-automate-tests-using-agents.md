The previous unit used Agent mode to generate tests from a single Chat view prompt. Larger testing tasks often require more structure, such as deciding what to test, creating a test project, generating tests across multiple files, and running the resulting test suite.

GitHub Copilot provides a planning workflow and Agent mode to support these tasks. You can use the Plan agent to research the project and develop a test strategy, then hand the approved plan to an implementation agent. Alternatively, you can use Agent mode directly when the requirements are already clear.

This unit focuses on coordinating multi-step testing tasks using the Plan and Agent workflows.

## Compare the Ask, Plan, and Agent agents

The Copilot harness provides three built-in agents, each designed for a different type of task.

| Agent | Best for | Typical use in unit testing |
|---|---|---|
| **Ask** | Read-only analysis and questions about your code | Explore edge cases, compare testing frameworks, and investigate existing tests. |
| **Plan** | Researching tasks and creating implementation plans | Design a multi-file testing strategy that you can review before implementation. |
| **Agent** | Implementing changes and validating results | Create test projects, generate tests, run test suites, and investigate failures. |

Select the appropriate agent from the agent picker. In the Copilot harness, you can start the planning workflow by entering `/plan` followed by your task description.

Agent sessions also support different execution modes:

- **Interactive:** Collaborate with Copilot as it performs the task. Review progress and provide additional instructions as needed.
- **Plan:** Research the task and develop an implementation plan before making changes.
- **Autopilot:** Allow Copilot to continue working across multiple steps without waiting for you to submit another prompt at every stage.

The Plan agent and Plan session mode are related but distinct concepts. The Plan agent creates an implementation plan, while the Plan session mode determines how the session approaches the task.

> [!IMPORTANT]
> GitHub Copilot usage is measured using AI Credits under the usage-based billing model. Credit consumption depends on token usage and the applicable model rates. Longer tasks involving project exploration, tool calls, test execution, and multiple iterations can consume more credits. Check your plan's allowance and usage before starting extensive workflows.

## Use the Plan agent to design a test strategy

The Plan agent researches your project, identifies relevant files and dependencies, asks clarifying questions, and produces a structured implementation plan.

For larger testing tasks, planning first helps you identify what needs to be tested, how the tests should be organized, and how to verify the results before implementation begins.

To plan a set of unit tests:

1. **Identify the code and requirements to test.**

   Determine which classes, methods, or components require tests. Gather the relevant source files, existing test files, and requirements that describe the expected behavior.

2. **Open the Chat view and start a planning session.**

   Select the **Copilot** Session Target and enter `/plan` followed by your task description.

3. **Describe the testing requirements.**

   For example:

   ```text
   I need unit tests for the methods in the Calculator
   class.

   Use xUnit and the existing test helpers. Base expected
   results on the attached requirements and flag unclear
   behavior.

   Identify the existing test setup and record a baseline
   test run.

   Propose a testing strategy covering success, failure,
   and boundary cases.

   Organize the tests in Calculator.Tests without changing
   application code.
   ```

   Use **Add Context** to attach the application files, an existing test file, and relevant requirements.

4. **Answer any clarifying questions.**

   The Plan agent might ask about framework preferences, naming conventions, test data, dependencies, or expected behavior before completing its research.

5. **Review the proposed plan.**

   When Copilot presents a **Review Plan** card, inspect the plan before approving implementation.

   Select **Open Full Plan** to view the complete plan in the Markdown editor. Depending on the session, the interface might instead display **Open Plan** or **Plan summary**.

   Review the proposed steps, affected files, testing requirements, and verification strategy. You can edit the plan or add comments to request changes.

   For example, you might request the following refinement:

   ```text
   Keep the existing test framework and helpers.
   Do not modify application code.
   Separate unit tests for success, failure, and
   boundary conditions.
   Include a baseline test run and a final regression
   test run.
   ```

   Submit your feedback and review the revised plan before proceeding.

6. **Choose how to proceed with the approved plan.**

   The plan-review card provides different actions depending on the session:

   - **Implement Plan:** Approve the plan and begin implementation in the current session.
   - **Approve Plan Only:** Approve the plan without starting implementation.
   - **Implement with Autopilot:** Continue implementation using Autopilot, where available.
   - **Reject:** Decline the plan without starting implementation.

   Plan approval does not automatically approve every tool action. Review any additional permission requests before allowing file changes or terminal commands.

The Plan agent is particularly useful when your testing task involves multiple files, new test classes or fixtures, unfamiliar dependencies, or testing conventions that need to be established before implementation.

## Use Agent mode to automate test workflows

Agent mode can coordinate multi-step testing tasks across your workspace. It can inspect source files, create or update test files, execute terminal commands, run tests, and investigate failures.

Unlike a planning workflow, Agent mode focuses on carrying out the requested work.

To use Agent mode to create and run unit tests:

1. **Open the Chat view and select Agent.**

   Start a new session using the **Copilot** Session Target and select **Agent** from the agent picker.

2. **Provide the task context.**

   Use **Add Context** to attach the source files, relevant requirements, and representative test files.

   You can also reference files and folders using `#` in your prompt. The Agent can search the workspace for additional information when necessary.

3. **Choose an execution mode.**

   Select the execution mode that matches the level of control you want:

   - **Interactive:** Work with Copilot step by step, reviewing proposed actions and providing additional instructions.
   - **Autopilot:** Allow Copilot to continue through the testing workflow with fewer interruptions.

   You can use Interactive mode when you want to review the testing approach as it progresses. Autopilot is useful when the requirements are well defined and you want Copilot to complete several related steps independently.

4. **Configure the available tools and permissions.**

   Copilot agents can use tools to inspect files, edit code, execute terminal commands, and perform other operations.

   To manage the tools available to the Copilot harness:

   - Open the Chat view.
   - Select **Open Customizations** in the title bar, or run **Chat: Open Customizations** from the Command Palette.
   - Select the **Tools** tab.
   - Enable or disable the tools that are appropriate for your workflow.

   Useful capabilities for testing tasks include file editing, terminal execution, and tools provided by compatible testing extensions.

   Tool availability and tool approval are separate. Enabling a tool allows the Agent to select it, but permission settings still determine whether an action requires approval.

   For a testing exercise, start with **Manual permissions** so you can review actions that require confirmation.

5. **Enter a prompt describing the testing task.**

   For example:

   ```text
   Inspect the testing setup for the attached source file.

   Reuse the existing testing framework and helpers. If
   the project doesn't have a testing framework, propose
   an xUnit test project and wait for approval.

   Run the relevant existing tests as a baseline.

   Add tests for the supplied requirements without changing
   application code.

   Run the tests and report the exact command, pass and
   fail counts, and skipped tests.

   Investigate failures before proposing separate fixes.
   ```

6. **Monitor the Agent as it works.**

   Follow the Agent's progress and inspect its tool calls and results.

   - Review file modifications and terminal commands.
   - Allow or decline tool calls when approval is requested.
   - Check the output of test execution.
   - Provide additional instructions if the Agent needs clarification or takes an incorrect approach.

   In Autopilot mode, Copilot continues working across multiple steps without waiting for another prompt at every turn. However, its actions remain subject to the configured permissions and sandbox restrictions.

7. **Review the generated tests and implementation changes.**

   Inspect the changed files and verify that the tests match the documented requirements.

   Use follow-up prompts to refine the tests, add missing cases, or investigate failures.

8. **Keep or undo the changes.**

   Select **Keep** to retain tracked edits and clear their pending-review status, or **Undo** to revert them.

   Agent changes are already saved to disk as they are made. Selecting Keep does not stage or commit the changes. Also inspect Source Control for changes made through terminal commands or other tools that aren't tracked by the editor's working set.

9. **Run the relevant test suite again.**

   Build the test project and execute the tests. Compare the results with the baseline to identify regressions and confirm that the new tests behave as expected.

### Investigate recurring test failures with Copilot Automations

The Agent workflow above runs in your current session. For repeated investigation after CI failures, an optional **Copilot Automation** can start a cloud-agent session with the failure context. Keep GitHub Actions responsible for executing the test suite and enforcing required checks; an automation's completion doesn't mean the tests passed.

You can create and manage this cloud automation without leaving VS Code. In VS Code 1.144 or later, open the **Agents** window and select **Automations**. Ensure `chat.automations.enabled` and `chat.automations.cloud.enabled` are enabled, then choose **Run in the Cloud** when creating the automation. Review its prompt, repository, allowed tools, and triggers before saving. Cloud schedules and supported GitHub event triggers continue when VS Code is closed or your computer is off; local scheduled automations still need their execution host running. Settings don't grant access to an otherwise ineligible repository.

In an eligible private or internal repository, a failure-reporting integration can call the automation's REST API trigger with the workflow-run URL and relevant output. This isn't a built-in workflow-failure trigger: your integration must detect the failure and invoke the API. Automations require write access, a supported paid Copilot plan, and policies that permit cloud agent and Automations.

Use a narrow investigation prompt:

```text
Inspect the reported failure and the relevant xUnit tests.
Distinguish an incorrect expectation, a setup problem, and a
possible application defect. Report evidence for the diagnosis.
Do not weaken assertions or change application code.
```

The expanded GitHub tools include retrying workflow runs. Enable that tool only if retries are appropriate for this task; don't repeatedly retry a deterministic failure. If output lives in an external test-reporting service, configure its MCP server in repository settings and select only the necessary retrieval tools. MCP access can extend beyond this repository.

Set a per-run AI credit limit to bound investigation and a daily limit to prevent a busy failure-reporting integration from starting unlimited sessions. Period limits don't stop a run already in progress, and AI credit limits don't cap separate GitHub Actions compute charges.

A companion evaluator can examine whether maintainers accepted the diagnoses or resulting fixes and propose better prompts, tools, or triggers. Review those proposals before applying them; never accept a change that treats removed assertions as a successful outcome. See [Copilot Automations](https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/about-automations).

Select a run in the Automations history to inspect its session and results. Use **Open on GitHub** for trigger configuration that VS Code doesn't support. To stop recurring investigations, disable or delete the cloud automation; hiding the controls or closing VS Code doesn't stop it. See [Create and manage agent automations](https://code.visualstudio.com/docs/agents/run/automations).

## Decide when to use Plan, Agent, or both

Choose the workflow that best matches the complexity and clarity of your testing task.

- **Use Ask first** when you need to understand existing code, identify edge cases, or explore testing approaches without modifying files.
- **Use Plan first** when the task involves multiple files, uncertain requirements, new test infrastructure, or a testing strategy that needs review before implementation.
- **Use Agent directly** when the testing requirements are clear and you want Copilot to create and execute the tests.
- **Use Plan followed by Agent** when you want a reviewable implementation strategy followed by coordinated test generation and execution.

For example, if you need to add unit tests for a well-defined method in an existing test project, Agent mode can handle the task directly. If you need to establish a testing framework, determine the appropriate test coverage, create multiple test classes, and validate a larger test suite, planning first provides a more structured approach.

The combination of Plan and Agent gives you control over the scope and testing strategy while allowing Copilot to automate the implementation and verification work.