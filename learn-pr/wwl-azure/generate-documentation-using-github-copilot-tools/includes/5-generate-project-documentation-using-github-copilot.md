Project documentation describes the purpose, goals, and requirements of a project. To create project documentation, you need to understand the project structure, its components, and how the components interact with each other.

GitHub Copilot's Chat view is an ideal tool for generating project documentation, because it can analyze the entire project structure and provide high-level overviews of the project. The Chat view can also be used to generate specific types of documentation, such as README files, API references, and other project-related documents.

You can use each of the Chat view modes (Ask, Agent, or Plan) to generate project documentation. Each mode has its own strengths and weaknesses. Project specifications and other constraints affect which mode should be used.

> [!IMPORTANT]
> Agent mode can make multiple model calls while analyzing files and generating documentation. These calls consume GitHub AI Credits based on the model and the input, output, and cached tokens processed. Monitor your AI credit usage as you iterate on project-wide documentation.

## Establish project documentation requirements

Documentation types and content requirements depend on the project, the intended consumers, and the standards adopted by the organization.

For example, the README.md could include the following sections:

- Project Title: The name of your project.
- Description: A brief overview of what the project does and why it exists.
- Table of Contents: Optional, but helpful for longer READMEs.
- Installation: Instructions on how to install and set up the project.
- Usage: Examples of how to use the project, including code snippets or screenshots.
- Features: A list of key features or functionality.
- Configuration: Details on any configuration options or environment variables.
- Contributing: Guidelines for contributing to the project.
- License: Any licenses used by the distributed project.
- Credits and acknowledgments: Recognition of contributors, libraries, or resources used.
- Contact: How to reach the maintainers or project team.
- Changelog: A history of changes and updates (sometimes linked to a separate file).

GitHub Copilot Chat can help you generate project documentation that meets the specific needs of your project and its stakeholders.

## Use the Ask agent mode to generate project documentation

The Ask agent mode can be used to analyze a workspace and then generate documentation.

Use the following process to generate project documentation using the Ask agent mode:

1. Identify the documentation requirements and supporting resources.

    - Identify the documentation requirements for your project. Identify the types of documentation and the required document sections.

    - Identify the resources required to generate the documentation. Your code workspace could be the only required resource. However, you may need to add context to the chat for sections like "Contributing", "Credits", and "Contact".

1. Open the Chat view and start a new chat session using the Ask agent mode.

1. Add context to the chat session.

    - You can add context to the chat session by dragging and dropping files from Visual Studio Code's EXPLORER view into the Chat view. You can also use the **Attach Context** button (paperclip icon).
    - You can open external files in the code editor to include resources that aren't part of the workspace and use them to provide more context. For example, you can open markdown files that contain contributor guidelines or contact information and then use the **Attach Context** button to add them to the Chat view context.

1. Enter a series of prompts that investigate your documentation requirements.

    You can use the Ask agent mode to analyze the workspace and build a chat session history that supports your documentation requirements. Describing your goals can help establish context for the chat session. Asking questions that address your requirements helps GitHub Copilot identify the information needed to generate the documentation.

    Refresh the added context as needed.

1. Enter a prompt that asks for suggested project documentation, listing the required sections that you identified in the first step.

    For example: "`#codebase I need help creating a README file that can be used in the GitHub repository for this workspace. The file should be formatted as markdown. The README file needs to include the following sections: Project Title, Description, Table of Contents, Installation, Usage, Features, Configuration, and License.`"

1. Review the suggested project documentation, and refine the results using new prompts if necessary.

1. Move the suggested project documentation into a project documentation file.

    For example, create a README.md file at the root of the workspace, and the insert the suggested content into the file.

    You can use the Ask agent mode to suggest updates for specific sections of your project after creating the document, or use other GitHub Copilot tools to help with updates.

## Use the Plan agent mode to generate project documentation

Plan mode is best for creating a detailed implementation plan before generating project documentation. The Plan mode analyzes the codebase, identifies documentation requirements, and produces a step-by-step plan. Once the plan is approved, you can hand it off to agent mode for execution.

Use the following process to generate project documentation, such as a README.md file, using the Plan mode:

1. Identify the documentation requirements and supporting resources.

1. Open the Chat view and start a new chat session using the Plan mode.

1. Enter a prompt that describes your documentation task.

    For example: "I need to create a README file and supporting documentation for this project. The README should include: Project Title, Description, Table of Contents, Installation, Usage, Features, Configuration, and License."

