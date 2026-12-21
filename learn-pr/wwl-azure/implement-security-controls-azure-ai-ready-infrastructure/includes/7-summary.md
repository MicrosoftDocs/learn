This module covers three complementary controls: identities for access, Azure scopes for resource organization, and Azure Policy for configuration governance. Select the identity that actually performs each operation, assign controls at the required scope, and distinguish policy evaluation from remediation.

## Key takeaways

- **Microsoft Entra ID security principals** define who and what accesses AI resources. Prefer managed identities where supported, groups for team permissions, and application service principals when managed identity isn't applicable. External systems without Microsoft Entra support can require credentials retrieved from Key Vault by the calling workload's identity.
- **Azure governance scopes** organize infrastructure hierarchically. Management groups enforce organization-wide policies, subscriptions separate environments with distinct compliance requirements, and resource groups collect project resources that share lifecycle and ownership.
- **Azure Policy** serves as a governance mechanism. DeployIfNotExists can deploy missing configurations after resource creation or update, using the assignment's authorized managed identity. Existing noncompliant resources require remediation tasks. Deny blocks requests that violate the policy rule, and initiatives group related policies for assignment at scale.
- **Defense in depth** emerges from layering these controls: identity restricts who can access resources, scopes determine where policies apply, and policy enforces what configurations are allowed—together creating comprehensive security posture.

## Recommended next steps

Build on this foundation by exploring advanced governance patterns for enterprise AI platforms. Implement Azure Private Link to eliminate public internet exposure for AI services, reducing attack surface for workloads processing sensitive data. Integrate Microsoft Defender for Cloud to continuously assess security posture and receive recommendations aligned with Azure Security Benchmark. Explore Azure Policy initiatives for AI workloads that bundle common requirements into reusable policy sets, or investigate policy-as-code workflows using Azure DevOps or GitHub Actions that version control policy definitions alongside infrastructure.

Continue learning with these resources that extend the security concepts you've practiced:

- [Implement network isolation for Azure Machine Learning](/azure/machine-learning/how-to-network-isolation-planning): Configure virtual networks and private endpoints for production AI workloads
- [Azure landing zones for AI](/azure/cloud-adoption-framework/scenarios/ai): Enterprise-scale reference architectures combining governance, networking, and identity patterns


