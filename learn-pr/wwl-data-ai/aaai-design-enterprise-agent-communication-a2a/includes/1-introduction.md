::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=8630ef6a-1bbf-4679-aa4f-25f7a581f0f2]

::: zone-end

::: zone pivot="text"

Contoso Capital's agent platform has grown from three experimental agents to dozens of specialized agents running across multiple Azure regions. Their initial approach—hardcoding agent endpoints and managing state in local memory—no longer scales. Agents need to discover each other dynamically without manual configuration updates. Multiple agents must collaborate on shared research tasks, reading and writing state concurrently. The platform serves hundreds of clients, requiring strict context isolation to prevent data leakage between portfolios. When two agents produce contradictory analysis results for the same company, the system needs automated conflict detection and resolution.

### From orchestrator-mediated handoffs to network-scale discovery

In a single-orchestrator architecture, agents pass structured context objects (such as findings, confidence scores, and gap identifications) between each other through the orchestrator, which manages all handoff routing. This works well when the agent count is small and all agents run within the same process or service boundary. But as agent ecosystems grow to dozens of specialized agents running as independent services across multiple regions, the orchestrator becomes a bottleneck and single point of failure. Agents need a way to discover each other dynamically and coordinate across network boundaries—without routing every interaction through a central hub.

The Agent-to-Agent (A2A) protocol addresses this by giving each agent a discoverable identity (an agent card) and a standard communication interface. Instead of the orchestrator mapping every capability to a hardcoded endpoint, agents register their capabilities in a discovery registry. Other agents query the registry to find collaborators at runtime. The structured context that previously flowed through a single orchestrator now flows directly between peer agents using standardized message formats.

In this module, you learn to design enterprise-grade A2A agent ecosystems that solve these challenges. You explore:

- Designing discovery registries and capability-based routing for agent ecosystems at scale
- Implementing distributed shared state management with optimistic concurrency control
- Architecting context isolation strategies for multitenant agent deployments
- Building conflict detection and resolution mechanisms for contradictory agent outputs

These patterns transform prototype agent systems into scalable, enterprise-grade architectures built for hundreds of agents and thousands of concurrent client contexts. Microsoft Foundry Agent Service supports generally available A2A protocol version 1.0. Version 0.3 and some capabilities, such as A2A passthrough for hosted agents, remain in preview, so check the status of the features you use before production deployment. You start by examining how discovery registries eliminate hardcoded agent dependencies.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
