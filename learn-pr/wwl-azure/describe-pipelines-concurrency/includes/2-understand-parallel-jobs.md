Parallel jobs represent the capacity for pipeline jobs that run on agents in Azure DevOps Services. Microsoft-hosted and self-hosted parallel jobs are separate allocations. If you have one Microsoft-hosted parallel job, only one job can run on a Microsoft-hosted agent at a time. Additional Microsoft-hosted jobs wait in a queue until capacity becomes available.

:::image type="content" source="../media/parallel-job-consumption-8af32918.png" alt-text="Screenshot of Parallel job consumption.":::

## How parallel jobs work

For agent-pool jobs in a pipeline:

- Each running job consumes one slot from the applicable Microsoft-hosted or self-hosted parallel-job allocation
- Jobs need an available agent of the selected type
- If no parallel jobs of that type are available, new jobs wait in queue
- Jobs release their slot when they complete

## Parallel job consumption example

Here's how parallel jobs work in an organization with one Microsoft-hosted parallel job. Both the build and the release deployment use Microsoft-hosted agents:

1. **Build starts**: FabrikamFiber CI Build 102 (main branch) begins - uses 1 parallel job
2. **Build completes, release triggered**: Build 102 finishes and triggers FabrikamFiber Release 11. Its deployment uses the available parallel job
3. **Build queued**: FabrikamFiber CI Build 101 (feature branch) waits because no parallel jobs available
4. **Waiting for approval**: Release 11 pauses for approval - releases parallel job, Build 101 starts
5. **Release approved**: Release 11 waits for Build 101 to finish before resuming

## Key concepts

**Pipeline jobs vs parallel jobs**:

- **Pipeline jobs**: Individual work units within your pipeline (build, test, deploy)
- **Parallel jobs**: Capacity to run agent-pool jobs simultaneously across your organization, with separate Microsoft-hosted and self-hosted allocations

**Jobs that don't use parallel jobs**:

- Server jobs (jobs without agents)
- Deployment group jobs
- Jobs waiting for manual approval
