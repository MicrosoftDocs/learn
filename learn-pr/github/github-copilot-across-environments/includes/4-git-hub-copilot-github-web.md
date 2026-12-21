GitHub Copilot extends beyond your local development environment to provide AI assistance directly on GitHub.com. When working with repositories, issues, pull requests, and discussions on the GitHub web interface, you can leverage Copilot's capabilities to streamline your workflow and enhance collaboration.

In this unit, we'll cover:

- How to access GitHub Copilot on GitHub.com
- Starting a Copilot in the cloud session on GitHub.com
- Repository exploration and documentation
- Pull request assistance
- Issue management
- Code review and collaboration
- GitHub Copilot error explanation in GitHub Actions

## Accessing Copilot on GitHub.com

Copilot is integrated throughout the GitHub web interface, appearing as a chat button or inline suggestions in various contexts. You can access Copilot features in several areas:

- **Repository pages** - Get explanations of code, documentation, and project structure
- **Issues and pull requests** - Generate summaries, suggest solutions, and draft responses  
- **Discussions** - Help formulate responses and provide technical insights
- **Code review** - Analyze changes and suggest improvements

## Copilot in the cloud on GitHub.com

Copilot on GitHub.com is part of the connected cloud experience. You can start a session from the Copilot page or a repository's Agents tab, ask questions about code and repositories, or start code changes. Sessions can continue across supported surfaces, including GitHub Mobile, the Copilot CLI, the Copilot app, and Visual Studio Code.

:::image type="content" source="../media/copilot-agent-tasks-overview.png" lightbox="../media/copilot-agent-tasks-overview.png" alt-text="Screenshot of the Recent sessions panel in the GitHub.com header and the New session button.":::

Cloud sessions can run in the background while you focus on other work.

### Repository exploration and documentation

- **Code explanation**: Ask Copilot to explain complex code sections, functions, or entire files
- **Project overview**: Get AI-generated summaries of repository purpose, architecture, and key components
- **Documentation generation**: Create or improve README files, API documentation, and code comments

Example: "Explain the main functionality of this repository and its key components"

:::image type="content" source="../media/copilot-repository-exploration.png" lightbox="../media/copilot-repository-exploration.png" alt-text="Screenshot of GitHub Copilot on GitHub.com explaining a repository and its key components.":::

### Pull request assistance

GitHub Copilot on GitHub.com significantly accelerates your pull request workflow by automating many time-consuming review and documentation tasks:

- **PR summaries**: Generate comprehensive summaries of changes made in a pull request, helping reviewers quickly understand the scope and impact of modifications
- **Review suggestions**: Get recommendations for code improvements and potential issues before formal review, reducing review cycles
- **Merge conflict resolution**: Select **Watch and fix** in the merge box, and Copilot fixes failed workflows and merge conflicts on the pull request
- **Documentation updates**: Automatically suggest updates to README files, changelogs, and other documentation based on code changes

These features help maintain development velocity by reducing the manual effort required to prepare and review pull requests, allowing teams to focus on code quality rather than administrative tasks.

Example: "Summarize the changes in this pull request and highlight any potential concerns"

To generate a summary on GitHub.com, open the pull request description field. In the header of the field, select **Copilot actions** (the Copilot icon), and then select **Summary**.

:::image type="content" source="../media/copilot-pull-request-assistance.png" lightbox="../media/copilot-pull-request-assistance.png" alt-text="Screenshot of a new pull request form, with the Copilot actions menu open and the Summary option.":::

The results show how Copilot can quickly generate comprehensive PR summaries that would typically take several minutes to write manually:

:::image type="content" source="../media/copilot-pull-request-assistance-summary.png" lightbox="../media/copilot-pull-request-assistance-summary.png" alt-text="Screenshot of a pull request description field with a summary that Copilot generated.":::

### Issue management

- **Issue analysis**: Break down complex problems into actionable tasks
- **Solution brainstorming**: Generate potential approaches to resolve reported issues
- **Reproduction steps**: Help create clear steps to reproduce bugs or issues

Example: "Analyze this issue and suggest potential solutions with implementation approaches"

:::image type="content" source="../media/copilot-issue-analysis.png" lightbox="../media/copilot-issue-analysis.png" alt-text="Screenshot of GitHub Copilot analyzing a GitHub issue and providing solution suggestions and implementation approaches.":::

### Code review and collaboration

GitHub Copilot enhances your code review process by providing intelligent insights and suggestions that help maintain high code quality and catch potential issues early:

- **Review comments**: Generate thoughtful code review comments with specific suggestions
- **Security analysis**: Identify potential security vulnerabilities or best practice violations
- **Performance optimization**: Suggest improvements for code efficiency and performance

> [!NOTE]
> Copilot code review consumes AI credits for model interactions and uses GitHub Actions runners for agentic capabilities, such as gathering repository context and running tools. In private repositories, runner costs draw on included GitHub Actions compute usage; runner usage is free in public repositories. For details, see [Code review usage and billing](https://docs.github.com/en/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#code-review-usage-and-billing).

Example: "Review this code change and provide feedback on security and performance considerations"

To get a review on a pull request, request Copilot as a reviewer. When Copilot finishes, it posts an overview comment. The comment shows its assessment, such as **Changes recommended**, lists open findings with their severity, and shows the review effort level that it used. Copilot also leaves its suggestions as comments on the relevant lines of code.

:::image type="content" source="../media/copilot-code-review-comments.png" lightbox="../media/copilot-code-review-comments.png" alt-text="Screenshot of a Copilot code review overview on a pull request, with recommended changes and open findings.":::

## Explain GitHub Actions errors with GitHub Copilot

GitHub Copilot can help explain and resolve errors that occur in GitHub Actions workflows. This feature analyzes failed workflow runs and provides insights into what went wrong and how to fix it.

### How Copilot explains action errors

- **Error analysis**: Copilot examines log files and identifies the root cause of failures
- **Solution suggestions**: Provides specific recommendations to resolve workflow issues
- **Best practices**: Offers guidance on improving workflow reliability and performance
- **Context awareness**: Understands the relationship between different workflow steps and dependencies

To use it, open the failed workflow run, and then select **Explain error** at the top of the page. In a pull request, you can also select the menu next to the failed check in the merge box, and then select **Explain error**. A Copilot Chat window opens with instructions to resolve the issue.

:::image type="content" source="../media/copilot-actions-error-explanation.png" lightbox="../media/copilot-actions-error-explanation.png" alt-text="Screenshot of a failed GitHub Actions job log, with the Fix with Copilot and Explain error buttons.":::
