Copilot acts as an autonomous teammate that works directly inside GitHub. When Copilot in the cloud is available in your repository, you can assign it tasks and monitor its progress in real time, and guide its work by leaving comments on its pull requests. This unit explains how to assign issues to Copilot using GitHub.com, GitHub Mobile, the API, or the CLI. It also shows you how to track the agent's work and iterate with it, and provides a troubleshooting playbook for common issues.

### By the end of this unit, you will be able to:

- Assign issues to Copilot using GitHub.com, GitHub Mobile, the API, or the CLI.
- Monitor Copilot's progress through pull request timelines and session logs.
- Iterate on Copilot's work by commenting on its pull requests.
- Understand the approval rules for agent-generated pull requests.
- Troubleshoot common problems when delegating tasks to Copilot.

### **Assigning issues to Copilot**

When you assign an issue to Copilot, the agent acknowledges it by adding an 👀 reaction to the issue. It then creates a dedicated `copilot/` branch, opens a draft pull request linked to the issue, and begins an agent session inside a GitHub Actions-powered environment. As it works, Copilot pushes commits to the branch and updates the pull request body with status messages. Once the task is complete, Copilot posts a "Copilot finished work" event and requests your review.

:::image type="content" source="../media/repository-navigation-issues.png" alt-text="Screenshot of a GitHub repository navigation bar with the Issues tab highlighted." lightbox="../media/repository-navigation-issues.png":::

On GitHub.com, you assign an issue to Copilot just like you would assign it to another user. Navigate to the repository's Issues tab, open the issue you want to delegate, and in the right sidebar under Assignees, select Copilot. Copilot receives the issue title, description, and any existing comments at the time of assignment. Later comments on the issue are not seen by the agent, so add new information as comments directly on the agent's pull request.

:::image type="content" source="../media/issue-assignees-copilot.png" alt-text="Screenshot of the Assignees picker on a GitHub issue, with Copilot in the list." lightbox="../media/issue-assignees-copilot.png":::

You can also assign issues to Copilot from the list of issues on a repository's Issues page, from GitHub Projects, or by using GitHub Mobile. For command-line workflows, you can use the GitHub CLI (`gh issue edit`) to add Copilot as an assignee.

## Assigning via the API

