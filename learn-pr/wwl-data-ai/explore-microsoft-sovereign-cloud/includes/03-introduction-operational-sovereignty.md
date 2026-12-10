::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=c9b0dae9-7f64-4d62-82c0-bf4c7cafdab0]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

A support engineer needs urgent access to a regulated application. Who can approve that access, which jurisdiction's oversight rules apply, and what record will show what happened? Stating a sovereignty goal is easier than answering these questions for a running workload.

Too few operational controls create compliance risk; restricting everything adds cost, complexity, and delivery delays. A workload-level decision workflow helps you find the minimum sufficient controls, map them to Microsoft Sovereign Cloud capabilities, and establish who implements them and retains the evidence: Microsoft, your organization, or a partner.

## What operational sovereignty means

Operational sovereignty is the ability to control, govern, and verify **how operations are performed** on your workloads. It covers who can access systems, under what approvals, in which jurisdiction, and with what evidence.

Data residency answers where data is stored. Operational sovereignty adds another set of questions: how are administrative actions authorized, executed, monitored, and audited? The answers need to hold during routine operations and incident response.

## Translate obligations into operational controls

Use the following workflow for each application. Work from the obligations to the controls, rather than choosing a tool or deployment model first.

### 1. Classify the workload's sovereignty needs

Begin with the workload's data sensitivity, regulatory exposure, and business or mission criticality. Identify its continuity requirements and any jurisdictional constraints on operations. Also establish how much provider-operated administrative access the organization can accept.

The Cloud Adoption Framework (CAF) sovereignty executive strategy and decision tree provide a starting point for this classification. The decision tree connects those requirements to the choice of public, private, or national partner models.

:::image type="content" source="../media/sovereignty-decision-tree.png" alt-text="Diagram of the Cloud Adoption Framework decision tree for sovereignty requirements and connected or disconnected deployment options." lightbox="../media/sovereignty-decision-tree.png":::

### 2. Translate requirements into operational control statements

Next, replace broad goals such as "maintain control of operations" with statements that a team can implement and test. For example:

- Privileged access must be just-in-time, approved, and time-bound.
- Administrative actions must be recorded in tamper-evident logs.
- Operations on in-scope systems must follow jurisdiction-specific oversight rules.
- Incident support must preserve governance controls under emergency conditions.

Use the Sovereign Public Cloud controls-and-principles guidance to connect these statements to the relevant platform capabilities.

### 3. Select a baseline model and guardrails

Once the control statements are clear, evaluate Sovereign Public Cloud as the baseline. Policy-as-code guardrails and Sovereign Landing Zone (SLZ) patterns help apply requirements consistently, while a management-group structure supports centralized policy enforcement.

The Sovereign Landing Zone overview and implementation guidance describe how to put that baseline in place.

### 4. Escalate controls only when required

Compare the baseline with the control statements. Where a requirement remains unmet, evaluate additional capabilities rather than changing the whole operating model immediately.

For example, Data Guardian scenarios can address enhanced operational oversight needs. Stronger key sovereignty requirements might call for Managed HSM or, when mandated, external key management. Consult the guidance for those capabilities alongside the CAF decision tree.

If the resulting controls still can't meet mandatory obligations, evaluate Sovereign Private Cloud or a National Partner Cloud. The requirement for operational ownership and jurisdiction should drive that escalation.

### 5. Define evidence before production

A configured control isn't enough if you can't demonstrate that it works. Before production, agree on the evidence required to prove compliance:

- Logs, immutable records, approval records, and access traces.
- A schedule for control testing and a process for handling exceptions.
- An evidence pack that meets auditor and regulator needs.

Defining these outputs early makes operational sovereignty measurable and gives the team a way to verify its design.

## Make operational responsibilities explicit

The workflow brings together policy and residency controls, SLZ architecture and policy enforcement, operational transparency, and key sovereignty options. Those capabilities provide the building blocks, but the operating model must also make responsibility clear.

- **Microsoft** provides platform capabilities, control primitives, and transparency mechanisms.
- **Your organization** configures controls, governs approvals, runs incident processes, and retains evidence.
- **A partner**, if used, carries out the local operating model and jurisdiction-specific governance controls.

As requirements for operational independence increase, more responsibility shifts to the customer or partner. Account for that responsibility when comparing deployment models.

## Apply the workflow to a regulated application

A regulated case-management application needs strong operator governance and auditability. The team starts by mapping those obligations to approval, access, logging, and evidence requirements.

If Sovereign Public Cloud can meet the requirements, the team can use SLZ policy guardrails and privileged access governance as its baseline. It then adds tamper-evident operational logging and explicit approval workflows, and evaluates whether a stronger key model is mandated.

Before production, the team assembles an evidence pack and validates it through an audit simulation. Only if the controls still fail mandatory requirements does it escalate the deployment model.

This sequence keeps operational sovereignty grounded in decisions the team can explain and prove: classify the obligation, implement the necessary controls, assign responsibility, and retain evidence.

::: zone-end
