GitHub Copilot isn’t just for Integrated Development Environments(IDEs)—it’s now a powerful assistant in your terminal. **GitHub Copilot CLI** brings Copilot directly into the command line, where it can explain commands, suggest shell commands from natural language, and help you work safely and interactively with your files and projects.

Copilot CLI uses GitHub authentication and runs independently from GitHub CLI, though it uses your existing credentials. Whether you’re new to the command line or an experienced developer, Copilot CLI reduces guesswork and speeds up everyday workflows.

This unit covers:

* Installing and running GitHub Copilot CLI
* Interactive sessions in the terminal
* Slash commands and natural language input
* Configuration and options

## Installing and launching Copilot CLI

Install via **Homebrew** on macOS and Linux:

```bash
brew install --cask copilot-cli
```

Or use the **official install script**:

```bash
curl -fsSL https://gh.io/copilot-install | bash
```

Launch Copilot CLI in **interactive mode**:

```bash
copilot
```

Copilot CLI displays a welcome banner and a prompt:

:::image type="content" source="../media/copilot-cli-banner.png" alt-text="Screenshot of Copilot CLI interactive mode after launch, with the welcome banner and the prompt.":::

On first launch, Copilot asks whether you trust the files in the current folder. Copilot may read, modify, or execute files in this directory during the session, so only proceed in locations you trust. Choose one of the options:

- **Yes**: Trust the folder for this session only.
- **Yes, and remember this folder for future sessions**: Trust the folder now and in later sessions.
- **No (Esc)**: End the session.

:::image type="content" source="../media/copilot-cli-trust-files.png" alt-text="Screenshot of the Copilot CLI prompt that asks you to confirm folder trust, with three options.":::

You can use the `@` to select a specific file you want to work with as context.

:::image type="content" source="../media/copilot-cli-select-file.png" alt-text="Screenshot of the file list that Copilot CLI shows after you type @.":::

Inside an interactive session, you can:

* Use **slash commands** (`/command`) to control the session and configure Copilot CLI.
* Type **natural language prompts** to explain, suggest, or revise commands.

For **one-shot prompts** without entering full interactive mode:

```bash
copilot -p "explain brew install git"
copilot -p "find large files and suggest how to delete them"
```

## Common slash commands

Slash commands are explicit session-control commands. Here are the most common ones:

| Slash Command          | Description                                           |
| ---------------------- | ----------------------------------------------------- |
| `/help`                | Show available commands and options                   |
| `/feedback`            | Submit feedback on a response or suggestion           |
| `/exit`                | Exit interactive mode                                 |
| `/model <model>`       | Select which AI model to use                          |
| `/theme [THEME]`       | View or set the color mode, such as `default`, `github`, `dim`, `high-contrast`, or `colorblind` |
| `/skills`              | Manage skills for enhanced capabilities               |
| `/mcp`                 | Manage MCP server configuration                        |
| `/list-dirs`           | Show allowed directories for file operations          |
| `/reset-allowed-tools` | Reset allowed tools list                              |

> Slash commands control the session from inside interactive mode. You can also set options with command-line flags and configuration files.

## Example workflows

### 1. Explain a command

```text
> Explain what `git reset --hard HEAD` does
```

Copilot will provide a detailed explanation.

:::image type="content" source="../media/copilot-explain-in-cli.png" alt-text="Screenshot of Copilot CLI explaining a command in interactive mode.":::

### 2. Suggest a command

> [!CAUTION]
> This command deletes real files. Review the suggested command carefully, and try it in a test folder first.

```text
> Find and delete all .log files in my home folder
```

Copilot generates a command suggestion and asks for your approval before it runs the command. Choose **Yes** to run it, or choose **No, and tell Copilot what to do differently (Esc)** to reject it and give new directions. Depending on the command, Copilot can also offer to remember the approval for the current location or session.

:::image type="content" source="../media/copilot-cli-suggest-command.png" alt-text="Screenshot of Copilot CLI suggesting a command in interactive mode.":::

### 3. Revise a suggestion

After receiving a suggestion, you can type a follow-up prompt to revise the suggested command:

```text
> Include only files modified in the last 7 days
```
:::image type="content" source="../media/copilot-cli-revise-suggestion.png" alt-text="Screenshot of Copilot CLI improving a suggestion based on the follow-up prompt.":::

### 4. Provide feedback

After a response or suggestion:

```text
> /feedback
```
:::image type="content" source="../media/copilot-cli-provide-feedback.png" alt-text="Screenshot of the options that Copilot CLI shows for the /feedback slash command.":::

Copilot shows a list of feedback options. For example, you can complete a private feedback survey, submit a bug report, or suggest a new feature. Choose an option, and then complete the form that opens.

### 5. Exit interactive mode

```text
> /exit
```

## Configuration options

In Copilot CLI, configuration is handled via:

1. **Slash commands** inside interactive mode

   * `/model` choose AI model
   * `/theme` view or set the color mode
   * `/skills` manage enhanced capabilities
   * `/reset-allowed-tools` reset tools
   * `/list-dirs` view allowed directories
   * `/mcp` MCP server settings

2. **Copilot CLI configuration** (non-interactive mode)

  Copilot CLI configuration is managed through permission prompts, command-line flags, and local configuration files. These settings control what Copilot can access and do on your behalf.