You can assign issues to Copilot programmatically through the GraphQL API or the REST API. This approach is useful for integrating Copilot into automated workflows. For more information, see [Using Copilot cloud agent via the API](https://docs.github.com/copilot/how-tos/use-copilot-agents/cloud-agent/use-cloud-agent-via-the-api).

To use the GraphQL API, first check that Copilot in the cloud is available by querying `suggestedActors` for the repository and verifying that `copilot-swe-agent` appears as a suggested actor. Next, fetch the repository ID. To create and assign a new issue, use the `createIssue` mutation, passing the repository ID and Copilot's bot ID. To assign an existing issue, fetch the issue ID and then use the `replaceActorsForAssignable` mutation to add Copilot as the assignee.

To use the REST API, add `copilot-swe-agent[bot]` as an assignee when you create an issue, update an issue, or add assignees to an existing issue.

### Availability check

```
query {
  repository(owner: "octo-org", name: "octo-repo") {
    suggestedActors(capabilities: [CAN_BE_ASSIGNED], first: 100) {
      nodes { login __typename ... on Bot { id } ... on User { id } }
    }
  }
}

```

### Get repository ID

```
query {
  repository(owner: "octo-org", name: "octo-repo") { id }
}

```

### Create and assign a new issue

```
mutation {
  createIssue(
    input: {
      repositoryId: "REPOSITORY_ID",
      title: "Implement comprehensive unit tests",
      body: "DETAILS",
      assigneeIds: ["BOT_ID"]
    }
  ) {
    issue { id title assignees(first: 10) { nodes { login } } }
  }
}
```

### Assign an existing issue

```
query {
  repository(owner: "monalisa", name: "octocat") {
    issue(number: 9000) { id title }
  }
}

mutation {
  replaceActorsForAssignable(
    input: { assignableId: "ISSUE_ID", actorIds: ["BOT_ID"] }
  ) {
    assignable {
      ... on Issue {
        id title
        assignees(first: 10) { nodes { login } }
      }
    }
  }
}

```

### Assign an existing issue with the REST API

```shell
gh api \
  --method POST \
  -H "Accept: application/vnd.github+json" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  /repos/OWNER/REPO/issues/ISSUE_NUMBER/assignees \
  --input - <<< '{
  "assignees": ["copilot-swe-agent[bot]"]
}'
```

### Tracking Copilot's progress

After you assign an issue to GitHub Copilot, the agent provides visible signals so you can follow its work from start to finish.

- **Immediate confirmation.** Shortly after you assign an issue, Copilot adds an 👀 reaction to the issue.
  
  :::image type="content" source="../media/issue-description-sub-issue.png" alt-text="Screenshot of a GitHub issue description showing steps to reproduce and the option to create a sub-issue." lightbox="../media/issue-description-sub-issue.png":::

- **Draft pull request creation.** Within a few seconds, Copilot opens a draft pull request linked to the original issue. A new event appears in the issue's timeline showing the pull request.

  :::image type="content" source="../media/issue-comment-copilot-mention.png" alt-text="Screenshot of an issue timeline entry that says Copilot linked a pull request that will close this issue." lightbox="../media/issue-comment-copilot-mention.png":::

- **Active agent session.** Copilot starts an agent session to work on your issue. An event in the pull request timeline shows that Copilot started work. In some pull request views, the event reads **started a Copilot session**. As it runs, Copilot updates the pull request body with regular status messages and pushes commits to the dedicated branch.

  :::image type="content" source="../media/issue-timeline-copilot-started-work.png" alt-text="Screenshot of the activity of a pull request, with the event that shows Copilot started a session highlighted." lightbox="../media/issue-timeline-copilot-started-work.png":::

- **Live session logs.** All your sessions-past and present-are visible from the Agents page. Click View session on the pull request to open the live session log viewer and watch Copilot's actions in real time. If you need to stop Copilot, click Stop session in the viewer. 

- **Completion and review.** When Copilot finishes its work, the agent session ends automatically. A **"Copilot finished work"** event appears in the pull request timeline, and Copilot requests a review from you, triggering a notification.

  :::image type="content" source="../media/issue-timeline-copilot-finished-work.png" alt-text="Screenshot of a GitHub pull request timeline where Copilot finished work on behalf of a user after requesting a review." lightbox="../media/issue-timeline-copilot-finished-work.png":::

### Iterating with Copilot

You guide Copilot's work the same way you would guide a human contributor-through comments and reviews. Mention @copilot in a pull request comment to request changes. Only comments from users with write permission to the repository are processed. Copilot posts an 👀 reaction to your comment to confirm that it has received the request, then adds "Copilot started work" to the pull request timeline as it resumes. This allows you to iterate on Copilot's work without leaving your normal review workflow.

### Approvals and workflows

Pull requests that Copilot opens after you assign an issue start as drafts, and a human must review and merge them. By default, GitHub Actions workflows triggered by an agent's pull request don't run automatically. A user with write permission must select **Approve and run workflows** in the merge box. Optionally, you can configure Copilot in the cloud to let workflows run without human intervention. Disabling approval can let unreviewed code gain repository write access or access GitHub Actions secrets, so review workflow permissions and secrets exposure before changing this setting. The person who asked Copilot to create the pull request can't approve it. If your repository requires approvals, another reviewer must approve the pull request before merge. A Copilot automation runs Copilot on a trigger with the tools you allow. With the right tools, it can mark a pull request as ready for review or merge it, subject to repository rules.

### Troubleshooting Copilot in the cloud

- **Copilot not in "Assignees" list**

  Confirm that your Copilot plan supports the feature and that it isn't disabled by organization or repository policy. Check [Copilot plans](https://docs.github.com/en/copilot/get-started/plans) and your Copilot feature settings.

- **Enterprise Managed User (EMU) personal repositories** 
  
  Agent not available; use organization-owned repositories.
 

- **"Cannot create a pull request" from Chat** 
  
  Make sure that Copilot in the cloud is available. In your IDE, mention @github in your prompt. In Copilot in GitHub, you don't need to mention @github.
 

- **Assigned an issue but nothing happened** 
  
  Refresh; look for the **👀** reaction, then a draft PR.

- **PR created but no progress** 
  
  Check PR timeline for "Copilot started work"; open View session logs.

- **Agent not responding to PR comment** 
  
  Confirm you have write access and mentioned @copilot on the agent's PR.

- **Appears stuck** 
  
  It may recover. A session on GitHub Actions has a maximum execution time of 59 minutes. A cloud sandbox session has no one-hour limit. Retry by unassigning/reassigning the issue or reposting the comment.

- **Actions aren't running** 
  
  Click Approve and run workflows in the merge box.

- **Pushes don't pass CI** 
  
  Provide clear repo-level guidance via .github/copilot-instructions.md so the agent can self-validate with tests/linters.

- **Firewall warnings** 
  
  The Internet is restricted by default; warnings list the blocked address and command. Adjust per [Customizing or disabling the firewall for GitHub Copilot](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-the-firewall).

- **Images not picked up** 
  
  Max image size is 3.00 MiB; larger images are removed.

With a reliable assign-track-iterate loop in place, you can boost consistency and speed by customizing the agent's environment, extending it with MCP tools, and enforcing robust validation before merge.
