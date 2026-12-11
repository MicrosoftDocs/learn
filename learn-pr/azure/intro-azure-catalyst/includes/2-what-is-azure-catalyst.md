Azure Catalyst is an Azure service that helps you decide on, plan, and execute a migration to Azure. It brings discovery, assessment, and migration capabilities into a central hub so you can understand your existing environment before choosing a migration path.

The service supports migration scenarios involving servers, databases, web applications, virtual desktops, and large-scale offline data transfer through Azure Data Box. The discovery and migration methods available to you depend on the workload, source environment, and target service. Don't assume that every capability applies to every workload.

## Understand the name

Azure Catalyst is the new name for Azure Migrate. This change reflects an evolution toward intelligent, agent-powered modernization across infrastructure, applications, and data. Existing migration projects and workflows continue to work.

You might still encounter Azure Migrate in documentation URLs, built-in role names, or older guidance. These references don't necessarily describe a different service. Check the documentation version and supported scenario when following instructions.

> [!NOTE]
> Azure Migrate Classic is a separate documentation view with differences in application and cross-workload experiences. This module focuses on the current Azure Catalyst experience.

## Connect technical and business decisions

For the ordering application in the opening scenario, the migration team needs answers to different questions:

| Question | Relevant capability |
| --- | --- |
| What servers and workloads do we have? | Discovery and inventory |
| What might moving to Azure cost compared with staying on-premises? | Business cases |
| Which Azure targets are suitable, and what needs to change? | Readiness assessments and sizing recommendations |
| Which components communicate and need coordinated planning? | Dependency analysis |
| How do we move supported workloads and track progress? | Migration tools and execution workflows |

These capabilities support decisions rather than replace them. Application owners still validate business requirements, architects review target designs, and migration teams test and approve changes.

## Distinguish migration from modernization

Migration moves a workload to a new environment. For example, rehosting moves an existing application in a VM onto Azure VMs.

Modernization changes how a workload uses the platform. For example, a team might evaluate moving a web application to Azure App Service instead of continuing to manage its underlying servers.

Azure Catalyst helps you evaluate supported target options. A suitable target depends on compatibility, performance needs, operational responsibilities, and the amount of application change you can accept. Every workload requires thoughtful analysis before a decision is made on Migration or Modernization.

Learn more in the [Azure Catalyst overview](/azure/migrate/migrate-services-overview) and [what's new in Azure Catalyst](/azure/migrate/whats-new).
