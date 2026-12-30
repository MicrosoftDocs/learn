In this unit, learn which identities an Azure Pipelines agent uses when it registers with an agent pool and when it runs a job, and how those identities control access to resources.

## Understand agent identities

When an Azure DevOps agent runs a job, the identity that the job uses depends on what it accesses. To access Azure DevOps resources, such as repositories, feeds, and work items, the agent uses a job access token that Azure Pipelines generates for each job. The token's permissions come from the job authorization scope and from the permissions of the project or collection build service identity. To run tasks that use Windows authentication to access an external service, the agent must run under an account that has access to that service. In other words, these identities and their permissions define what a job can and can't do, effectively controlling resource access.

You can create a more secure pipeline by carefully managing the identities that your jobs use and their permissions. For example, you can limit the potential damage from a compromised agent by ensuring that the identities it uses only have the minimum necessary permissions.

## Importance of agent identities

In Azure DevOps, the identities that an agent uses are fundamental to the secure execution of tasks. Agents are the building blocks that carry out the work specified in your pipelines. They run the tasks defined in a job of your pipeline, and the job uses a job access token and, for some external services, the account that the agent runs under.

These identities are crucial for several reasons:

- **Security**: The job access token and its build service identity determine which Azure DevOps resources a job can access. For external services that use Windows authentication, the account that the agent runs under determines access.
- **Least privilege**: You can limit the potential damage from a compromised agent by reducing the permissions of the build service identity and the job authorization scope.

To register a self-hosted agent with an agent pool, you authenticate with a personal access token (PAT), device code flow, or a Microsoft Entra service principal. These credentials are used only during registration and aren't used when the agent runs jobs.

For more information about agent identities, see:

- [Azure Pipelines agents](/azure/devops/pipelines/agents/agents)
- [Microsoft-hosted agents](/azure/devops/pipelines/agents/hosted)
- [Create and manage agent pools](/azure/devops/pipelines/agents/pools-queues)
- [Access repositories, artifacts, and other resources](/azure/devops/pipelines/process/access-tokens)
- [Use Microsoft Entra service principals and managed identities](/azure/devops/integrate/get-started/authentication/service-principal-managed-identity)
