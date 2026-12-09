::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7238b42a-584c-4c67-8ec3-f1b518e1e89d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose you host a plant application locally, but it needs external identity and key services. The disks remain on-site during an outage, yet new sessions fail. Local placement alone doesn't establish technical independence.

## Separate execution from management authority

If you distinguish application traffic from administration, you already recognize two dependency paths. The **data plane** runs workloads and processes data. The **control plane** governs configuration, identity, policy, and lifecycle operations.

:::image type="content" source="../media/05-control-plane-vs-data-plane.png" alt-text="Diagram contrasting control-plane governance, identity, and management with data-plane applications, storage, processing, and recovery." lightbox="../media/05-control-plane-vs-data-plane.png":::

Map both paths. Ask which external endpoints are essential and which actions remain possible without them.

:::image type="content" source="../media/06-sovereignty-dependency-check.png" alt-text="Diagram prompting separate checks of data-plane location, control-plane authority, and failure modes during connectivity or dependency loss." lightbox="../media/06-sovereignty-dependency-check.png":::

## Map the dependency stack

Use six layers as a discussion aid, not a Microsoft compliance classification: physical hosting; platform and runtime; identity and control plane; cryptographic control; continuity; and ecosystem and supply chain.

The upper layers expose dependencies that directly affect business continuity and operating authority.

:::image type="content" source="../media/07-dependency-stack-map-layers-6-4.png" alt-text="Diagram showing ecosystem and supply-chain dependencies, continuity modes, and cryptographic control as dependency layers six through four." lightbox="../media/07-dependency-stack-map-layers-6-4.png":::

The foundational layers identify where systems run, which software they need, and who governs them.

:::image type="content" source="../media/08-dependency-stack-map-layers-3-1.png" alt-text="Diagram showing identity and control plane, platform and runtime services, and physical infrastructure as dependency layers three through one." lightbox="../media/08-dependency-stack-map-layers-3-1.png":::

For each layer, identify an owner, external dependencies, fallback behavior, and evidence from testing. External key custody, for example, adds responsibility for key-service availability; it doesn't remove dependency risk.

## Choose and test operating independence

Use repeatable policy guardrails for supported settings, but assess continuity separately. Connected operation, temporary isolation, and disconnected local control have different prerequisites and responsibilities.

[Disconnected operations for Azure Local](/azure/azure-local/manage/disconnected-operations-overview) provide a local control plane for supported services. They require eligibility, suitable hardware, capacity, and operational skills. Don't assume every connected service is available disconnected, or that a connectivity failure automatically triggers a supported transition.

For the plant application, test authentication, key access, administration, backup, and recovery without external services. Consider which dependency fails first. Document the results and any accepted limitations before approving the operating model.

Select the minimum sufficient model after those tests. Greater local control can increase responsibility for updates, capacity, security, and recovery. Even disconnected systems retain hardware, software, licensing, skills, and supply-chain dependencies.

::: zone-end
