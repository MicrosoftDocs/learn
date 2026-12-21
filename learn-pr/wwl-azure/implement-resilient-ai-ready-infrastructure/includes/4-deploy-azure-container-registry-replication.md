AI models deployed for inference typically run inside Docker containers that package the model files, runtime dependencies, and serving infrastructure into a portable unit. When your Microsoft Foundry compute clusters need to deploy these containers, they pull the images from Azure Container Registry (ACR) over the network. In a single-region deployment, compute clusters in East US pull container images from an ACR instance also in East US with latencies around 10-15 milliseconds. However, this changes when you deploy a secondary hub in West US for failover—if that West US hub tries to pull images from the East US registry during a regional outage, the pulls fail completely because the registry is unavailable.

Geo-replication maintains regional replicas of one ACR Premium registry. When you add West US as a replica location, images replicate asynchronously between the registry's regions. The global endpoint routes requests to an available replica based on network performance, usually the closest replica, but doesn't guarantee a region-local pull. Check replication readiness before deploying a newly pushed image in another region.

:::image type="content" source="../media/enable-geo-replication-premium-registry.png" alt-text="Diagram of how Azure creates a fully functional ACR instance in West US.":::

## Registry tier selection for production workloads

Azure Container Registry offers three service tiers with different capabilities and cost structures. Basic tier provides 10 GB of included storage with storage and egress charges, suitable for individual developers experimenting with small model containers in a single region. Basic registries don't support built-in geo-replication. You can maintain separate regional registries and automate image distribution through your deployment pipeline or registry-to-registry image imports, but you must manage consistency between them.

:::image type="content" source="../media/standard-tier-increase-storage-costs.png" alt-text="Diagram of how Standard tier increases storage to 100 GB.":::

Standard tier increases included storage to 100 GB with the same storage and egress overage charges, appropriate for team development and testing environments where multiple developers share container images but don't need cross-region distribution. Like Basic tier, Standard lacks built-in geo-replication, so distributing images across separate regional registries requires customer-managed automation.

Premium tier unlocks geo-replication along with 500 GB of included storage, content trust for image signing, and private link support for network isolation. At the same time, Premium tier provides free egress within the same region for replicated images, meaning your West US compute clusters don't incur bandwidth charges when pulling from the West US replica—this can offset the higher base cost for workloads that frequently deploy or update container images. Organizations deploying production AI infrastructure across multiple regions should default to Premium tier because the geo-replication capability becomes essential for maintaining availability during regional failures.

## Configuring geo-replication for model distribution

When you create a Premium registry, you specify the primary region where Azure deploys the registry control plane and initial storage. To add geo-replication, you select more Azure regions through the Azure portal replication blade or using Azure CLI commands. Azure provisions a complete registry replica in each selected region including storage, network infrastructure, and image serving capabilities. The replication happens automatically and asynchronously—when you push a new model container image to the primary registry, Azure detects the push event and initiates replication to all configured replicas.

Replication latency depends on image size and network conditions between regions but typically completes within 5-15 minutes for images under 5 GB. During this replication window, the image exists in the primary registry but not yet in all replicas, so compute clusters in secondary regions pulling immediately after a push may fail to find the image. Your deployment automation should account for this propagation delay by polling the secondary region's registry API to verify image availability before triggering compute cluster deployments, or implement retry logic that tolerates temporary image-not-found errors during the replication window.

:::image type="content" source="../media/compute-clusters-secondary-regions-push.png" alt-text="Diagram of how flow exists in the primary registry but not in all replicas.":::

After a new image is pushed, regional replicas can temporarily differ while asynchronous replication completes. Don't assume a fixed replication interval or that every target region is ready when the push finishes. Validate the expected digest and regional pull readiness before rollout. A successful pull through the global endpoint alone doesn't prove that a particular regional replica has completed replication.

## Integration with Microsoft Foundry compute resources

Microsoft Foundry hubs specify which container registry to use for custom training or inference images. For hubs in East US and West US, you can specify the same ACR Premium registry with geo-replicas in both regions. The global registry endpoint routes pulls to the replica with the best network performance profile, usually the closest available replica. It doesn't guarantee that each pull stays in the compute cluster's region.

Automatic routing happens transparently through Azure's internal networking and service discovery mechanisms. Your application code and deployment scripts use the same registry URL (for example, `contoso.azurecr.io/model:v2`) regardless of which region's compute cluster performs the pull. Azure Container Registry resolves the request to the appropriate regional replica based on the requesting resource's location, providing optimal performance without requiring complex DNS configurations or manual endpoint management.

With this understanding of container registry geo-replication and its integration with Microsoft Foundry hubs, you have the complete foundation for implementing resilient multi-region AI infrastructure. Now that you understand how hubs coordinate AI resources, how geo-redundant storage protects training data, and how replicated container registries distribute model images, you're ready to implement these patterns in a hands-on exercise that validates your infrastructure's resilience capabilities.

:::image type="content" source="../media/azure-container-registry-geo-replication-topology.png" alt-text="Diagram or Azure Container Registry geo-replication topology showing automatic image synchronization.":::


*Azure Container Registry geo-replication topology showing asynchronous image synchronization and routing to available regional replicas*


## More resources

- [Azure Container Registry geo-replication](/azure/container-registry/container-registry-geo-replication) - Configuration guide for enabling multi-region replication with Premium tier registries
- [ACR service tiers comparison](/azure/container-registry/container-registry-skus) - Detailed feature and pricing comparison across Basic, Standard, and Premium tiers
