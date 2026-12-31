Azure Pipelines provides a predefined agent pool named **Azure Pipelines** with Microsoft-hosted agents. This pool offers an easy way to run jobs without configuring build infrastructure.

## Available virtual machine images

The following virtual machine images are available, shown with the labels you use for the `vmImage` property in a YAML pipeline:

- Windows Server 2025 with Visual Studio 2026 (`windows-latest`)
- Windows Server 2022 with Visual Studio 2022 (`windows-2022`)
- Ubuntu 26.04 (`ubuntu-26.04`)
- Ubuntu 24.04 (`ubuntu-latest`)
- macOS 26 Tahoe (`macOS-latest`)
- macOS 15 Sequoia (`macOS-15`)

If you don't specify an image in a YAML pipeline, Azure Pipelines uses `ubuntu-latest`. Labels that end in `-latest` move to newer operating system versions over time, so use a versioned label when your build depends on a specific version.

## Default permissions

By default, all contributors in a project are members of the User role on each hosted pool. This allows every contributor to create and run build and release pipelines using Microsoft-hosted pools.

## Usage

These pools are designed to run jobs efficiently. Learn about [specifying pools for jobs](/azure/devops/pipelines/process/phases) to get started.

> [!NOTE]
> See [Microsoft-hosted agents](/azure/devops/pipelines/agents/hosted) for the most up-to-date list of agent pool images and the complete list of software installed on each machine.
