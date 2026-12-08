::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=0b0694ba-fc22-4414-ba48-cbbc9b0f6e67]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Compare the main SLZ implementation options

- Choose an SLZ topology aligned to workload and connectivity needs

- Understand how management-group and policy design changes by option

- Identify trade-offs across control depth, complexity, and operational overhead

## Why implementation options matter

Sovereign Landing Zone (SLZ) is not a single deployment shape.\
It provides multiple implementation options so organizations can align sovereignty controls to architecture, networking, and operating model needs.

Your implementation choice affects:

- Connectivity model

- Policy assignment scope

- Governance operating model

- Workload onboarding speed and complexity

## Option 1: Hub-and-spoke SLZ

**Best for:** organizations using classic enterprise network segmentation.

### Characteristics

- Central hub for shared connectivity/security services

- Spokes for workload subscriptions and landing zones

- Clear separation of platform and workload services

- Strong compatibility with existing ALZ enterprise patterns

### Trade-offs

- Predictable governance and segmentation

- Can require more network design effort as scale grows

Reference:\
[Sovereign Landing Zone hub-and-spoke overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone?tabs=hubspoke)

## Option 2: Virtual WAN SLZ

**Best for:** distributed or multi-site organizations that need simplified large-scale connectivity patterns.

### Characteristics

- Uses Virtual WAN architecture model for branch/site connectivity

- Centralized connectivity control with policy-aligned landing zones

- Useful where many locations must connect consistently

### Trade-offs

- Simplifies some networking operations at scale

- Requires careful governance mapping to sovereignty control scopes

Reference:\
[Sovereign Landing Zone Virtual WAN overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone?tabs=vwan)

## Option 3: Management-group-first SLZ (governance-first rollout)

**Best for:** organizations prioritizing control governance early, before broad workload onboarding.

### Characteristics

- Start with management-group hierarchy and policy assignments

- Establish Public / Confidential Online / Confidential Corp segmentation

- Roll out workload subscriptions into pre-governed structure

### Trade-offs

- Strong control consistency from day one

- Requires governance design maturity and policy ownership upfront

Reference (controls + implementation):\
[Implement controls and principles](/azure/azure-sovereign-clouds/public/implement-controls-principles)

## Shared design decisions across all options

Regardless of topology, define these explicitly:

- **Workload classification model** (Public/Internal/Confidential/Secret or equivalent)

- **L1/L2/L3 control depth mapping** by class

- **Policy assignment scopes** by management group

- **Exception handling workflow** for nonstandard services or residency constraints

- **Evidence model** for continuous compliance and audit review

## Choosing the right option

Use this practical selector:

- Need familiar enterprise segmentation with strong central control → **Hub-and-spoke**

- Need broad distributed connectivity simplification → **Virtual WAN**

- Need governance baseline before scale-out → **Management-group-first rollout**

In practice, many organizations combine these (for example, governance-first foundation + hub-and-spoke onboarding).

## Key takeaway

SLZ implementation options are architectural choices over a common control framework. Pick the topology that fits connectivity and operating needs, but always anchor implementation in management-group governance and L1/L2/L3 control mapping.

## Knowledge check

An organization wants to establish sovereignty control governance before onboarding many workloads. Which SLZ implementation approach should it prioritize first?

- A. Skip hierarchy and deploy workloads directly
- **B. Management-group-first rollout with policy scoping and control mapping**
- C. Virtual WAN only, no policy baseline
- D. Hub-and-spoke without classification model

::: zone-end
