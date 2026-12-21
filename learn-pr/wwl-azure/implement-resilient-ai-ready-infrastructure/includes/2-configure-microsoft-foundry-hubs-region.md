This unit covers hub-based projects in the Microsoft Foundry (classic) experience, rather than the newer Foundry resource and project model. When you create a Microsoft Foundry hub, you establish the control plane for its AI projects, compute resources, and model registries in a specific Azure region. The hub acts as the organizational boundary where you define governance policies, manage access control, and coordinate resources across multiple AI projects. For production workloads, a single-region hub creates a critical dependency—if that region becomes unavailable, workloads that depend on it can become unavailable.

With multi-region hub deployment, you create independent hubs in geographically separated Azure regions that can operate autonomously. Your primary hub in East US handles normal production traffic while a secondary hub in West US remains ready to accept requests if the primary region fails. You maintain matching deployments and configuration through your deployment pipelines; Foundry doesn't synchronize hubs or provide automatic failover. Your application layer can implement automatic routing to prepared secondary model endpoints when it detects primary endpoint unavailability. Building on this foundation, you need to understand how hubs connect to dependent resources and what happens during regional transitions.

:::image type="content" source="../media/enable-automatic-failover-application-layer.png" alt-text="Diagram showing how enabling automatic failover when the application layer detects primary hub unavailability.":::

## Hub architecture and dependent resources

Each Microsoft Foundry hub requires Azure Storage for datasets and artifacts and Azure Key Vault for connection credentials. Azure Container Registry and Application Insights are optional associated resources, and you provision compute separately as needed. These dependencies become critical during multi-region design because your secondary environment needs access to the data, credentials, and container images required by its workloads.

The hub itself doesn't replicate data between regions. During failover, your application redirects inference requests to prepared secondary model endpoints. Use a shared geo-replicated container registry for images and a tested recovery strategy for each hub's storage and artifacts. Hub-based projects don't support default storage account failover through GRS, GZRS, RA-GRS, or RA-GZRS. Storage redundancy alone doesn't synchronize hub metadata or make the secondary hub ready to serve requests.

## Deployment patterns for production resilience

Three deployment patterns address different availability requirements and cost constraints. A single-region hub provides high availability based on Azure's individual components suitable for development environments where temporary unavailability during regional outages is acceptable. With this approach, recovery requires manual intervention to recreate resources in a different region and restore data from backups, typically taking several hours.

Active-passive deployment creates a secondary hub in a standby region with prepared data and container images but minimal or no running compute until failover occurs. You pay for any running standby compute; a cold standby avoids that running-compute cost but takes longer to recover. Your application layer can monitor primary endpoint health and switch traffic to the secondary endpoint, while your recovery automation provisions or scales compute to handle the redirected workload.

Active-active deployment runs production workloads simultaneously across both hubs with full compute capacity in each region. This pattern delivers high availability and reduces latency for global users by routing requests to the nearest hub, but costs double because you maintain full infrastructure in both regions continuously. Organizations choose this pattern when they need geographic load distribution for regulatory compliance, data residency requirements, or minimal-latency access from multiple continents. At the same time, active-active increases operational complexity because you must coordinate model deployments and configuration changes across both hubs to maintain consistency.

:::image type="content" source="../media/geographic-load-distribution-regulatory-compliance.png" alt-text="Diagram showing how the active-active approach increases operational stability.":::

## Failover routing and application integration

Your application layer handles failover logic by implementing health checks that periodically test primary hub availability through API endpoints or Azure Monitor alerts. When health checks fail for a configurable threshold (typically three consecutive failures over five minutes), the application updates its endpoint configuration to route new inference requests to the secondary hub. Existing in-flight requests to the primary hub may fail, so your client code should implement retry logic with exponential backoff to handle transient failures gracefully.

Before failover, verify that the secondary environment has the required data, images, model deployments, permissions, and configuration. Foundry doesn't synchronize artifacts or metadata between hubs, so you might need to copy or recreate them. Any training jobs or experiments running in the primary region at the time of failure won't automatically resume in the secondary region—you must manually resubmit those jobs if they're critical to complete. This becomes especially important when planning maintenance windows or testing failover procedures, because you need to account for work-in-progress that may be lost during transitions. With this understanding of hub architecture and failover patterns, you're ready to examine how geo-redundant storage protects the training datasets and model artifacts that hubs depend on.

:::image type="content" source="../media/foundry-multi-region-hub-architecture.png" alt-text="Diagram showing how dependent resource connections and failover routing between primary and secondary regions.":::

## More resources

- [Microsoft Foundry hub management](/azure/ai-studio/how-to/create-azure-ai-resource) - Step-by-step guide for creating and configuring hubs with dependent resources
- [High availability architecture patterns](/azure/architecture/reference-architectures/ai/) - Reference architectures for multi-region AI deployments

