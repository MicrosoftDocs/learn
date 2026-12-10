::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f8021eda-d511-4ab1-8ecc-5adc002965e8]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain what Microsoft Sovereign Private Cloud is
- Describe why Azure Local is its foundational platform
- Distinguish connected vs disconnected operating models
- Identify common deployment size options and billing considerations

## What is Sovereign Private Cloud?

![Diagram of the Microsoft Sovereign Private Cloud portfolio.](../media/sovereign-private-cloud.png)

Microsoft Sovereign Private Cloud is a portfolio for running cloud services in sovereign, regulated, and disconnected environments while retaining a consistent Microsoft cloud experience.

It enables organizations to keep control over infrastructure, operations, and data location, while using Azure-consistent tooling and governance.

Core reference:

[Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)

## Azure Local is the foundation

Sovereign Private Cloud is built on Azure Local, which provides:

- Local compute, storage, and networking
- Azure Arc-based control plane integration
- Azure-consistent management through Azure portal/CLI/ARM
- Support for VM and Kubernetes-based workloads

Azure Local overview:

[Azure Local overview](/azure/azure-local/overview)

## Connected vs disconnected

### Connected

- Azure Local runs with connectivity to Azure services/control plane.
- Best when you want stronger local control plus ongoing cloud-connected operations.

### Disconnected

- Designed for environments that must run without Azure public cloud connectivity.
- Supports sovereign/regulatory scenarios where data, operations, and control must remain inside local boundaries.
- Requires extra planning and eligibility criteria.

Disconnected operations overview:

[Disconnected operations overview](/azure/azure-local/manage/disconnected-operations-overview)

## Deployment size options (intro)

Azure Local supports multiple footprint sizes depending on architecture:

- Hyperconverged deployments: typically 1 to 16 machines

![Diagram of the Azure Local hyperconverged deployment model.](../media/azure-local-hyperconverged.png)

- Disaggregated (SAN) deployments: typically 1 to 64 machines

![Diagram of the Azure Local disaggregated deployment model.](../media/azure-local-disaggregated.png)

References:

- [Hyperconverged overview](/azure/azure-local/overview/hyperconverged-overview)
- [Disaggregated overview](/azure/azure-local/overview/disaggregated-overview)

## Billing basics

Azure Local uses a cloud-style model billed through Azure subscription:

- Priced per physical core on on-premises servers
- Additional charges can apply for extra Azure services used
- Tier context commonly referenced:
  - L1: hyperconverged
  - L2: disaggregated/external storage scenarios
  - L3: disconnected operations scenarios

Billing reference:

[Azure Local billing](/azure/azure-local/concepts/billing)

## Azure Local training and documentation

### Training

- Microsoft Learn browse (filter/search for Azure Local):
    [Browse Azure Local training](/training/browse/?terms=Azure%20Local)

### Documentation

- Sovereign Private Cloud overview:
    [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- Azure Local overview:
    [Azure Local overview](/azure/azure-local/overview)
- Disconnected operations:
    [Disconnected operations overview](/azure/azure-local/manage/disconnected-operations-overview)
- Billing:
    [Azure Local billing](/azure/azure-local/concepts/billing)

![Diagram of a decision tree for choosing connected or disconnected Sovereign Private Cloud and other sovereign deployment models.](../media/sovereign-cloud-decision-tree.png)

## Key takeaway

Sovereign Private Cloud starts with Azure Local. The first architectural decisions are operating mode (connected vs disconnected), deployment footprint, and billing tier alignment—then workload controls are layered on top.

## Knowledge check

Which statement is correct?

A. Sovereign Private Cloud is independent of Azure Local

B. Disconnected operations are only for temporary outages

C. Sovereign Private Cloud is built on Azure Local, with connected and disconnected options depending on sovereignty and operational requirements

D. Billing is based on number of VMs only

::: zone-end
