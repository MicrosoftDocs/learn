This module described **Windows PowerShell Desired State Configuration (DSC)** and its components for implementation with **Azure Automation**. You learned how to manage configuration drift, create DSC configurations, evaluate current **Linux** configuration options, and plan for hybrid management.

## Learning objectives summary

You learned how to:

- **Understand configuration drift:** Identify how infrastructure configurations change over time, the concept of snowflake configurations, and the security implications of configuration drift.
- **Describe Windows PowerShell DSC:** Explain how configurations, resources, and the **Local Configuration Manager (LCM)** work together to maintain desired states.
- **Describe Azure Automation State Configuration:** Explain its centralized **DSC pull server**, compilation, and monitoring capabilities while accounting for its September 30, 2027 retirement.
- **Create DSC configuration files:** Write **PowerShell** scripts with configuration blocks, node blocks, and resource blocks to define infrastructure state.
- **Evaluate Linux configuration options:** Recognize that Azure Automation Linux support retired on September 30, 2023, and distinguish **Azure Machine Configuration** from modern **Microsoft DSC**.
- **Plan for hybrid management:** Consider operating system support, resource compatibility, and management requirements when selecting a configuration approach for **Azure** and on-premises machines.

## Additional resources

- [Building a pipeline with DSC - Azure Pipelines](/azure/devops/pipelines/release/dsc-cicd).
- [Azure Automation State Configuration overview](/azure/automation/automation-dsc-overview).
- [Azure Machine Configuration overview](/azure/governance/machine-configuration/overview).
- [DSC for Linux resources and retirement guidance](/powershell/dsc/reference/resources/linux/?view=dsc-1.1&preserve-view=true).
- [Microsoft DSC overview](/powershell/dsc/overview?view=dsc-3.0&preserve-view=true).
