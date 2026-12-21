Copilot in the cloud runs in a secure environment: a cloud sandbox by default, or GitHub Actions for some sessions. The customizations in this unit that use `copilot-setup-steps.yml` apply to sessions on GitHub Actions. With a few configuration steps, you can preseed the Actions environment to improve reliability and speed, extend the agent's capabilities with external tools through the Model Context Protocol (MCP), and apply best practices to test and validate the agent's output before merging.

By the end of this unit, you will be able to:

- Preinstall tools, dependencies, and secrets to customize the agent's development environment.
- Extend the agent's capabilities using the Model Context Protocol (MCP).
- Test and validate agent output effectively before merging changes.

## Preseeding the development environment

**Preinstall tools & dependencies with** **`copilot-setup-steps.yml`** 

Create `.github/workflows/copilot-setup-steps.yml` on your repository's default branch. The workflow must define a single job named `copilot-setup-steps`. Include any steps needed to install dependencies or set up tools.

**Example for TypeScript:**

```
name: "Copilot Setup Steps"

on:
  workflow_dispatch:
  push:
    paths:
      - .github/workflows/copilot-setup-steps.yml
  pull_request:
    paths:
      - .github/workflows/copilot-setup-steps.yml

jobs:
  copilot-setup-steps:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - name: Checkout code
        uses: actions/checkout@v6
      - name: Set up Node.js
        uses: actions/setup-node@v7
        with:
          node-version: "20"
          cache: "npm"
      - name: Install JavaScript dependencies
        run: npm ci
```

Allowed configuration keys for the `copilot-setup-steps` job: `steps, permissions, runs-on, services, snapshot, timeout-minutes` (≤ 59). Any `actions/checkout` fetch-depth is overridden to allow safe rollback. The setup workflow runs standalone (so you can validate it) and then automatically before the agent starts.

**Larger GitHub-hosted runners**

1. Add a larger GitHub-hosted runner.
2. In `copilot-setup-steps.yml`, set `runs-on` to the runner label or group (for example, `ubuntu-4-core`).

On GitHub Actions, the agent supports Ubuntu x64 and Windows 64-bit runners. You can use GitHub-hosted or self-hosted runners. macOS runners aren't supported.

**Git LFS**

If you use Git Large File Storage, enable it in setup steps:

```
jobs:
  copilot-setup-steps:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v6
        with:
          lfs: true
```

**Firewall customization** 

Default internet access is limited to reduce exfiltration risk. You can customize or disable the firewall per organizational policy if needed.

## Extend with the Model Context Protocol (MCP)

MCP is an open standard for connecting LLMs to tools and data. The agent can use **tools** provided by local or remote MCP servers to expand its capabilities.

> [!NOTE]
> Copilot in the cloud supports MCP tools only (not resources or prompts). Remote MCP servers that require OAuth aren't supported.

**Default MCP servers**

- **GitHub MCP Server:** Access issues, PRs, and GitHub data with a read-only token scoped to the current repo by default (you can customize the token).
- **Playwright MCP Server:** Read, interact with, and take screenshots of web pages accessible inside the agent's environment (localhost/127.0.0.1).

**Repository configuration** 

Admins can declare MCP servers via a JSON configuration in the repository. Copilot cloud agent can use configured MCP tools without asking for per-use approval, so allow only the tools the agent needs. Other tool requests may follow the session's autonomy and approval settings. See [Configure MCP servers for your repository](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/configure-mcp-servers).

**Best practices**

- Review third-party MCP servers for performance and output quality implications.
- Prefer read tools; if write tools exist, allow only what's necessary.
- Carefully validate the MCP configuration before saving.

## Testing & validating agent output

You remain accountable for quality and security:

- Run CI (tests, linters, scanning) on every agent PR; these checks won't run until you click Approve and run workflows.
- Manually inspect high-impact or sensitive areas.
- Ask the agent to generate tests (e.g., "Add Jest unit tests for all functions in `src/utils/` following repo style"). Copilot in the cloud consumes AI credits for model interactions. For sessions that run on GitHub Actions, the build and test environment uses GitHub Actions compute; cloud sandbox sessions use a separate environment.
- Enforce rulesets so agent PRs must pass tests + scanning + linting before merge.
- Label agent PRs (e.g., `agent-refactor, agent-tests`) to monitor, triage, and revert if needed.
- Iterate instructions in .github/copilot-instructions.md when you see repeated mistakes.
- Revert quickly if needed and request new changes from the agent.

**Managing AI credit usage for validation**

Manage AI credit usage when you use the agent for validation tasks. More capable models consume more AI credits.

With configuration, extensions, and validation practices in place, the final step is to use the agent responsibly scoping tasks well, safeguarding environments, and continuously reviewing outcomes.