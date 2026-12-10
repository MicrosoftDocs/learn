The decision to use Azure AI Gateway starts with a governance need, not a particular number of models. Even one shared deployment can require coordinated access, consumption controls, and visibility.

## Evaluate your requirements

| Your requirement | Why Azure AI Gateway might fit | What to validate |
| --- | --- | --- |
| Several applications need approved models. | Shared provider connections and aliases separate application-facing names from backends. | Supported API formats and behavior for each model and application. |
| Agents need tools from several services. | Federated MCP servers expose approved tools through shared endpoints. | Tool selection, side effects, and backend permissions. |
| Teams need fair access to shared capacity. | Consumption policies provide centralized controls. | How you identify callers and allocate quotas or estimated spend. |
| Platform teams need consistent visibility. | Gateway telemetry helps investigate model and tool requests. | Destination configuration, data handling, and application-level quality measures. |
| Backends require private connectivity. | Gateway networking options support controlled connectivity. | Regional support, network design, and backend reachability. |

You don't need every capability to justify adoption. Identify the problem you're solving and verify that the gateway meets it without introducing unnecessary operational complexity.

## Consider simpler or complementary approaches

Consider direct provider access for a limited experiment where you don't yet need shared governance. You still need to secure credentials, understand consumption, and follow your organization's policies. Direct access isn't a way to avoid governance requirements.

Choose Azure API Management when the primary requirement is comprehensive API lifecycle management, such as publishing business APIs, organizing API products, and supporting developer onboarding. Its AI gateway capabilities remain supported.

Use both products when your organization needs API lifecycle management and dedicated model and tool governance. For example, retain an order-processing API in Azure API Management and expose selected agent tools through Azure AI Gateway. Existing AI workloads in Azure API Management don't have to migrate simply because you adopt Azure AI Gateway for a new workload.

Reassess the fit if your application depends on a model API or behavior the gateway doesn't support. A model alias doesn't eliminate compatibility requirements.

## Account for trade-offs

A shared gateway moves configuration and governance into a common service. Plan ownership for provider connections, identity rules, policies, and changes. Include the gateway in your application's dependency and performance testing.

Most importantly, route the intended traffic through it. A policy can't govern a request that bypasses the gateway and calls the provider directly.

## Apply the criteria to your organization

Return to the support assistant scenario:

- Teams repeat credentials and controls across applications.
- Developers need stable model names while platform teams evaluate backends.
- Agents need approved tools with explicit permissions.
- Administrators need shared consumption visibility and controls.

These needs make Azure AI Gateway a candidate for evaluation. Start with one representative model and a limited tool set. Test compatibility, permissions, policy outcomes, network paths, and telemetry before extending the approach.

> [!NOTE]
> TODO: Before publication, verify the current regional availability and feature status for the capabilities described in this draft against the product documentation. This module doesn't assume a particular pricing tier or availability status.

For planning details, see [Regional availability and scaling](https://ai.gateway.azure.com/docs/regions-and-scaling) and [Compare Azure AI Gateway and Azure API Management](/azure/ai-gateway/compare-api-management-service).
