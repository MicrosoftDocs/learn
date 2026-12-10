::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b638c89d-c214-476b-9ad0-c000da339964]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this exercise, you’ll be able to:

- Produce an end-to-end portability plan for a regulated workload

- Define target states and constraints across sovereign deployment models

- Set migration triggers and risk thresholds for transition decisions

- Specify evidence criteria to prove control integrity after migration

## Exercise scenario

You are planning portability for a **regulated case-management workload** that currently runs in Sovereign Public Cloud. The organization wants readiness to move selected components to Sovereign Private (connected/disconnected patterns) if risk conditions change.

## Step 1: Define workload scope and criticality

Document:

- Business function and user impact

- Data classification and regulatory obligations

- Tier/criticality rating

- Recovery requirements (service + control integrity)

Output: **Workload profile sheet**

## Step 2: Define target states

Create three target states:

- **State A (current):** Sovereign Public baseline

- **State B:** Sovereign Private connected pattern

- **State C:** Sovereign Private disconnected pattern (for strict continuity/isolation scenarios)

For each state, define expected controls across residency, confidentiality, operator oversight, governance, and continuity.

Output: **Target state matrix**

## Step 3: Capture constraints

List hard constraints by category:

- Legal/jurisdiction constraints

- Data movement/residency constraints

- Key/certificate custody constraints

- Dependency constraints (identity, key, network, control plane)

- Operational capacity constraints

Output: **Constraint register**

## Step 4: Define migration triggers

Set explicit triggers for moving between states, for example:

- Regulatory change requiring stronger control boundary

- Sustained risk-score increase above threshold

- Continuity risk from concentrated dependency

- Audit finding requiring architecture/control change

Each trigger should include owner, threshold, and decision SLA.

Output: **Trigger table**

## Step 5: Map risks and mitigation actions

For each target-state transition, score:

- Transition risk likelihood/impact

- Service continuity risk

- Compliance/control drift risk

- Dependency failure risk

Then define mitigations, owners, and due dates.

Output: **Transition risk matrix**

## Step 6: Build migration pathway and runbook summary

Define:

- Sequence of migration phases (prepare, validate, cutover, verify, rollback)

- Control-preservation gates at each phase

- Rollback criteria and authority

- Degraded-mode fallback if cutover fails

Output: **Portability pathway runbook (summary level)**

## Step 7: Define evidence criteria

For each transition, specify required evidence:

- Approval and decision records

- Policy/control state before/after move

- Access and key-operation logs

- Data integrity/reconciliation checks

- Post-migration control effectiveness test results

- Residual risk and sign-off record

Output: **Evidence checklist**

## Step 8: Produce executive recommendation

Create a short recommendation including:

- Preferred target state by risk condition

- Readiness status (ready / conditionally ready / not ready)

- Top unresolved risks

- Required actions before production transition approval

Output: **One-page executive brief**

## Suggested template headings

Use these headings in your final portability plan:

- Workload profile

- Target states

- Constraints

- Migration triggers

- Transition risks and mitigations

- Pathway and rollback model

- Evidence criteria

- Executive recommendation

## Recommended references

- [Sovereign CAF decision guidance](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)

- [Sovereign controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- [Azure Local disconnected operations](/azure/azure-local/manage/disconnected-operations-overview?view=azloc-2610)

## Key takeaway

A portability plan is complete only when it defines target states, constraints, triggers, transition risks, and auditable evidence criteria clearly enough that leadership can approve migration decisions before disruption forces them.

## Knowledge check

Which output most clearly shows a portability plan is decision-ready for a regulated workload?

- A. A high-level architecture slide only<br>
- B. A migration timeline without risk thresholds<br>
- C. A full plan with target states, constraints, migration triggers, scored risks, rollback criteria, and evidence requirements<br>
- D. A list of preferred cloud services

::: zone-end
