Choosing a configuration management tool requires checking both its capabilities and its support lifecycle. Historical **DSC for Linux** instructions don't describe a currently supported **Azure Automation** deployment.

## Understand the retirement boundaries

- Support for Linux machines in **Azure Automation DSC** and the **DSC extension for Linux** retired on September 30, 2023.
- The legacy **PowerShell DSC for Linux** project is no longer supported and was archived on September 12, 2024.
- **Azure Automation State Configuration** will retire on September 30, 2027.

Don't onboard Linux machines to Azure Automation State Configuration or use its historical distribution list as a current support matrix.

For the lifecycle details, see [DSC for Linux resources](/powershell/dsc/reference/resources/linux/?view=dsc-1.1&preserve-view=true) and [Azure Automation State Configuration overview](/azure/automation/automation-dsc-overview).

## Consider Azure Machine Configuration

**Azure Machine Configuration** audits or configures operating system and application settings for machines in Azure and hybrid environments. For hybrid servers, it integrates with **Azure Arc**. Azure Policy can orchestrate configuration assignments at scale.

Consider this service when you need Azure-based configuration governance and compliance reporting. Before designing a deployment, review its current supported operating systems, agent requirements, and configuration capabilities.

Start with [Azure Machine Configuration overview](/azure/governance/machine-configuration/overview). Microsoft recommends transitioning from Azure Automation State Configuration to this service before the Automation service's retirement.

## Distinguish modern Microsoft DSC

**Microsoft DSC** provides a cross-platform command-line configuration platform for Linux, macOS, and Windows. It uses JSON or YAML configuration documents and doesn't include an LCM service.

Consider this platform when evaluating declarative configuration tools and resources for your environment. Invoking a configuration command isn't the same as deploying a continuously running configuration management service: plan how configuration evaluation and remediation occur.

The Linux DSC resource documentation also points to updated resources in the **nxtools** module. Resource availability doesn't make the old Azure Automation Linux onboarding workflow supported again. Validate resource compatibility with your chosen tool and operating system rather than assuming a drop-in replacement for legacy `nx` resources.

See [Microsoft DSC overview](/powershell/dsc/overview?view=dsc-3.0&preserve-view=true) for the current configuration model.

## Plan the transition

Before replacing a retired Linux configuration workflow, consider the following actions:

1. Create an inventory of the settings and resource behaviors your existing configurations manage.
2. Select a configuration platform that fits your Azure, hybrid, or local management requirements.
3. Check current operating system support, resource compatibility, and prerequisites for that platform.
4. Run tests with equivalent configuration behavior and reporting in a nonproduction environment before planning a production rollout.

These items are planning considerations, not a command-by-command migration procedure. Don't assume that legacy PowerShell configurations, compiled MOF files, or Automation node registrations transfer unchanged to another platform.
