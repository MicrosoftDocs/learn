::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8d370ad7-adfe-416c-8461-d28be5e5872a]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

**Module:** Explore Sovereign Landing Zone\
**Unit length:** ~15–20 minutes

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain the relationship between SLZ and Sovereign Control Panel (SCP)

- Distinguish control enforcement vs posture visibility roles

- Describe an operating model that uses both for ongoing sovereignty assurance

## Core idea

**SLZ enforces controls. SCP shows control posture.**

- **Sovereign Landing Zone (SLZ)** provides architecture, management-group structure, and policy guardrails.

- **Sovereign Control Panel (SCP, preview)** provides centralized visibility into sovereignty posture signals across resources.

Together, they create a practical control loop: **define → enforce → monitor → remediate → evidence**.

## What each component does

### Sovereign Landing Zone (SLZ)

SLZ is the implementation baseline:

- Extends Azure Landing Zone with sovereignty-focused structure

- Applies controls via policy-as-code at management-group scope

- Implements L1/L2/L3 control depth by workload sensitivity

### Sovereign Control Panel (SCP) (preview)

SCP is the posture and review layer:

- Aggregates sovereignty-relevant signals in one view

- Helps identify control drift and compliance gaps

- Supports governance reviews and stakeholder reporting

Reference docs:

- SLZ overview: [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- Implement controls in SLZ: [Implement controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- SCP in capabilities overview: [Sovereign Public Cloud capabilities](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)

## End-to-end operating model

Use this pattern:

1. **Design controls in SLZ**\
   Map workload classes to L1/L2/L3 controls and assign policy by management group.

1. **Deploy workloads through SLZ guardrails**\
   Ensure region, encryption, and confidentiality controls are enforced at onboarding.

1. **Monitor posture in SCP**\
   Review sovereignty signals centrally for noncompliance or drift.

1. **Remediate through SLZ policy/governance workflows**\
   Fix at root (policy, architecture, configuration), not one-off manually.

1. **Produce evidence for assurance**\
   Use policy status + SCP posture outputs + logs for audit/regulator reporting.

## Why this matters

Without SLZ, SCP only reports problems you haven’t structurally prevented.\
Without SCP, SLZ controls can drift unnoticed over time.

Using both creates a scalable sovereignty governance model for platform and workload teams.

## Common mistakes

- Treating SCP as a replacement for SLZ policy enforcement

- Using SLZ once at deployment and not monitoring ongoing posture

- Remediating symptoms in resources instead of updating policy guardrails

- Running governance reviews without shared posture dashboards

## Key takeaway

SLZ and SCP are complementary: **SLZ implements and enforces sovereign controls**, while **SCP (preview) provides centralized posture visibility** so teams can detect drift, prioritize remediation, and sustain compliance over time.

## Knowledge check

Which statement is most accurate?

- A. SCP enforces policies and SLZ visualizes posture
- B. SLZ and SCP are interchangeable
- **C. SLZ enforces sovereignty controls; SCP centralizes posture visibility and helps drive remediation**
- D. Use SCP only after incidents

::: zone-end
