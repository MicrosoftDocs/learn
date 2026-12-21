So far, you've seen two approaches to support CI/CD for your cloud-native app. You manually deployed the app to AKS, and you used GitHub Actions to build and deploy the app. Microsoft supports a third approach, Azure Pipelines. Both the automated approaches are valid; you choose the one that best fits your needs.

## How are GitHub actions and Azure Pipelines different?

Let's start by looking at how these two approaches are the same. GitHub Actions and Azure Pipelines are both CI/CD tools. They both support:

- Building and deploying your app.
- YAML files to define the steps to build and deploy your app.
- Triggers to start the build and deploy process.
- Monitoring the build and deploy process.
- Rolling back a deployment.

The different levels of support for features are where the two approaches vary. Let's look at these differences.

|GitHub Actions  |Azure Pipelines  |
|---------|---------|
|Standard GitHub-hosted runners are free for public repositories     |  Free for open source projects       |
|Eligible runner usage in private repositories is covered up to the plan's shared monthly dollar-based compute allowance. See [plan-specific included usage](https://docs.github.com/billing/concepts/product-billing/github-actions#included-compute-usage-and-storage).     | Free for up to **1800** minutes per month for private repositories        |
|Limited to **20** concurrent jobs     | Limited to **10** concurrent jobs        |

After the included compute allowance is exhausted, additional billable GitHub Actions usage incurs charges at the applicable rates, subject to the account's payment settings and configured budgets. Payment restrictions or a budget configured to stop usage can block additional billable runs.

Azure Pipelines has an advantage over GitHub Actions as it supports many different source repositories. Azure Pipelines supports GitHub, GitHub Enterprise Server, Bitbucket Cloud, Azure Repos Git and TFVC, Subversion, and External Git. GitHub Actions only support GitHub.

For more complex CI/CD workflows, Azure Pipelines supports multiple stages, jobs, and steps. GitHub Actions also supports multiple jobs with multiple steps. Jobs can run in parallel or sequentially through dependencies, and matrix jobs can test different configurations. Both approaches support automated testing as part of your build and deployment workflows.

> [!NOTE]
> When you create a new project in DevOps the free Azure Pipeline minutes might not be available. To request a free parallelism grant, fill out the [parallelism request form](https://aka.ms/azpipelines-parallelism-request). You'll need to do that before completing the next exercise.

## Disable your GitHub Actions workflow

After reviewing the differences, you decide to change your app to use Azure Pipelines.

1. Go to your forked repository on the **:::no-loc text="Actions":::** tab.
1. Select the **:::no-loc text="Build and deploy an app to AKS":::** workflow.
1. Select the more options menu in the top right.

    :::image type="content" source="../media/5-disable-workflow.png" alt-text="Screenshot showing the Disabled workflow menu option for a GitHub Actions workflow.":::

1. Select **Disable workflow**.

You've disabled the GitHub Action workflow. You'll now create an Azure Pipeline to build and deploy your app.