Common configuration options include:

- Trusted directories – Control where Copilot can read, edit, and run files.
- Tool permissions – Allow or restrict Copilot from running shell commands or modifying files using flags like `--allow-tool` or `--deny-tool`.
- Path permissions – Control which directories Copilot can access.
- URL permissions – Manage which external domains Copilot can connect to.

Refer to the [official GitHub Copilot CLI documentation](https://github.com/github/copilot-cli) for full configuration options.

## Sandboxed execution environments

GitHub Copilot CLI supports sandboxed execution environments that help protect your system while allowing Copilot to perform tasks on your behalf.

Sandboxing isolates commands, file operations, and other activities from your primary development environment. Depending on your workflow, you can choose between **local sandboxing** and **cloud sandboxing**.

### Local sandboxing

Local sandboxing allows Copilot to execute commands inside a restricted environment on your machine.

When enabled, Copilot's access to your filesystem, network connectivity, and operating system capabilities is limited, helping reduce the risk of unintended changes while still allowing you to benefit from agent-assisted workflows.

To enable local sandboxing during an interactive session:

```shell
/sandbox enable
```

After enabling sandboxing, commands executed by Copilot run within the sandboxed environment rather than directly on your host system.

#### Benefits of local sandboxing

| Benefit               | Description                                                           |
| --------------------- | --------------------------------------------------------------------- |
| Improved security     | Restricts access to sensitive system resources.                       |
| Safer experimentation | Allows you to test agent-driven workflows with reduced risk.          |
| Local execution       | Uses your machine's resources without requiring cloud infrastructure. |
| Greater control       | Provides additional safeguards while using autonomous agents.         |

### Cloud sandboxing

Cloud sandboxing allows Copilot CLI sessions to run inside fully isolated Linux environments hosted by GitHub.

Unlike local sandboxing, cloud sandbox sessions execute entirely in GitHub-hosted infrastructure and remain separate from your local machine and from other sandbox sessions.

Cloud sandboxing is built on Azure Container Apps Sandboxes, with GitHub providing authentication, governance, policy enforcement, and billing integration.

To start a cloud sandbox session:

```shell
copilot --cloud
```

Once started, Copilot can run commands, modify files, execute tests, and perform development tasks inside the cloud environment rather than on your local device.

#### Benefits of cloud sandboxing

| Benefit             | Description                                           |
| ------------------- | ----------------------------------------------------- |
| Strong isolation    | Workloads run separately from your local machine.     |
| Device flexibility  | Resume sessions from different devices.               |
| Resource offloading | Uses cloud resources instead of local CPU and memory. |
| Parallel execution  | Run multiple agent-driven tasks simultaneously.       |

### Continue sessions across devices

Because cloud sandbox sessions run in GitHub-hosted infrastructure, work is not tied to a specific computer.

This allows you to:

* Start a session on one device
* Resume the same session from another device
* Continue work without manually transferring files or recreating environments

This flexibility is especially useful for developers who work across multiple machines or locations.

### Cloud sandbox session lifecycle

Cloud sandbox sessions can exist in three states:

| State       | Description                                                       |
| ----------- | ----------------------------------------------------------------- |
| **Active**  | The session is running and available for interaction.             |
| **Stopped** | The session is paused, but its state is preserved for future use. |
| **Deleted** | The session and all saved state are permanently removed.          |

When a session is stopped, GitHub saves a snapshot of the environment, including files, environment variables, and in-progress work. Resuming the session restores the saved state so you can continue where you left off.

### Authentication and access

Cloud sandboxes use the same authentication model as GitHub Copilot CLI.

If you can authenticate to GitHub Copilot CLI and have access to GitHub Copilot, no additional cloud provider configuration is required.

You do not need to:

* Manage API keys
* Configure cloud infrastructure
* Provision virtual machines
* Maintain container environments

> [!NOTE]
> Cloud sandboxes don't have a separate access policy. If you get Copilot through an organization or enterprise, the **Copilot in the cloud** policy controls whether you can start sessions in a cloud sandbox. The policy is enabled by default.

### Local vs cloud sandboxing

| Feature             | Local Sandbox                | Cloud Sandbox                    |
| ------------------- | ---------------------------- | -------------------------------- |
| Execution location  | Local machine                | GitHub-hosted environment        |
| Resource usage      | Local resources              | Cloud resources                  |
| Isolation level     | Restricted local environment | Fully isolated cloud environment |
| Device independence | No                           | Yes                              |
| Parallel workloads  | Limited by local hardware    | Easily scalable                  |

### When should you use sandboxing?

Consider using sandboxing when:

* Working with unfamiliar repositories
* Testing agent-generated commands
* Running autonomous workflows
* Performing potentially destructive operations
* Working across multiple devices
* Offloading compute-intensive development tasks

Sandboxing provides an additional layer of security and flexibility, allowing you to safely take advantage of GitHub Copilot CLI's agent capabilities.

### Tips for effective use of Copilot CLI

* Use **interactive mode (`copilot`)** for exploratory tasks.
* Use **one-shot mode (`copilot -p`)** for quick answers.
* **Natural language input works**—you don’t always need slash commands.
* Always review commands before execution.
* Combine Copilot CLI with GitHub CLI (`gh`) for repository and issue management.
* Use **slash commands** when you want structured actions or feedback.
