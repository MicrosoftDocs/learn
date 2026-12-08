::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a9a75079-2bb9-4691-b64e-f5eb06a96886]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what Sovereign Landing Zone (SLZ) is and why it exists

- Describe how SLZ extends Azure Landing Zone (ALZ)

- Identify the unique SLZ management groups and their purpose

- Understand SLZ topology options and where sovereignty controls are applied

## What is Sovereign Landing Zone?

**Sovereign Landing Zone (SLZ)** is a sovereignty-focused extension of the **Azure Landing Zone (ALZ)** architecture.\
It keeps ALZ’s core platform approach (management groups, policy, connectivity, identity, operations), then adds sovereignty controls and structure for regulated workloads in Sovereign Public Cloud.

Reference:\
[Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone?tabs=hubspoke)

## SLZ is an extension of Azure Landing Zone

SLZ is not a separate architecture model. It is an **opinionated ALZ variant** that:

- Reuses ALZ design principles and design areas

- Adds sovereignty-specific policy and control layering

- Introduces workload segregation aligned to sovereignty data classifications

- Enables consistent enforcement of residency, encryption, and confidential-compute controls

In short: **ALZ foundation + sovereign controls = SLZ**.

## Topology options in SLZ

SLZ supports the same enterprise-scale architectural patterns, with sovereignty controls layered on top:

- **Hub-and-spoke**

- **Virtual WAN**

- **Management group hierarchy views** (with/without sovereignty controls overlay)

This lets organizations keep familiar ALZ networking approaches while enforcing sovereign requirements through policy and governance.

## Unique SLZ management groups

A key SLZ difference is added management-group segmentation under **Landing Zones** for sovereignty classification and control depth.

### Added sovereign workload groups

- **Public**

- **Confidential Online**

- **Confidential Corp**

These are additional to the typical ALZ workload structure and are used to apply differentiated sovereignty controls based on data sensitivity and connectivity model.

### How they differ (conceptually)

- **Public**: publicly available/low-sensitivity workloads with baseline controls

- **Confidential Online**: high-sensitivity workloads requiring stronger sovereignty controls with internet-enabled architecture patterns

- **Confidential Corp**: high-sensitivity workloads requiring stronger sovereignty controls in internal/corporate connectivity patterns

SLZ guidance also aligns controls by workload class (for example, L1/L2/L3 style control depth across residency, encryption, and confidential computing).

## Policy and control model in SLZ

SLZ applies sovereignty through **policy-as-code** at management-group scope.\
Typical control focus includes:

- Residency restrictions (allowed regions)

- Encryption requirements (CMK / key controls)

- Confidential-compute requirements for selected workloads

- Service/configuration constraints by sensitivity tier

This is why management-group design matters: policy scope follows the hierarchy.

## Why SLZ matters operationally

SLZ provides a repeatable way to:

- Onboard sovereign workloads consistently

- Apply stronger controls only where required

- Avoid one-size-fits-all over-restriction

- Produce auditable governance outcomes at scale

It is the bridge between sovereign architecture intent and enforceable cloud operations.

## Key takeaway

Sovereign Landing Zone is an **Azure Landing Zone extension**: it keeps ALZ’s enterprise-scale foundation and adds sovereignty-specific management-group segmentation and policy controls so regulated workloads can be governed consistently in Sovereign Public Cloud.

## Knowledge check

Which statement is most accurate?

- A. SLZ replaces Azure Landing Zone entirely
- **B. SLZ is an ALZ extension that adds sovereignty-focused structure and controls, including unique management groups for classified workloads**
- C. SLZ is only a networking pattern
- D. SLZ is used only for disconnected private cloud

::: zone-end
