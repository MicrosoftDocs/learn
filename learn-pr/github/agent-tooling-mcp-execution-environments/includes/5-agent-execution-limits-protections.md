Agents can take actions in repositories, but those actions run within platform limits and protections. On GitHub, Copilot in the cloud works in a cloud sandbox by default, creates changes on a branch, and prepares those changes for review.

When you assign an issue to Copilot, it opens a pull request. When you start a session with a prompt, Copilot opens a pull request after you ask for one.

In this unit, you'll learn:

- What limits are placed on agent actions
- How branch and repository restrictions protect codebases
- How workflow and environment controls affect agent-driven changes
- How human review remains part of the process

## Repository and branch limits

Copilot makes its changes on a separate branch, not directly on the default branch, such as `main`. This ensures that all modifications are isolated before review.

## Pull request control

When Copilot in the cloud finishes its work, it prepares the changes for review. Depending on how you start the task, it might also open a pull request automatically. For example, assigning an issue to Copilot automatically opens a draft pull request when work begins.

You decide whether to:

- Review the generated changes
- Ask Copilot to create a pull request in an interactive session
- Request updates or discard the work

A Copilot automation runs when a trigger you choose occurs. It can open or merge pull requests only if you allow those tools.

To keep the final decision in human control, require reviews in your repository rules.

## Workflow controls

On GitHub Actions, the agent runs in a workflow job.

Repository and organization settings can control:

- Which workflows are allowed
- What actions can run
- What the GITHUB_TOKEN is permitted to do

These controls limit what the agent can execute through workflows.

Execution safeguards and resilience patterns.

In addition to platform-level limits, agent-driven workflows should include safeguards to handle failures, prevent repeated errors, and ensure accountability.

## Error handling

Workflows should explicitly handle failures during agent execution.

This can include:

- Failing fast when a step runs into errors
- Logging meaningful error messages
- Preventing partial or inconsistent changes

Example:

    ```
    - run: | 
            npx @github/copilot-cli -p "Run task" 
    continue-on-error: false
    ```

This ensures that errors stop execution instead of silently continuing.

## Retries

Retries help handle temporary failures such as network issues or transient errors.

You can implement retries by:

- Rerunning failed steps
- Using retry logic in scripts
- Structuring workflows to allow safe re-execution

Example pattern:

    ```
    - name: Run agent task with retry 
    run: | 
            for i in 1 2 3; 
                do npx @github/copilot-cli -p "Run task" && break 
                sleep 5 
            done
    ```

This allows the workflow to recover from temporary issues without manual intervention.

## Rollbacks

If an agent produces incorrect or unsafe changes, rollback mechanisms ensure those changes don't affect the main codebase.

Rollback is naturally supported through:

- Branch-based isolation
- Pull request review before merge

Extra rollback strategies include:

- Closing or discarding the pull request
- Reverting commits if changes are merged

## Escalation paths

When an agent can't complete a task or encounters uncertainty, escalation ensures a human can step in.

This can be implemented by:

- Requiring pull request review
- Assigning reviewers automatically
- Using workflow steps to notify maintainers

Escalation ensures that critical decisions are always handled by humans.

## Traceability and accountability

All agent actions should be traceable and auditable.

GitHub provides this through:

- Workflow logs
- Commit history
- Pull request discussions

To improve traceability:

- Use clear commit messages
- Keep changes scoped to a branch
- Review all actions through pull requests

This ensures that every agent action can be inspected, understood, and attributed.

These safeguards we discussed ensuring that agent execution is:

- Resilient: can handle failures and retries
- Controlled:  prevents unsafe changes
- Auditable: all actions are visible and traceable
- Human-governed: escalation ensures oversight

## Environment protections

If agent-generated changes are used in deployments, environments provide extra safeguards.

Environments can:

- Require approvals before jobs continue
- Restrict access to secrets
- Control deployment targets

This ensures that sensitive operations aren't executed automatically.

## Session visibility

Agent execution is visible while it runs.

You can:

- Monitor progress through logs
- Inspect the agent’s actions
- Provide follow-up prompts to adjust behavior

This visibility allows you to stay in control throughout the process.

## Trigger behavior and workflow limits

Workflows triggered using the GITHUB_TOKEN have restrictions.

Most actions performed with this token don't trigger extra workflow runs, which helps prevent unintended loops or repeated execution.

Other authentication methods, such as GitHub App tokens or personal access tokens (PATs), can trigger extra workflow runs depending on configuration. While this enables more flexible automation patterns, it also requires careful design to avoid recursive executions or unintended automation loops.

## Enabling agent actions safely

Agents can perform actions such as:

- Creating branches
- Updating code
- Preparing changes for review
- Triggering workflows through repository events

These actions are controlled through:

- Branch-based isolation
- Workflow validation
- Pull request review
- Workflow permissions

By combining these controls, agent actions can be enabled without allowing unrestricted access to the repository or execution environment.

## Key takeaway

You control agent execution on GitHub through repository scope, branch isolation, workflow permissions, environment protections, and the tools you allow. If a change needs human review, require that review in your repository rules.