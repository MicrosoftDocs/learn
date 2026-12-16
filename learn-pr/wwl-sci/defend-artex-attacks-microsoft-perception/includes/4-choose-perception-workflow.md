The six events show why response must be fast, but you don't need to wait for an incident to use Perception. First, consider how your team could prepare for ARTEX-related behavior before a breach. Then use the supplied evidence to challenge unsupported findings.

## Match the playbook to your objective

Microsoft Perception is [generally available](https://www.microsoft.com/security/blog/2026/11/29/defending-against-artex-with-microsoft-perception/). The following eight selected playbooks connect its documented capabilities to ARTEX-related defensive work; they aren't the complete playbook catalog. Choose by your objective and available inputs, not by the number of agents involved.

Use the [Protect against a threat worked example](#prepare-before-a-breach-with-protect-against-a-threat) below for combined exposure analysis, detection proposals, and prioritized posture recommendations **before a breach**.

### Prepare: reduce exposure and detection gaps before a breach

| Playbook | Participating agents | Stage | How it helps against ARTEX |
|---|---|---|---|
| Protect against a threat | Threat Intelligence, Recon, Posture Prioritization, Detection Authoring | Prepare | Uses an ARTEX article to assess exposure, propose detections, and rank fixes. |
| Identify attack paths | Recon | Prepare | Models where an attacker could move after a foothold in an authorized Azure subscription. |
| Assess identity risks | Recon | Prepare | Assesses what a compromised managed identity could reach in an Azure subscription. |
| Plan for posture remediation | Posture Prioritization | Prepare | Prioritizes exposures, such as internet-facing weaknesses, that ARTEX-enabled attacks could target. |
| Extract threat intelligence | Threat Intelligence | Prepare | Extracts tactics, techniques, and procedures (TTPs), indicators of compromise (IOCs), CVE identifiers, and Kusto Query Language (KQL) hunting queries from an ARTEX article. |
| Detect emerging threats | Threat Intelligence, Detection Authoring | Prepare | Proposes tenant-aware KQL detections for behavior described in an ARTEX article. |

### Respond: evaluate alerts and investigate an existing incident

| Playbook | Participating agents | Stage | How it helps against ARTEX |
|---|---|---|---|
| Triage alert | Triage | Respond | Evaluates supported alerts for true or false positives, helping analysts handle the alert volume of machine-speed attacks. |
| Investigate attack | Attack Investigation | Respond | Performs a tier-2 investigation of a Defender incident, reconstructing the attack story and recommending response actions. |

These mappings apply the [documented playbooks](/security/agentic-security/agentic-security-playbooks) to the threat; they aren't ARTEX-specific guarantees. Prepare and Respond describe the primary purpose here, not a required execution order. Recon assessments model potential paths rather than confirming exploitation. **Assess identity risks** takes a managed identity, not the credential-based APP-A identity in the exercise.

If you only need detection proposals, choose **Detect emerging threats**. For combined exposure analysis, detections, and prioritized posture recommendations, choose **Protect against a threat**. For an existing incident, use **Investigate attack** separately; a threat-led session doesn't automatically start an incident investigation.

## Prepare before a breach with Protect against a threat

Use **Protect against a threat** as the worked ARTEX example. The public [Defending against ARTEX with Microsoft Perception](https://www.microsoft.com/security/blog/2026/11/29/defending-against-artex-with-microsoft-perception/) article demonstrates this playbook in a simulation environment. Its findings aren't evidence about your tenant or the synthetic APP-A sequence.

> [!NOTE]
> **Preparation scenario: new reporting, no active incident**
>
> Imagine that your team receives a trusted new ARTEX report describing credential misuse. No incident is active. You want to assess potential Azure exposure, prepare detections, and decide which fixes service owners should prioritize.
>
> This is a fictional, conceptual exercise. No live tenant, tools, or production changes are required.

Start with the trusted report and ask: **Am I exposed? Can I detect it? What should I fix first?** Review these four agent outputs. The visual describes review responsibilities, not a required product execution sequence or literal UI.

:::image type="complex" source="../media/artex-protect-threat-agents.png" alt-text="Diagram that shows four preparation roles covering threat intelligence, scoped Azure exposure, detection review, and prioritized fixes." lightbox="../media/artex-protect-threat-agents.png" border="false":::
   Four cards describe the following roles and review responsibilities. Threat Intelligence: Understand what changed in the threat. Review the newly reported tactics, indicators, and behaviors summarized from the trusted ARTEX report. Identify which findings are relevant to your environment. Recon: Assess potential Azure exposure. Review potential exposures and attack paths only within authorized subscriptions and resources. A modeled path is a hypothesis, not confirmation of exploitation. Detection Authoring: Draft detections for engineer review. Send proposed KQL detections to a detection engineer for review and testing. Check coverage and expected noise; a proposal is not permission to activate a rule. Posture Prioritization: Rank fixes for service owners. Review prioritized exposure recommendations with the responsible service owners. Confirm the evidence, affected resources, and required approvals before making changes.
:::image-end:::

This workflow is most valuable **before a breach**: engineers have time to test detections, and service owners have time to reduce exposure before attackers use the weaknesses. Revisit the assessment when trusted reporting adds relevant new information or your environment changes.

**During an active incident, start incident response immediately.** Don't wait for this preparation playbook to finish. Preparation complements response; it doesn't replace urgent containment.

## Explore a supervised workflow

You explore the workflow conceptually, without a live tenant or production changes. Before operational use, confirm current licensing, billing, and setup through [Get started with Perception](/security/agentic-security/agentic-security-get-started). You need configured Threat Intelligence, Recon, Detection Authoring, and Posture Prioritization agents, plus **Run** access to every agent the playbook uses. The [operations quickstart](/security/agentic-security/perception-soc-quickstart#step-2-add-threat-led-work) explains the threat-led workflow.

General availability doesn't mean every capability is available in every tenant. The application card notes that some capabilities may be in preview. Confirm selected-agent availability, permissions, and supported data before operational use.

Start with a current, approved public ARTEX report and a question about exposure or detection gaps. These are conceptual review checkpoints, not UI instructions.

:::image type="complex" source="../media/artex-review-decision-flow.png" alt-text="Flowchart that shows scope, evidence, and detection sign-off gates. Failed gates pause work; accepted findings can go to owners without activation." lightbox="../media/artex-review-decision-flow.png" border="false":::
   Read from top to bottom. 1. Define the input and objective using a trusted report and defensive question. 2. Review the plan and scope: if scope is not authorized, pause, resolve it and record coverage gaps, then recheck; otherwise inspect findings and evidence. 3. If a claim is unsupported, pause to verify or qualify it and record uncertainty, then recheck. Accepted findings can go directly to owner handoff. Detection proposals continue to 4. Check proposed detections; the lab uses only six-event reasoning. 5. Confirm tests and detection-lead sign-off; if incomplete, pause to tune or retest and seek sign-off, then recheck. 6. Hand off accepted work with owners and verification evidence. This lab stops before any live save or activation.
:::image-end:::

A No answer means pause, resolve or qualify the issue, then recheck. Accepted findings can go to owners while detection checks remain open.

**Check scope and evidence.** Review the plan's agents, available data, and authorized resources. Resolve scope before proceeding; record excluded or inaccessible resources as coverage gaps. Verify or qualify claims: a modeled path is not confirmed exploitation.

**Keep testing and approval separate from activation.** In this lab, use the six events to distinguish SP-A from E2's approved maintenance; this is reasoning, not a live query test. Operational use still requires review of query results, tuning, expected alert volume, and detection-lead sign-off before any save. Saving activates a rule; this lab saves or activates none.

**Hand off accepted work.** Send accepted investigation findings to the incident responder and posture findings to service owners, even while detection checks remain open. Record the receiving owner, evidence and known gaps, plus responsibility for alert-volume monitoring and rollback.

With Recon and Posture Prioritization, you review read-only assessments and recommendations. You don't treat their output as an automatic fix or assume that resources outside the authorized scope are safe.

## Challenge conclusions that exceed the evidence

You now review this **fictional agent output**, not actual product output or literal UI text: “No secrets were accessed.”

You challenge that conclusion because E6 records only a successful vault resource-metadata read through Azure Resource Manager. You still lack vault data-plane logs for the evidence window. Neither the metadata read nor an agent's assurance establishes the absence of secret access.

Instead, you report secret access as unknown and request relevant data-plane evidence. You apply the same evidence standard to every recommendation, using the [Perception application card](/security/agentic-security/agentic-security-application-card) to review data and permission limitations. In the next exercise, you use these boundaries to choose a defensive action.

> [!TIP]
> Pause and decide: For a business-critical threat update, which finding do you escalate now, and which finding do you label as pending because it depends on additional telemetry?
