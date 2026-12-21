This module describes **Windows PowerShell Desired State Configuration (DSC)** and its components for implementation with **Azure Automation**. Learn to manage configuration drift, create DSC configurations, evaluate current **Linux** configuration options, and plan for hybrid management scenarios.

> [!IMPORTANT]
> Azure Automation State Configuration will retire on September 30, 2027. Plan to transition to [Azure Machine Configuration](/azure/governance/machine-configuration/overview) before that date. Support for Linux machines in Azure Automation DSC already retired on September 30, 2023. Don't use the retired Linux onboarding workflow for new deployments.

## Module overview

**Desired State Configuration (DSC)** is a configuration management approach that ensures your infrastructure remains in a specified state and doesn't deviate over time. **DSC** helps prevent configuration drift, maintain compliance, and enforce security standards across your environment.

This module covers **Windows PowerShell DSC** fundamentals, **Azure Automation State Configuration**, and creating DSC configuration files. Its PowerShell scripts, **Local Configuration Manager (LCM)**, and push and pull deployment modes use the Windows PowerShell DSC model. You'll also distinguish this model from modern **Microsoft DSC** and evaluate alternatives to the retired Linux integration.

## Learning objectives

After completing this module, you'll be able to:

- **Understand configuration drift:** Identify how and why infrastructure configurations change over time and the security implications.
- **Describe Windows PowerShell DSC:** Explain how configurations, resources, and the LCM help maintain desired states.
- **Describe Azure Automation State Configuration:** Explain its built-in pull server and centralized configuration management capabilities, and identify its retirement timeline.
- **Create DSC configuration files:** Write **PowerShell** scripts with configuration blocks, nodes, and resources.
- **Evaluate Linux configuration options:** Recognize the retirement of legacy DSC for Linux and distinguish **Azure Machine Configuration** from modern **Microsoft DSC**.
- **Plan for hybrid management:** Identify configuration management considerations for **Azure** and on-premises machines.

## Prerequisites

- Understanding of **Azure Automation** and automation accounts.
- Basic knowledge of **PowerShell** scripting.
- Familiarity with infrastructure as code concepts.
- Experience with **Azure** resources and virtual machines.