1. Review the implementation plan.

    After a few moments, the Plan agent outputs a plan in the Chat view. The plan provides a high-level summary and a breakdown of steps, including any open questions for clarification. You can iterate multiple times to clarify requirements, adjust scope, or answer questions.

1. Once the plan is complete, select **Start Implementation** to hand off the plan to agent mode, or select **Open in Editor** to save the plan as a Markdown file for later use.

    When you select **Start Implementation**, GitHub Copilot switches to agent mode and begins implementing the documentation based on the approved plan. Review the generated documentation files and accept or discard the changes.

## Use Agent mode to generate project documentation

Agent mode is well suited for generating project documentation that requires an in-depth understanding of a project. Copilot can explore the workspace, gather information from multiple files and folders, and use that context to generate documentation describing the project's structure, functionality, and architecture.

You can use different Agent session modes depending on how much control you want over the documentation process:

- **Interactive:** Collaborate with Copilot step by step. Review its findings, provide additional instructions, and guide the documentation process as it progresses.
- **Autopilot:** Allow Copilot to execute documentation tasks autonomously within the configured permissions, including creating or updating multiple files and validating the results.

Use the following process to generate project documentation, such as a README.md file, using Agent mode:

1. **Identify the documentation requirements and supporting resources.**

   Determine which documentation files you want to create or update, such as `README.md`, `UsageExamples.md`, and `ChangeLog.md`.

