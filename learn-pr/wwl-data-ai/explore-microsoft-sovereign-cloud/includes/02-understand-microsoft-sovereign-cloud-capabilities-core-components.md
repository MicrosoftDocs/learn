::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8ab1fe08-6ef9-4489-975f-de4f597f7b7a]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

A sovereignty requirement becomes useful when you can connect it to a concrete control. A workload that needs stronger key custody might need an additional Azure capability, while a workload that requires a national operator might need a different deployment model. How do you tell which is enough?

Microsoft Sovereign Cloud brings together capability layers and public, private, and partner deployment components. Understanding how they fit together helps you turn sovereignty principles into implementation decisions, matching each workload's requirements to the capabilities it actually needs.

## Build on layered capabilities

Microsoft Sovereign Cloud builds on Azure rather than replacing its foundations. Its capabilities form four layers, so you can add controls as a workload's requirements become more demanding.

The first layer is the **Azure public cloud foundation**: hyperscale security, reliability, and a global engineering platform. Sovereignty-specific controls build on those capabilities.

The **compliance and operational transparency layer** helps you address regulatory obligations and gain visibility into cloud operator activities. That visibility supports the governance and evidence requirements of regulated workloads.

The **sovereign guardrails layer** turns requirements into implementation patterns. Reference architectures, workload templates, localized Azure Policy initiatives, tooling, and implementation guidance help teams apply controls consistently rather than designing every safeguard from scratch.

Finally, **advanced sovereign control services** address requirements that need additional protection. For example, Azure confidential computing supports data-in-use protection, while Azure Key Vault Managed HSM provides a key-management option for workloads with stronger key custody requirements.

These layers are additive. Adopt the controls that match the workload's risk and compliance profile rather than assuming every workload needs every capability.

:::image type="content" source="../media/sovereignty-capability-layers.png" alt-text="Diagram of Azure foundations, compliance and transparency, sovereign guardrails, and advanced sovereign controls." lightbox="../media/sovereignty-capability-layers.png":::

## Choose the deployment model that fits the workload

The layers describe the capabilities available to you. The next decision is which deployment model provides the operating authority and independence your workload requires. Microsoft Sovereign Cloud spans three core components:

- **Sovereign Public Cloud** provides public cloud services with sovereignty-enhancing controls for most regulated workloads.
- **Sovereign Private Cloud** provides higher-control private and hybrid options, including connected or disconnected patterns, for workloads that need stronger operational independence.
- **National Partner Clouds**, part of the Sovereign Partner Ecosystem, provide partner-operated sovereign environments when local or national operating authority is required.

:::image type="content" source="../media/microsoft-sovereign-cloud-components.jpeg" alt-text="Diagram of Microsoft Sovereign Cloud public, private, and partner offerings." lightbox="../media/microsoft-sovereign-cloud-components.jpeg":::

The following table connects common requirements to a starting set of capabilities or a deployment model.

| **Requirement pattern** | **Primary Microsoft capability emphasis** |
| --- | --- |
| Need to stay in public cloud with stronger sovereignty posture | Azure foundation + compliance/transparency + guardrails |
| Need stronger data-in-use or key custody assurances | Add advanced controls (for example confidential computing, Managed HSM) |
| Need high operational independence or disconnected operation | Sovereign Private Cloud patterns |
| Need local operator/national governance model | National Partner Cloud patterns |

## Turn requirements into implementation decisions

Start by describing the requirement in control terms: where data can reside, who can access it, who controls the keys, which jurisdiction applies, and how the workload must continue operating during disruption. With those requirements explicit, use this sequence:

1. Evaluate the Azure foundation and sovereign guardrails in Sovereign Public Cloud.
2. Add advanced controls where the workload's risk or compliance requirements demand them.
3. Evaluate Sovereign Private Cloud or National Partner Cloud models only when mandatory requirements can't otherwise be met.

For example, stronger data-in-use protection or key custody doesn't automatically require a new deployment model. A mandate for disconnected operation or a national operator, however, changes the model you need to evaluate.

Thinking in layers keeps the decision focused on the workload. Microsoft Sovereign Cloud isn't a single product to select once; it's a set of capabilities and deployment options you combine to meet specific obligations.

::: zone-end
