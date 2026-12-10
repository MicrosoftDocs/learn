::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=92d57070-e371-427b-9ee3-7b5203034ae9]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

Emergency response systems must keep working when external network connections fail. The same emergency service needs public websites that can handle busy periods and tools to analyze incident data from different environments. Private cloud can meet emergency response needs without isolating every service.

## Choose an operating model, not just a location

Building on application and administration boundaries, Sovereign Private Cloud uses Azure Local as its infrastructure foundation. It combines local infrastructure, governed operations, cryptographic authority, continuity, and auditable evidence. It isn't simply "on-premises."

:::image type="content" source="../media/05-control-plane-vs-data-plane.png" alt-text="Diagram separating control-plane identity, governance, and management from data-plane applications, processing, and storage." lightbox="../media/05-control-plane-vs-data-plane.png":::

The data plane runs emergency response applications; the control plane governs management and lifecycle operations. Local execution doesn't prove independent identity, keys, or administration.

| Pattern | Fit and trade-off |
| --- | --- |
| Connected | Local control with permitted Azure integration, monitoring, governance, and update workflows; external dependencies remain. |
| Disconnected | Supported local control-plane services for sustained independent operation; greater local lifecycle and resilience responsibility. |

Disconnected operations require eligibility, agreements, support arrangements, suitable hardware, capacity, and skills. Not every Azure service is available. Connectivity loss doesn't automatically convert a connected deployment.

## Design six control domains

| Domain | Plan and verify |
| --- | --- |
| Infrastructure authority | Ownership, facilities, physical security, capacity, and platform duties. |
| Administrative access | Separation of roles, approvals, time-bound elevation, and session records. |
| Cryptographic sovereignty | Key custody, supported HSM strategy, rotation, and revocation. |
| Data boundaries | Replication, export, retention, and disposal. |
| Continuity | Dependencies, recovery, offline functions, and drills. |
| Assurance | Logs, attestations, exceptions, and test records. |

## Place workloads and govern the hybrid boundary

Classify criticality and disruption tolerance; identify mandatory controls; test public cloud sufficiency; use private placement for remaining gaps; define integrations and runbooks; validate with evidence.

For the emergency service, assess supported disconnected or limited-connectivity operation for emergency response systems. Keep suitable portals and collaboration in public cloud for scale and rapid communications. Permit analytics exchanges only through approved boundaries, identity arrangements, and management interfaces.

Specify buffering, reconciliation, failover, and degraded-mode procedures. Don't assume automatic failover or unrestricted replication. Assign patching, backups, support, recovery, and lifecycle ownership; isolation retains hardware, licensing, and supply-chain dependencies.

Before approving emergency response systems, test new sign-ins and administrative recovery, not just running applications. What evidence proves the recovery objective? Avoid private-by-default placement and architecture-only assurance.

> [!TIP]
> Review [Sovereign Private Cloud](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud) and [disconnected operations prerequisites](/azure/azure-local/manage/disconnected-operations-overview) before selecting services.

::: zone-end
