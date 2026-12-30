In this module, you explored patterns for building MCP servers for Northwind Health's workload, including Azure resource access with managed identity, circuit-breaker protection, dynamic routing across instances, and semantic versioning governance.

Choose a hosting platform based on workload latency, scaling, and cost requirements. Azure Container Apps provides serverless scaling for variable load patterns. Azure Functions can fit workloads with infrequent invocations, but compare total costs for your workload. AKS provides cluster-level availability commitments, not guarantees of application latency. A managed identity lets a server access supported Azure resources without managing credentials; configure caller authentication and compliance controls separately. When configured, hosting-platform authentication can validate incoming requests before they reach your MCP handler.

Reliability patterns handle downstream failures gracefully. Exponential backoff with jitter retries transient errors while reducing the risk of overwhelming recovering services. Circuit breakers detect repeated failures and fail fast, returning structured fallback responses that agents can incorporate into their clinical guidance. An optional health endpoint can report dependency and circuit-breaker status; configure monitoring, alerting, and scaling actions separately.

Dynamic routing distributes load across tool instances based on current performance and deployment strategy. An application-owned registry can maintain instance endpoints, semantic versions, health status, and latency metrics. A separately implemented component can aggregate telemetry and update the registry for custom routing logic. Latency-based routing selects an instance according to its recent performance, and weighted routing can implement canary deployments. Capability-based routing can filter instances by version so the selected endpoint supports the requested features.

Governance workflows help manage tool evolution and compatibility. Semantic versioning communicates compatibility impact through version numbers—MAJOR for incompatible changes, MINOR for backward-compatible additions, and PATCH for bug fixes. A CI/CD pipeline can validate compatibility before deployment by querying an application-owned registry for dependencies. Deprecation workflows can define a migration period, log warnings on deprecated tool invocations, track affected consumers, and return migration guidance after the policy's sunset date.

These patterns give your team a repeatable way to evolve MCP tools while reducing the risk of breaking deployed agents. New capabilities can ship through MINOR versions that agents adopt on their own schedule. Use a MAJOR version for incompatible changes, and validate compatibility with affected consumers before deployment. Latency-based routing and canary weights can adapt traffic distribution as your infrastructure changes.

## Learn more

- [Model Context Protocol specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [Azure Managed Identity documentation](/entra/identity/managed-identities-azure-resources/overview)
- [Azure Container Apps documentation](/azure/container-apps/overview)
- [Semantic Versioning specification](https://semver.org/)
- [Circuit Breaker pattern](/azure/architecture/patterns/circuit-breaker)
- [Retry pattern with exponential backoff](/azure/architecture/patterns/retry)
