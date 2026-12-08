::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=705fcaff-6685-45aa-b468-4ad500a16717]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what the Azure landing zone library is

- Describe how SLZ extends Azure landing zone patterns

- Identify where sovereign controls are enforced in this model

- Use the library as the implementation reference for repeatable governance

## Why this unit matters

Sovereign Landing Zone (SLZ) is not built from scratch. It is implemented by extending the **Azure landing zone (ALZ)** model and its reusable assets.\
This is Microsoft’s recommended path for enforcing sovereign controls consistently at scale.

## What the Azure landing zone library provides

The Azure landing zone library provides reusable implementation guidance and assets for:

- Management group hierarchy patterns

- Subscription design and segmentation

- Identity, connectivity, and platform governance design areas

- Policy-driven guardrails and compliance baselines

- Platform automation and DevOps integration patterns

In practice, this is the architecture-and-governance “building block” system used to deploy enterprise cloud foundations repeatedly.

## How this ties directly to SLZ

SLZ uses ALZ as the base and adds sovereignty-specific extensions:

- Additional workload segmentation for sovereign sensitivity patterns

- Sovereignty-focused policy assignments and initiatives

- L1/L2/L3 control layering (residency, encryption, confidential computing)

- Sovereign-specific implementation guidance for governance scopes

So the relationship is:

**ALZ library foundation → SLZ sovereignty extension → enforceable sovereign controls**

## Where sovereign controls are enforced

In the SLZ + ALZ model, controls are enforced primarily through:

- **Management group scope design**\
  Determines which workloads inherit which control sets.

- **Policy-as-code assignments**\
  Enforces region, encryption, and confidentiality constraints.

- **Platform baseline architecture**\
  Standardizes shared services and governance boundaries.

- **Compliance and evidence workflows**\
  Verifies controls are operating as intended over time.

This is why SLZ is the recommended implementation path: it turns principles into repeatable, enforceable platform behavior.

## How to use the library in a sovereign program

For each workload domain:

1. Start from ALZ reference structure

1. Apply SLZ-specific management-group and policy extensions

1. Map workload class to L1/L2/L3 control depth

1. Validate posture and evidence outputs continuously

## Key documentation

- Sovereign Landing Zone overview:\
  [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

- Implement controls and principles in SLZ:\
  [Implement controls and principles in SLZ](/azure/azure-sovereign-clouds/public/implement-controls-principles)

- Controls and principles in Sovereign Public Cloud:\
  [Controls and principles in Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/overview-controls-principles)

- Azure landing zone (CAF):\
  [Azure landing zone guidance (CAF)](/azure/cloud-adoption-framework/ready/landing-zone/)

## Key takeaway

Microsoft’s recommended sovereign enforcement model is to use the Azure landing zone library as the enterprise foundation, then apply SLZ extensions so sovereignty controls are codified, inherited, and consistently enforced.

## Knowledge check

Why is the Azure landing zone library important for Sovereign Landing Zone?

- A. It replaces sovereignty controls
- **B. It provides the base architecture and governance patterns that SLZ extends to enforce sovereign controls consistently**
- C. It is only for networking diagrams
- D. It is optional for enterprise-scale sovereign deployments

::: zone-end
