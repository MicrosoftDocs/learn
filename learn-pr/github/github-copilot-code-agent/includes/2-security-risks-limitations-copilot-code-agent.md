GitHub designed Copilot in the cloud from the ground up with security and governance in mind. While it unlocks new ways of delegating work to an autonomous agent, it operates inside your organization's existing guardrails and adds its own protections. This unit explains how the agent enforces your security policies, highlights the risks and mitigations you should be aware of, and sets expectations about its current limitations.

By the end of this unit, you will be able to:

- Describe the security model and built-in protections of Copilot in the cloud.
- Identify the main risks associated with using the agent and the mitigations GitHub applies.
- Recognize the known limitations of the agent's workflow and compatibility to plan your usage accordingly.

### Security model and built-in protections

Security is foundational to Copilot in the cloud. It respects your existing controls and applies its own guardrails to keep your workflows safe:

- **Subject to governance** - Organization and enterprise settings govern availability; all your security policies continue to apply to the agent.
- **Restricted environment** - Sessions can run in a cloud sandbox or a GitHub Actions environment. A firewall restricts internet access within the agent's environment; administrators can configure its rules.
- **Branch limits** - It can only push to a single branch. When you mention @copilot on an existing pull request, it pushes to that pull request's branch. In other cases, it creates a new `copilot/` branch and pushes only to that branch. All branch protections and required checks still apply.
- **Permission-aware** - The agent makes changes only for users with write permission, and it ignores comments from others. If you don't have write access to a repository, your Copilot use in that repository is read-only.
- **Outside-collaborator rules** - By default, draft PRs from the agent require approval by a user with write permission before Actions run. Administrators can change this setting. The person who requested the PR can't approve it.
- **Compliance and attribution** - When you assign an issue to Copilot or ask it to change a pull request, the resulting Copilot commits list you as a coauthor. A shared Copilot automation belongs to the repository. GitHub attributes its actions to Copilot, not to an individual user. Existing "required approvals" rules remain intact.

### Risks and mitigations

Although GitHub built Copilot in the cloud with security in mind, there are still risks you should plan for. GitHub applies mitigations to reduce them:

- **Risk: Agent pushes code**

  **Mitigations:** Only users with write access can trigger agent work. The agent can push only to a single branch: the branch of an existing pull request where someone mentions @copilot, or a new `copilot/` branch. The agent's credentials allow simple push only (no direct `git push`). By default, GitHub Actions workflows require a write-permission user to select **Approve and run workflows**, but administrators can allow workflows to run without human intervention. Disabling approval can let unreviewed code gain repository write access or access GitHub Actions secrets. Review workflow permissions and secrets exposure before changing this setting. The requestor can't approve the agent's PR, maintaining required approvals.

- **Risk: Access to sensitive information**

  **Mitigation:** The agent's internet access is firewall-restricted by default; you can customize or disable the firewall per policy.

- **Risk: Prompt injection**

  **Mitigation:** Hidden characters (such as HTML comments) are filtered before passing user input to the agent. This reduces the chance of hidden harmful instructions in comments or issues.

These controls give you a secure baseline for using the agent, but you should still review outputs carefully just as you would code written by any team member.

### Known limitations

**Workflow limitations**

- On GitHub Actions, can only make changes in the repository that you specify when you start the task. A session in a cloud sandbox can work across multiple repositories in one organization. Some entry points let you choose a target repository different from the repository that contains the issue.
- Context scope is limited to the assigned repository by default (can be broadened via MCP).
- Works on one branch at a time and can open one pull request per task.
- Can work on an existing pull request when someone with write access mentions @copilot in a comment.

**Compatibility limitations**

- Copilot can sign commits, but it might not satisfy other rules that restrict commit metadata. Check your repository's signing requirements before merging.
- On GitHub Actions, runs on Ubuntu x64 or Windows 64-bit runners. You can use GitHub-hosted or self-hosted runners. macOS runners aren't supported.
- Not available for personal repositories owned by managed user accounts (runners unavailable).
- The "Suggestions matching public code" policy isn't enforced by the agent; references may not be provided.
- Works only with GitHub-hosted repositories.
- Model selection is available from supported entry points. Where a model picker isn't available, Copilot uses Auto.

With guardrails and boundaries clear, you're ready to start delegating work, follow progress, and iterate on results using your standard PR workflow.