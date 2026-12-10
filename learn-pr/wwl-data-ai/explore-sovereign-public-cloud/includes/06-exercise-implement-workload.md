::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=d45758d9-e02b-4e74-acb0-6554c2db73d6]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

**Workload type:** **Regulated case-management web workload** (Confidential data, EU residency requirement)

## Learning objectives

In this exercise, you’ll implement one workload in **Microsoft Sovereign Public Cloud** and:

- Apply data classification and sovereignty control decisions

- Deploy a simple workload architecture in Azure public cloud

- Enforce guardrails with policy

- Configure key controls (CMK; Managed HSM optional)

- Capture evidence for audit and compliance review

## Scenario

You’re implementing a case-management application for a regulated organization. Requirements:

- Data must remain in approved EU regions

- Confidential case records require stronger encryption controls

- Operational actions must be auditable

- Guardrails must be codified (not manual)

## Target architecture (single workload)

- Azure App Service (web/API tier)

- Azure SQL Database (case records)

- Azure Storage Account (attachments)

- Azure Key Vault (CMK)

- Azure Monitor + Activity Logs (audit trail)

- Azure Policy assignments (sovereignty guardrails)

This stays fully within **Sovereign Public Cloud**.

## Step 1: Classify data and define required controls

Create a short workload control sheet:

1. Classify data: **Confidential**

1. Map required controls:

    - Data residency: required

    - Data confidentiality: required (CMK)

    - Operator access/auditing: required

    - Policy/governance: required

    - Continuity: required (documented backup/recovery settings)

1. Record the explicit decision:
   **“Use Sovereign Public Cloud with guardrails and CMK; no model escalation required.”**

## Step 2: Select region and service set

1. Choose approved EU region(s) for the workload.

1. Confirm each planned service supports your required controls:

    - Azure SQL Database (CMK/TDE options)

    - Storage Account (CMK support)

    - App Service (residency + TLS controls)

1. Note any service gaps or exceptions before deployment.

## Step 3: Create the workload resource structure

In the Azure portal:

1. Create a dedicated resource group for the workload.

1. Apply naming tags (for example: Workload=CaseMgmt, DataClass=Confidential, Sovereignty=EU).

1. Create:

    - App Service Plan + Web App

    - Azure SQL logical server + database

    - Storage Account (Blob)

    - Key Vault (or Managed HSM path if mandated)

## Step 4: Configure key management and encryption

1. In Key Vault, create/import a key for workload encryption.

1. Configure **Storage Account** to use customer-managed key.

1. Configure **Azure SQL** encryption with customer-managed key (TDE protector path).

1. Verify services show CMK configuration state.

If your policy requires stronger key custody, use a Managed HSM-supported path per your standard.

## Step 5: Apply guardrails with Azure Policy

Assign policy controls at the resource group (or higher scope if available):

- **Allowed locations** (approved EU region list)

- **Require HTTPS** for web/storage endpoints

- **Restrict public network exposure** where required by your standard

- **Require/enforce encryption settings** (service-specific)

- **Tag compliance policies** (mandatory governance metadata)

Check compliance results and remediate noncompliant resources.

## Step 6: Configure access governance and auditing

1. Enable Microsoft Entra RBAC with least privilege.

1. Remove broad owner/contributor assignments for routine operations.

1. Enable diagnostic settings for:

    - Activity Logs

    - SQL auditing signals

    - Storage access logs (as applicable)

    - App Service diagnostic logs

1. Route logs to a Log Analytics workspace.

## Step 7: Configure operator transparency controls (where applicable)

1. Review whether your tenant/workload is eligible for Data Guardian scenarios.

1. If applicable, register/configure Data Guardian operational oversight path.

1. If not applicable, ensure equivalent operator-action traceability via logs and approval workflow records.

## Step 8: Build your evidence pack

Collect and store:

- Policy assignment and compliance screenshots/exports

- Region/location settings for each service

- CMK configuration evidence (SQL + Storage)

- RBAC role assignment report

- Audit/diagnostic log configuration evidence

- Any approved exceptions + rationale

This is your proof that controls are implemented and operating.

## Check your work

Your workload is complete when all are true:

- Resources deployed only in approved EU region(s)

- SQL and Storage are using CMK

- Policy assignments are active and compliant (or remediated)

- Access model is least-privilege and auditable

- Evidence pack is complete and review-ready

## Key documentation

- Implement workloads in Sovereign Public Cloud:
  [Implement workloads in Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/overview-implement-workloads)

- Controls and principles:
  [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Sovereign Landing Zone overview:
  [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- Implement controls in SLZ:
  [Implement controls and principles in Sovereign Landing Zone](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Sovereign Public Cloud capabilities:
  [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

- Data Guardian:
  [Data Guardian](/azure/azure-sovereign-clouds/public/data-guardian)

- External Key Management:
  [External key management](/azure/azure-sovereign-clouds/public/external-key-management)

## Key takeaway

For Sovereign Public Cloud, implementation success is not just deployment—it is **deployment + enforced guardrails + auditable evidence** for one clearly classified workload.

::: zone-end
