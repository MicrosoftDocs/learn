::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=007c26ee-c515-40c1-a64b-a575d5d8f00e]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Imagine you assess three workloads for a regulated organization: a customer portal, a sensitive AI service, and a critical local system. All three need security, but only the local system must continue through prolonged connectivity loss. One cloud model doesn't automatically fit every workload.

You're already familiar with Microsoft Sovereign Cloud and its deployment models. Here, you assess each workload's data, operational, and technical requirements. Your task is to identify required controls, define evidence that demonstrates they work, and select a suitable operating model.

## Move from location to control

Choosing a region is a familiar cloud decision. Sovereignty assessment builds on that decision by asking who can access data, which laws apply, and how you demonstrate control. A workload can meet a location requirement while still depending on external identity, management, or key services.

Assess requirements across three areas of control:

- **Data sovereignty:** Relate residency and privacy to jurisdiction, access governance, encryption, and continuity.
- **Operational sovereignty:** Establish who operates systems, how access is approved and monitored, and what evidence supports review.
- **Technical and infrastructure sovereignty:** Identify dependencies, control-plane authority, key custody, and the capabilities needed during disruption.

## Choose controls for each workload

Microsoft Sovereign Cloud spans public, private, and partner options. Use the following diagram to recall the choices, rather than treating them as a ranking from least to most compliant.

:::image type="content" source="../media/01-microsoft-sovereign-cloud.png" alt-text="Diagram comparing Sovereign Public Cloud, Sovereign Private Cloud, and the Sovereign Partner Ecosystem across a continuum of control." lightbox="../media/01-microsoft-sovereign-cloud.png":::

Your portal might retain public cloud capabilities with additional governance. Your AI service might need stronger confidentiality and key controls. Your critical local system might require supported disconnected operations. Each decision needs evidence, not an industry label or a location claim.

Before continuing, consider which dependency could stop your critical service even when its data remains on-site.

::: zone-end
