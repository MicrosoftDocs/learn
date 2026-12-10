::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=9944b268-f42e-4701-8070-380fc140033c]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Describe the core capabilities of Microsoft Sovereign Private Cloud
- Explain the role of Azure Local, Microsoft 365 Local, and Foundry Local
- Distinguish when to use connected vs disconnected capability patterns
- Map capability choices to sovereignty, performance, and continuity requirements

## Capability model at a glance

Microsoft Sovereign Private Cloud provides a unified private cloud foundation for regulated and sovereign scenarios.

The core capability stack is:

- Infrastructure foundation: Azure Local
- Productivity workload capability: Microsoft 365 Local
- AI workload capability: Foundry Local on Azure Local

Primary overview:

[Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)

## 1) Azure Local (foundation capability)

Azure Local is the foundational platform for Sovereign Private Cloud, delivering local compute, storage, networking, lifecycle, and Azure-consistent management.

Key capabilities:

- Run VM and Kubernetes workloads locally
- Manage via Azure portal/CLI/ARM with Azure Arc alignment
- Support connected and disconnected deployment models
- Support hyperconverged and disaggregated footprint options

Docs:

- [Azure Local overview](/azure/azure-local/overview)
- [Hyperconverged deployments](/azure/azure-local/overview/hyperconverged-overview)
- [Disaggregated deployments](/azure/azure-local/overview/disaggregated-overview)
- [Disconnected operations](/azure/azure-local/manage/disconnected-operations-overview)

## 2) Microsoft 365 Local (productivity capability)

Microsoft 365 Local brings productivity services to customer-managed Azure Local infrastructure for organizations that need stronger control over residency, operations, and compliance posture.

Key capabilities:

- Run Exchange Server, SharePoint Server, and Skype for Business Server locally
- Support hybrid and fully disconnected operating modes
- Use a validated architecture and hardened baseline
- Improve business continuity options for productivity workloads

Docs:

- [Microsoft 365 Local overview](/azure/azure-sovereign-clouds/private/m365-local/microsoft-365-local-overview)

## 3) Foundry Local on Azure Local (AI capability)

Foundry Local on Azure Local enables local AI inference with Kubernetes-native operations and Arc-enabled management patterns.

The following diagram shows how these components work together in a connected environment.

![Diagram of Foundry Local on Azure Local in a connected environment.](../media/foundry-local-connected.png)

The following diagram shows how these components work together in a disconnected environment.

![Diagram of Foundry Local on Azure Local in a disconnected environment.](../media/foundry-local-disconnected.png)

Key capabilities:

- Deploy and run AI models on Arc-enabled Kubernetes
- Keep inference/data processing on-premises
- Support connected and disconnected operations
- Use OpenAI-compatible API patterns and CPU/GPU deployment options

Docs:

- [Foundry Local overview](/azure/azure-sovereign-clouds/private/foundry-local/overview)

## Connected vs disconnected capability pattern

- Connected: best when cloud-connected management/integration is acceptable and desired.
- Disconnected: best when sovereignty, security, or isolation requirements require no ongoing public-cloud dependency.

Across both modes, Azure Local remains the foundation, with M365 Local and Foundry Local added by workload need.

## Azure Arc as the control plane

A core Sovereign Private Cloud capability is using Azure Arc as the control plane across Azure Local-based environments.

In this model, Azure Arc provides a consistent management and governance layer across infrastructure and workloads, so teams can operate Sovereign Private Cloud with familiar Azure patterns while keeping execution local.

With Azure Arc as control plane, organizations can:

- Apply consistent governance and policy across distributed/private environments
- Manage VM and Kubernetes-based workloads through Azure-consistent tooling
- Integrate monitoring, security posture, and lifecycle operations into one operating model
- Support both connected and disconnected operating patterns with a common control approach

This is what enables Azure Local, Microsoft 365 Local, and Foundry Local to operate as a coherent Sovereign Private Cloud platform rather than isolated stacks.

The following diagram shows how these components work together. An Arc-enabled Kubernetes cluster runs the Foundry Local extension and inference operator, which manage model and model deployment resources. Applications call secured inference endpoints through gateway API by using API keys or Entra ID tokens.

![Diagram of Foundry Local on Azure Local in a connected environment.](../media/foundry-local-connected.png)

Docs links:

- Azure Local overview (explicitly calls out Azure Arc as unifying control plane):
    [Azure Local overview](/azure/azure-local/overview)
- Sovereign Private Cloud overview:
    [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- Foundry Local on Azure Local overview:
    [Foundry Local on Azure Local overview](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- Microsoft 365 Local overview:
    [Microsoft 365 Local overview](/azure/azure-sovereign-clouds/private/m365-local/microsoft-365-local-overview)

## Key takeaway

Sovereign Private Cloud capabilities are layered: Azure Local provides local execution, Azure Arc provides the unifying control plane, and Microsoft 365 Local plus Foundry Local deliver productivity and AI workload capabilities across connected and disconnected sovereign environments.

## Knowledge check

Which statement best describes Sovereign Private Cloud capabilities?

A. Azure Local is optional and only used for edge cases

B. Foundry Local replaces Azure Local

C. Azure Local is the foundation, and Microsoft 365 Local plus Foundry Local provide workload-specific productivity and AI capabilities on top

D. Microsoft 365 Local is only for connected public cloud

::: zone-end
