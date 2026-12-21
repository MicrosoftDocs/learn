Content exclusion tells supported GitHub Copilot features to ignore specified files. For agents, it's a guardrail that can miss indirect file access, not a filesystem security boundary.

In this unit, you learn about:

- Enabling content exclusions from repositories and organizations.
- Analyzing the impact of content exclusions on generated code suggestions.
- Identifying scenarios where content exclusions might not be fully effective.

## Configurations for content exclusion

To implement content exclusion strategies, repository administrators and organization owners can use the following configurations.

### Configure content exclusions for repositories

1. On GitHub, go to the main page of the repository.

1. Under the repository name, select **Settings**.

1. In the sidebar, under **Code, planning, and automation**, select **Copilot**, and then select **Content exclusion**.

1. In the box under **Paths to exclude in this repository**, enter the paths to the files that Copilot should ignore.

### Configure content exclusions for organizations

1. In the upper-right corner of GitHub, select your profile picture, and then select **Organizations**.

1. Next to the organization, select **Settings**.

1. On the left sidebar, select **Copilot** > **Content exclusion**.

1. Enter the details of files or repositories to exclude from Copilot suggestions.

## Impact of content exclusion on code suggestions

You can use content exclusions to configure GitHub Copilot to ignore certain files. When you exclude content from GitHub Copilot:

- Code completion is no longer available in the affected files.
- The content in affected files won't inform code completion suggestions in other files.
- The content in affected files won't inform Copilot's responses.

Content exclusions can significantly affect the quality and relevance of code suggestions that GitHub Copilot generates. When you exclude certain files or directories, GitHub Copilot won't use the content in those files to inform its suggestions. This action can lead to more secure and compliant code suggestions, but it might also reduce the overall context available to GitHub Copilot. This reduction could potentially affect the accuracy and usefulness of the suggestions.

For example, excluding a critical configuration file might prevent Copilot from suggesting relevant code snippets that depend on the configurations defined in that file. It's essential to carefully analyze which files should be excluded to balance security and functionality.

You can specify content exclusions in the settings for a repository, an organization, or an enterprise. Content exclusion settings that are defined in an organization or repository within an enterprise apply to all members who are licensed as part of a GitHub Copilot Business or GitHub Copilot Enterprise subscription.

## Limitations of content exclusions

Although content exclusions are a valuable tool for managing privacy and security, they might not be fully effective in some scenarios. For instance:

- **Tool limitations**: Support varies by tool. Visual Studio, Visual Studio Code, and JetBrains IDEs support content exclusion for inline suggestions, chat, and agents. Xcode and Eclipse support it only for inline suggestions. Content exclusion doesn't apply to symbolic links or to repositories on remote filesystems, and third-party MCP servers might not respect it.
- **Indirect file access**: Agents check identifiable file paths in commands and scripts before running them, but those checks can miss indirect access. Use operating system permissions or other access controls to restrict access to sensitive files. For more information, see [Content exclusion for GitHub Copilot](https://docs.github.com/en/copilot/concepts/security-governance-and-network-settings/content-exclusion).
- **Semantic information**: Copilot might still use semantic information from an excluded file if the IDE provides the information in a nonexcluded file. This includes type information and hover-over definitions for symbols or function calls used in code.
- **Policy scope**: A repository's exclusions affect any Copilot user who works in that repository. An organization's exclusions affect users who get a Copilot seat through that organization. Anyone else who can access the specified files can still see code completion suggestions and Copilot Chat responses referencing the specified files.