2. **Open the Chat view and start a new session using Agent mode.**

   Select Interactive or Autopilot depending on whether you want to collaborate with Copilot or allow it to execute the task autonomously.

   For the linked `README.md`, `UsageExamples.md`, and `ChangeLog.md` task below, you can also select **Copilot Fusion** in the model picker, if your plan and model policies make it available. **Fusion High** is an option when coordinating these files warrants additional model-assisted review: Fusion can draft with one model and use others to assess the response before returning it. This can take longer and use more AI credits than **Fusion Standard**. You still need to verify that examples call existing APIs, setup commands work, and links point to the correct files. See [About GitHub Copilot Fusion](https://docs.github.com/copilot/concepts/models/copilot-fusion).

3. **Add context to the chat session.**

   Provide Copilot with relevant project context using the Add Context button or context references in your prompt. You can include workspace files, folders, code selections, and other available resources.

   You can also use `#codebase` to ask Copilot to search the workspace for relevant implementation details.

4. **Enter a prompt describing the documentation requirements.**

   For example:

   "Generate a collection of project documentation files. Create or update the workspace README.md file for this repository. Create or update the UsageExamples.md file and ChangeLog.md file. Include links between the documentation files, cross-reference relevant classes and methods, and ensure consistency across the documents. Base the documentation on the existing implementation rather than making assumptions about functionality."

5. **Review the generated documentation and changes.**

   Examine the proposed changes across all documentation files. In Interactive mode, provide additional instructions to correct or improve specific sections as needed. Review the changes and keep or undo them when satisfied.

   In Autopilot mode, inspect the completed changes and validation results before accepting the work.

### Agent mode capabilities

Agent mode is particularly useful for documentation tasks that involve analyzing and coordinating information across a project.

1. **Multi-file and cross-file documentation generation**

   Copilot can examine relevant files and folders to generate documentation that describes relationships across the codebase. For example, generating an API reference or a README that describes the project's major components.

2. **Automated project analysis and summarization**

   Copilot can examine the project architecture, identify important classes and services, and produce summaries, diagrams, or tables that explain relationships between components.

3. **Dynamic content generation**

   Copilot can generate usage examples, class responsibility tables, and lists of public APIs based on the existing implementation.

4. **Batch documentation tasks**

   Copilot can coordinate multiple documentation tasks in one workflow. For example, updating README.md, creating CONTRIBUTING.md, generating API documentation, and updating a changelog.

5. **Intelligent linking and navigation**

   Copilot can create links between documentation files and cross-reference relevant classes, methods, and components to improve documentation consistency and navigation.

Agent mode is particularly useful for project-wide, multi-file documentation tasks that require codebase exploration, information synthesis, and coordinated updates across multiple files.

### Maintain documentation after code changes

After you generate `README.md` and `UsageExamples.md`, later code changes can leave their examples incomplete. For example, a C# service might add a cancellation-token parameter without updating its usage example. A documentation automation can compare the changed API with the example and propose a correction. Your team still verifies the example before publishing it.

Use this optional workflow in a private or internal repository with a supported paid Copilot plan, write access, and policies that permit Copilot cloud agent and Automations. If you don't have access, continue maintaining documentation through the interactive Agent workflow described earlier.

1. **Define the documentation check.**

   Identify the source files that define the public API and the documentation that describes it. Use a merged API change for your first test, so the automation compares documentation with code already on the default branch. A proposed API change might never merge; documenting it prematurely could make the published examples incorrect.

1. **Choose who maintains the automation.**

   On GitHub.com, open the repository's **Agents** > **Automations** > **Create automation**, then select **Create manually**. Choose **Shared** under **Type** for this team-maintained check. Contributors with write access can update its prompt when APIs or documentation conventions change. Readers can inspect its configuration and runs, and the automation remains with the repository if its creator leaves.

   Shared runs use Copilot's identity and charge AI credits to the repository owner. For an organization-owned repository, an administrator must permit **Allow use of Copilot cloud agent billed to the organization**. Choose **Personal** instead for an individual check whose configuration only you maintain and whose AI credits you pay. You can't change the type after creation. In either case, repository readers can see the run sessions, so don't put secrets in the prompt.

1. **Connect the prompt to evidence.**

   Adapt this prompt to the source paths and documentation files you identified:

   ```text
   Compare README.md and UsageExamples.md with the public APIs
   on the default branch. For each outdated example, identify
   the source file and method that support the correction.
   Check parameter names, return types, and required setup.
   Propose only necessary documentation changes in a pull request.
   Explain what you validated and what still needs a maintainer's check.
   If no correction is needed, report that result without opening a pull request.
   Do not change application code, edit the changelog, or merge pull requests.
   ```

1. **Select triggers and tools for that task.**

   Start with a schedule that fits the team's review capacity. It checks the current default branch rather than every intermediate API edit. For earlier feedback on unmerged changes, use pull request opened or synchronized triggers, filter to the API's source paths, and change the prompt to report proposed documentation corrections for that pull request instead.

   Select only tools needed to read source and documentation, push documentation changes, and open a pull request. Don't grant merge tools. A prompt's instruction not to merge isn't a replacement for restricting tools. Keep events from Copilot excluded through **Can be triggered by** unless you deliberately configure a follow-up automation.

1. **Set limits before recurring runs.**

   Set a **Per run** AI credit limit to stop an expensive run and a daily, weekly, or monthly limit to restrict recurring usage. Period limits block new runs after the limit is reached; they don't stop active runs. GitHub Actions compute charges are separate. Check actual usage during testing before choosing a schedule your team can sustain.

1. **Test and review the result.**

   Save the automation, select **Run**, choose the trigger to simulate, and select **Run now**. Inspect the session and proposed pull request. For the cancellation-token example, compare the documented call with the actual method signature and compile or run the example in the supported setup. Check links and confirm that application code and the changelog remain unchanged.

   Also test an already accurate example: the automation should explain that no correction is needed rather than create an unnecessary pull request. If validation fails, fix the prompt or permissions and repeat the test before relying on scheduled runs. Disable the automation if it produces repeated incorrect changes.

1. **Keep publication subject to review.**

   A maintainer reviews the evidence, runs the required checks, and decides whether to merge. Pull requests from shared automations require an additional approval by default when the repository requires approvals. Administrators can adjust that extra requirement in rulesets, but not in branch protection rules. Approving a workflow run and approving a pull request are separate decisions.

Once the check produces useful results, extend it only for a concrete need. An external documentation report can trigger it through the REST API with the affected API and report as context. If resolving the report requires external reference material, an administrator can configure an MCP server; select only its required tools and review their access, which can extend beyond the repository.

For outcome-based improvements, ask Copilot to create an evaluator in the same shared automation group. It can use recorded results and outcomes it has permission to inspect to propose changes. For example, repeated rejection of unnecessary edits might justify a narrower prompt, not broader write access. Review proposed prompt, tool, and trigger changes before applying them. If you chain a follow-up check through Copilot events or automation success or failure triggers, ensure it doesn't trigger the documentation writer again. Acceptance is useful feedback, but it doesn't prove an example works.

For setup details, see [Creating automations with Copilot cloud agent](https://docs.github.com/copilot/how-tos/use-copilot-agents/cloud-agent/create-automations).

## Summary

GitHub Copilot can help you generate project documentation that meets the specific needs of your project and its stakeholders. The Chat view can be used to generate project documentation in three different modes: Ask, Agent, and Plan. Each mode has its own strengths and weaknesses, and the best mode to use depends on the specific task at hand. The Ask agent mode is best for asking questions about your codebase or technology concepts. The Agent mode is best for generating project documentation that requires an in-depth understanding of the project. The Plan mode is best for creating a detailed implementation plan before generating documentation, which can then be handed off to Agent mode for execution.
