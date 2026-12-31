Start with the free tier to understand your organization's usage patterns. Azure DevOps Services has separate Microsoft-hosted and self-hosted parallel-job allocations:

- **Microsoft-hosted, private projects**: After you enable the free tier, your organization gets one parallel job with a 60-minute per-job limit and 1,800 minutes per month. To enable the grant, [set up billing by linking your organization to a valid Azure subscription](/azure/devops/organizations/billing/set-up-billing-for-your-organization-vs).
- **Self-hosted, private projects**: The free tier is granted automatically and includes one parallel job, plus one for each active Visual Studio Enterprise subscriber who is a member of the organization. Self-hosted jobs have no time limits.
- **Existing public projects**: These retain their current free parallelism grants until conversion to private. New public projects can no longer be created.

When queues become too long, consider purchasing additional parallel jobs of the required type. The first Microsoft-hosted purchase replaces the free slot's time limits with paid-tier limits; it doesn't add a second concurrent slot. To run two Microsoft-hosted jobs concurrently, purchase two parallel jobs. For current grants, limits, and purchasing guidance, see [Configure and pay for parallel jobs](/azure/devops/pipelines/licensing/concurrent-jobs).

## Estimation guidelines

**Quick estimate**: Plan for one parallel job per 4-5 users in your organization.

**Detailed analysis** - You may need more parallel jobs if you have:

- **Multiple teams**: Each team doing continuous integration may need dedicated capacity
- **Multiple branches**: Active branches with CI triggers require separate job slots
- **Multiple applications**: Simultaneous deployments across different applications
- **Complex workflows**: Pipelines with multiple stages running in parallel

## Checking your current usage

To view your parallel job limits and usage:

1. Navigate to **Organization settings** > **Pipelines** > **Parallel jobs**, or visit `https://dev.azure.com/{your_organization}/_settings/buildqueue?_a=concurrentJobs`.
2. Select **View in-progress jobs** to see active and queued jobs.

:::image type="content" source="../media/parallel-jobs-organization-settings-679bb5c6.png" alt-text="Screenshot of parallel jobs in organization settings.":::

## How parallel jobs are shared

**Organization-level resource**: Parallel jobs belong to your entire organization, not individual projects.

**Shared capacity**: Projects share the organization's allocation for the relevant hosting type. Microsoft-hosted and self-hosted capacity aren't interchangeable. For example:

- Organization has 2 Microsoft-hosted parallel jobs
- Project A starts 2 agent jobs on Microsoft-hosted agents (uses both slots)
- Project B's Microsoft-hosted job waits until one of Project A's jobs completes

**No partitioning**: Currently, you can't dedicate parallel jobs to specific projects or agent pools.
