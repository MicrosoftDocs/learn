Azure DevOps provides capabilities including source control, planning, builds, releases, and testing. Azure DevOps public projects are retired for new use: you can no longer create a public project or change a private project to public. Azure DevOps private projects remain supported. For public, open-source collaboration, Microsoft recommends GitHub.

## Public vs private projects

**Existing public projects**, until conversion to private, allow anonymous users to:

- View source code, commits, branches, and pull requests
- Browse work items and project dashboards
- Access project wikis
- Search code and work items (read-only access)

**Private projects** require:

- User authentication and project access permissions
- Signed-in users to access any services

## Open-source benefits

Repository visibility and Azure DevOps project visibility are different concepts. A public GitHub repository doesn't make an Azure DevOps project public or automatically entitle it to free public-project parallel jobs. Teams that need public collaboration should use [Microsoft's guidance for migrating public projects to GitHub](/azure/devops/organizations/projects/migrate-public-project).

For teams with an existing Azure DevOps public project, consider how conversion affects an open-source library:

- **Before conversion**: Community members can view public build results and follow public links without signing in.
- **After conversion**: Project resources require authentication and appropriate permissions. Public links prompt users to sign in, and build badges no longer render for anonymous users.

Plan for the documented retirement milestones:

- **February 2027**: Public projects can no longer create new code repositories, create a project wiki, or publish code as a new wiki.
- **Starting March 2027**: Public projects with no activity for 60 consecutive days automatically become private.

These milestones don't specify one conversion date for every existing public project. Review public links, badges, package access, integrations, and pipeline capacity before conversion. For details, see [Public projects retirement](/azure/devops/organizations/projects/public-projects-retirement).

## Parallel-job grants and capacity

Existing public projects retain their current free parallelism grants until conversion to private. Don't assume that public repository visibility guarantees a new grant or ten Microsoft-hosted parallel jobs. Unlimited monthly minutes also don't mean that an individual job can run without a time limit.

For private projects:

- **Microsoft-hosted**: Enable the free tier by linking the organization to a valid Azure subscription. The free allocation is one parallel job, up to 60 minutes per job and 1,800 minutes per month.
- **Self-hosted**: The separate free allocation is granted automatically. It includes one parallel job plus one for each active Visual Studio Enterprise subscriber who is a member of the organization.

After conversion, the private-project limits or purchased capacity apply. Check your organization's grants and the current [parallel-job licensing guidance](/azure/devops/pipelines/licensing/concurrent-jobs) when planning capacity.

## Common questions

**User limits**: Azure Pipelines has no per-user charges. Unlimited users can create builds and releases with basic or stakeholder access.

**Pipeline limits**: Create unlimited build and release pipelines at no cost. Register unlimited self-hosted agents for free. Registering more agents doesn't increase licensed parallel-job capacity.

**Visual Studio Enterprise**: Each active subscriber who is a member of the organization adds one self-hosted parallel job to its private-project free allocation.

**Pricing**: For current pricing and detailed comparisons, visit [Azure DevOps Services Pricing](https://azure.microsoft.com/pricing/details/devops/azure-devops-services/).
