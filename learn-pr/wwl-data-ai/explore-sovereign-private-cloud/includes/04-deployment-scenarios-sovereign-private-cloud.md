::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8d1d6913-2f4c-46d0-aa30-03d5e59300a4]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Identify common deployment scenarios for Sovereign Private Cloud
- Choose between connected and disconnected operating models
- Select an Azure Local footprint for scale and architecture needs
- Match workload types (platform, productivity, AI) to the right scenario

![Diagram of the Microsoft Sovereign Private Cloud portfolio.](../media/sovereign-private-cloud.png)

## Scenario 1: Regulated workloads with cloud-connected operations

Use this when you need local infrastructure control but still want cloud-connected governance and operations.

Sovereign Private Cloud is a portfolio for sovereign/regulated environments, built on Azure Local, with a consistent Microsoft cloud experience. Azure Local adds local compute/storage/networking plus Azure-consistent management via Azure Arc and Azure tooling. In practice, this scenario gives you strong control while keeping centralized operations, policy, and monitoring patterns.

Docs:

- Sovereign Private Cloud overview:
    [Sovereign Private Cloud overview](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud)
- Azure Local overview:
    [Azure Local overview](/azure/azure-local/overview)

## Scenario 2: Fully disconnected sovereign operations

Use this when policy or security requires operation without ongoing dependency on Azure public cloud connectivity.

Disconnected operations is a way to run Azure Local with a local control plane and selected Arc-enabled capabilities, while keeping data and operations within organizational boundaries. This supports strict sovereignty, remote/isolated sites, and high-security environments, but requires more planning for capacity and operational ownership.

Docs:

- Disconnected operations overview:
    [Disconnected operations overview](/azure/azure-local/manage/disconnected-operations-overview)

## Scenario 3: Hyperconverged deployment model

Use this for integrated compute+storage private cloud footprints.

Hyperconverged Azure Local is a unified model (typically 1–16 machines) with Azure management integration, validated hardware options, and broad VM/Kubernetes support. It’s a common fit where you want simpler platform integration and predictable scaling for sovereign workloads.

Docs:

- Hyperconverged overview:
    [Hyperconverged overview](/azure/azure-local/overview/hyperconverged-overview)

## Scenario 4: Disaggregated (SAN-backed) deployment model

Use this when scale, storage architecture, or existing SAN strategy drives a disaggregated design.

This option supports larger footprints (typically 1–64 machines) with SAN-based storage and the same Azure-consistent management pattern. It’s suited to environments needing larger-scale infrastructure patterns or specific storage separation requirements.

Docs:

- Disaggregated overview:
    [Disaggregated overview](/azure/azure-local/overview/disaggregated-overview)

## Scenario 5: Sovereign productivity workloads (Microsoft 365 Local)

Use this when productivity services must remain in customer-managed sovereign private infrastructure.

Microsoft 365 Local runs Exchange Server and SharePoint Server on Azure Local, with validated architecture, hardened baseline, and support for both hybrid-connected and disconnected modes. It is targeted at organizations with strict residency/compliance requirements and continuity needs for collaboration platforms.

Docs:

- Microsoft 365 Local overview:
    [Microsoft 365 Local overview](/azure/azure-sovereign-clouds/private/m365-local/microsoft-365-local-overview)

## Scenario 6: Sovereign AI inference workloads (Foundry Local)

Use this when AI inference must run close to data with sovereign/local control.

Foundry Local on Azure Local is Arc-extension-based AI inference on Kubernetes, supporting model deployment/operations, OpenAI-compatible integration patterns, CPU/GPU options, and connected or disconnected operation models. It is designed for enterprise AI inference where data locality and operational control matter.

![Diagram of Foundry Local on Azure Local in a connected environment.](../media/foundry-local-connected.png)

Docs:

- Foundry Local overview:
    [Foundry Local overview](/azure/azure-sovereign-clouds/private/foundry-local/overview)

## Billing and tier context

Billing is not VM-count based; it’s primarily per physical core on on-premises Azure Local servers, with additional charges for extra Azure services used. Docs also describe tier context commonly associated with capability patterns: L1 (hyperconverged), L2 (disaggregated/external storage), and L3 (disconnected operations scenarios).

Docs:

- Azure Local billing:
    [Azure Local billing](/azure/azure-local/concepts/billing)

## Key takeaway

Sovereign Private Cloud scenarios are selected by three decision axes: operating mode (connected/disconnected), platform footprint (hyperconverged/disaggregated), and workload type (core infra, productivity, AI)—all anchored on Azure Local with Azure Arc as control-plane pattern.

## Knowledge check

A customer needs strict local operation with no ongoing public-cloud connectivity and must run mission-critical services under sovereign controls. Which scenario fits best?

A. Connected-only operations

B. Disconnected Sovereign Private Cloud on Azure Local

C. Public cloud only

D. Productivity workload migration first

::: zone-end
