::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=5bad34e4-dda8-4cef-a736-4fa3a071edb2]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Apply the Sovereignty Risk & Resilience Framework end to end on one workload
- Make explicit control and deployment decisions with rationale
- Document residual risk and mitigation ownership
- Produce an executive recommendation suitable for governance review

## Workshop scenario

A national public-sector agency is modernizing a **case management and benefits eligibility platform**.  
The workload processes sensitive citizen data, supports high-volume operations, and must remain available during regional disruption events.

## Baseline constraints

- Strict residency and regulatory obligations
- High sensitivity for data confidentiality and operator access
- Strong auditability requirements for operational actions
- Continuity expectation for degraded-mode operation during connectivity disruption
- Target is to maximize cloud value where controls can be proven

## Step 1: Define workload profile

Classify the workload:

- **Criticality:** Tier 1 (mission and public impact high)
- **Data sensitivity:** Confidential/Restricted
- **Recovery expectation:** short recovery window, controlled degraded mode
- **Assurance requirement:** regulator-ready evidence, repeatable control testing

## Step 2: Build scenario taxonomy

Assess these scenario classes:

- Jurisdiction/legal compulsion exposure
- Operator access misuse or weak oversight
- Data boundary/confidentiality drift
- Key/certificate governance failure
- Dependency concentration and control-plane disruption
- Continuity disruption (regional/network/service)

## Step 3: Score impact and likelihood

Use 1–5 scoring across service impact, compliance impact, trust impact, and recovery complexity.

## Example scored outcomes

- Operator oversight failure: Impact 5, Likelihood 3 → **15 (High)**
- Key governance outage: Impact 5, Likelihood 2 → **10 (High)**
- Cross-boundary data movement: Impact 4, Likelihood 3 → **12 (High)**
- Control-plane dependency disruption: Impact 5, Likelihood 3 → **15 (High)**

Priority goes to high-impact + high-blast-radius items first.

## Step 4: Map to sovereignty control stack

Apply controls across:

- **Residency:** region restrictions, service boundary constraints
- **Confidentiality:** CMK/Managed HSM decision, confidential computing for sensitive processing
- **Operator oversight:** JIT privileged access, approval workflow, tamper-evident evidence
- **Governance:** policy initiatives, exception governance, compliance dashboard tracking
- **Continuity:** degraded-mode runbooks, dependency restoration order, control-preserving recovery criteria

## Step 5: Make explicit decisions

Document decisions clearly:

- **Deployment model:** Sovereign Public Cloud baseline, with escalation criteria defined for private/disconnected mode if continuity assumptions fail.
- **Key control posture:** Managed HSM required for Tier 1 data services; EKM held as conditional control for any external-custody mandate.
- **Operator controls:** Mandatory approval + time-bound privileged access + post-incident review.
- **Continuity design:** Degraded mode must retain approval logging and policy integrity; no unmanaged emergency bypass.
- **Evidence standard:** Incident and control evidence pack required for all high-severity events.

## Step 6: Residual risk statement

Residual risks after controls:

- **Medium:** dependency concentration in shared identity/control services; mitigation in progress with architecture diversification and test cadence.
- **Medium:** continuity under prolonged regional disruption; mitigation via expanded degraded-mode testing and fallback service strategy.
- **Low/Medium:** cross-service data-flow complexity; mitigation through tighter policy and service-level governance checks.

Each residual risk includes owner, due date, and next review checkpoint.

## Step 7: Executive recommendation (sample)

Recommend proceeding with controlled onboarding under Sovereign Public Cloud using Tier 1 control depth, subject to:

- Completion of high-priority dependency mitigations
- Quarterly resilience exercises proving control integrity in degraded mode
- Monthly reporting of residual risk trend and remediation closure
- Explicit governance approval for any temporary exception

This supports modernization while preserving sovereign assurance and decision transparency.

## Suggested workshop outputs

- Workload profile sheet
- Scenario scoring matrix
- Risk-to-control stack mapping table
- Residual risk register
- One-page executive decision brief

## Recommended references

- Sovereign CAF guidance:  
  [https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/sovereignty/executive-strategy](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- Sovereign controls and principles:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/overview-controls-principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- Implement controls in SLZ:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/implement-controls-principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)
- Data Guardian:  
  [https://learn.microsoft.com/en-us/azure/azure-sovereign-clouds/public/data-guardian](/azure/azure-sovereign-clouds/public/data-guardian)
- Purview Compliance Manager:  
  [https://learn.microsoft.com/en-us/purview/compliance-manager](/purview/compliance-manager)

## Key takeaway

An applied sovereign risk workshop is successful when it produces explicit, evidence-backed decisions: what controls are required, what residual risks remain, who owns them, and what executives are being asked to accept.

## Knowledge check

Which output best demonstrates that an applied sovereignty risk workshop is complete?

- **A.** A list of risks without scoring  
- **B.** A deployment architecture diagram only  
- **C.** A vendor feature comparison table  
- **D.** A documented decision package with scored scenarios, mapped controls, residual risks, owners, and executive recommendation

::: zone-end
