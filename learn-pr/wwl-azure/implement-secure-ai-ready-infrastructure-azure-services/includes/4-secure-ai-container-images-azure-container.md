
## The container security challenge

Your AI applications don't run in isolation—they're packaged as container images that bundle your application code with runtime dependencies, libraries, and base operating systems. Each layer in these images introduces potential vulnerabilities. That Python inference API you built for fraud detection might depend on a TensorFlow version with known security flaws, or the Ubuntu base image could contain unpatched OpenSSL vulnerabilities. Traditional approaches require security teams to manually scan images before deployment, creating bottlenecks that delay releases and fail to catch vulnerabilities introduced in dependencies you don't directly control.

Azure Container Registry (ACR) integrates with Microsoft Defender for Cloud for vulnerability assessment of supported images, operating-system packages, and language packages. With the required Defender plan and registry access enabled, newly pushed images are typically scanned within a few hours. Findings identify known Common Vulnerabilities and Exposures (CVEs), severity ratings, and available remediation guidance. Check the support matrix rather than assuming every base image and dependency is covered.

## Automated vulnerability scanning in action

Consider what happens when a critical vulnerability is discovered in a widely used library. On a Tuesday morning, security researchers announce a remote code execution flaw in the OpenSSL library that affects millions of applications. Your fraud detection model container built three months ago, includes this vulnerable OpenSSL version in its base image. With traditional scanning approaches, you wouldn't discover this vulnerability until your next scheduled security review—potentially weeks away. During that window, attackers could exploit the flaw to compromise your AI infrastructure.

With Microsoft Defender for Containers configured, daily rescans update findings for images pushed or pulled in the last 30 days and images running in monitored Kubernetes clusters. An older image outside these criteria doesn't receive daily updates until it becomes eligible again. When a finding identifies an affected container, your security team reviews available fixes and your operations team rebuilds and redeploys the image. Configure notifications and release gates explicitly rather than assuming scanning itself blocks deployment.

This becomes especially important when managing AI model containers at scale. Your organization maintains 50 different model containers across development, staging, and production environments. Manually tracking vulnerabilities across all images and their dependencies would require dedicated security staff. Defender assesses eligible images and provides a centralized view of findings. Your security team still reviews scan coverage, prioritizes fixes, and enforces release criteria.


## Access control: Repository-scoped permissions

Now that you understand vulnerability management, let's examine how ACR controls who can push and pull your AI container images. Traditional container registry configurations grant users registry-wide permissions—if someone can pull images, they can pull all images in the registry. This creates security risks when multiple teams share a registry. Your fraud detection team shouldn't access customer service model containers, and junior developers shouldn't deploy production images.

Azure Container Registry supports access controls that depend on the registry's role assignment permissions mode. In RBAC-only mode, `AcrPush`, `AcrPull`, and `AcrDelete` grant registry-wide permissions. ABAC-enabled registries don't honor these legacy roles. Use **Container Registry Repository Reader**, **Writer**, or **Contributor** roles instead, with optional attribute-based access control (ABAC) conditions to limit access to named repositories. Without conditions, those roles grant registry-wide image permissions. Repository-scoped tokens provide another option when Microsoft Entra authentication isn't suitable, but require credential management.

Managed identities avoid application-managed registry credentials when integrating ACR with Azure services. Use the identity that performs the image pull: for example, an Azure Machine Learning compute cluster identity for training or an online endpoint identity for inference. In RBAC-only mode, assign `AcrPull` at registry scope, not at a repository scope. For repository-specific Microsoft Entra access, use an ABAC-enabled registry and a supported Repository Reader assignment with repository conditions. Confirm that the consuming service supports the selected mode.

## Image signing: Verifying image integrity

With access controls preventing unauthorized modifications, your next concern is ensuring that deployed containers haven't been tampered with between build time and deployment. An attacker who compromises your CI/CD pipeline could inject malicious code into container images before pushing to ACR. Without integrity verification, this compromised image could deploy to production, executing attacker-controlled code within your AI infrastructure.

Image signatures support verification of the publisher's identity and the image's integrity. Use Notary Project's Notation tooling to sign an image digest and store the signature alongside the image in ACR. Configure a verification step and trust policy in the release pipeline before deployment. ACR stores signatures but doesn't automatically reject unsigned pushes, and Azure Machine Learning doesn't automatically enforce your signing policy on image pulls.

Consider an attacker with registry push permission but no access to the authorized signing key. The attacker can push a modified image, but a release gate configured to require a valid trusted signature rejects that digest. Deploy the verified digest rather than a mutable tag, and protect the signing identity separately from registry push access. Signature verification doesn't replace vulnerability assessment: a legitimately signed image can still contain vulnerable dependencies.

Docker Content Trust is a legacy mechanism. It can't be enabled on new registries after May 31, 2026, and is scheduled for removal on March 31, 2028. For new signing workflows, follow the [Notation signing and verification guidance](/azure/container-registry/container-registry-tutorial-sign-build-push).

## Network isolation and geo-replication

Private endpoints provide a private path to a Premium container registry for clients with suitable routing and DNS. Creating a private endpoint doesn't disable the registry's public endpoint. For private-only access, also disable public network access, validate name resolution and connectivity for permitted callers, and configure any required trusted-service exceptions.

Building on this network security foundation, geo-replication addresses disaster recovery and global deployment scenarios. Your AI infrastructure spans three Azure regions: East US for North American customers, West Europe for European operations, and Southeast Asia for APAC markets. Without geo-replication, all regions pull container images from your primary ACR instance in East US, introducing cross-region latency and creating a single point of failure. If the East US region experiences an outage, deployments in all regions fail.

:::image type="content" source="../media/geo-replication-addresses-disaster-recovery.png" alt-text="Diagram showing how the East US region experiences an outage and deployments in all regions fail.":::

ACR Premium geo-replication maintains regional replicas asynchronously. The global endpoint routes requests to an available replica based on network performance, usually the closest replica, but doesn't guarantee that each pull stays in the caller's region. Validate image availability before regional rollout because newly pushed images might not yet be present in every replica. Healthy replicas can continue serving available images when another registry region is unavailable.

## Integration with AI deployment platforms

Azure Machine Learning uses ACR images for training, batch jobs, and online inference. The identity and network path depend on the compute target. Grant image-pull permissions to the compute or endpoint identity that performs the pull, and configure that target's private connectivity, DNS, and any required trusted-service access. Combine deployment records, configured access logs, and Defender findings to investigate which deployed images have known vulnerabilities.

Azure Kubernetes Service (AKS) extends this integration to more complex AI workloads. Configure the cluster's kubelet identity with image-pull permissions and, for private connectivity, provide access to the registry's private endpoint. After you push a new image, the release pipeline checks scan findings and signatures before updating the Kubernetes deployment to the approved digest. Defender scanning alone doesn't ensure that an image passes validation before Kubernetes deploys it.

With this understanding of container security—from vulnerability scanning through access control to network isolation—you've now covered the complete security architecture for AI infrastructure. You're ready to implement these controls in a hands-on exercise that validates your production-ready configuration.



## More resources

- [Microsoft Defender for Containers](/azure/defender-for-cloud/defender-for-containers-introduction) - Comprehensive guide to vulnerability scanning and image security
- [Sign and verify images with Notation](/azure/container-registry/container-registry-tutorial-sign-build-push) - Implementation steps for image signing and verification
- [Azure Container Registry geo-replication](/azure/container-registry/container-registry-geo-replication) - Configuration guidance for multi-region registry replication


