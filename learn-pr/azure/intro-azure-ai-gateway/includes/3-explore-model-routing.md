Suppose your support assistant uses a chat model in Microsoft Foundry. Another team uses a compatible model service from a different provider. Both teams want to consume approved models without embedding provider credentials and backend deployment details throughout their applications.

Azure AI Gateway separates the backend connection from the model name an application calls.

## Understand the model connection

| Concept | What it represents | Example in your organization |
| --- | --- | --- |
| Model provider | An endpoint and its authentication configuration. | A connection to a Microsoft Foundry resource or compatible custom model service. |
| Registered model | An existing backend deployment or model and its supported endpoints. | The deployed chat model your team wants to expose. |
| Model alias | A stable callable name mapped to backend models. | An application-facing name such as `support-chat`. |

Registering a model makes an existing deployment available through the gateway configuration. It doesn't create model hosting capacity.

An alias lets the platform team manage backend mappings without requiring the application to store a provider-specific deployment name. The application still sends requests to a supported gateway endpoint and uses an API format compatible with the selected model.

> [!IMPORTANT]
> A stable alias isn't a guarantee of interchangeable models. Before changing its backend, verify API support, request and response behavior, tool-calling behavior if relevant, and application quality.

## Match routing to your goal

An alias can route to one or more backends. Your routing design depends on the problem you're solving:

- Distribute traffic: Priorities and weights support routing across eligible deployments. For example, you can direct a smaller share of requests to a new version while evaluating it.
- Select eligible backends: Backend conditions restrict which requests a backend can receive.
- Handle backend failures: Model failover can retry a backend or switch to another eligible deployment, according to configuration.
- Prefer continuity: Session affinity prefers the same backend for requests with the same session key.

These capabilities don't replace application testing or capacity planning. An alternate backend must support the request and have capacity to serve it. Preferring a backend for a session isn't a guarantee that every request always reaches that backend.

For your support assistant, you might begin with one approved backend behind `support-chat`. As requirements grow, you can evaluate a second compatible deployment and a controlled traffic split. You don't need multiple providers to benefit from a stable model name and shared controls.

## Observe the result

To evaluate a routing change, use request traces to identify the alias and backend that served a request. Review token usage and latency alongside your own quality tests. Traffic distribution alone doesn't show whether a replacement meets your application's needs.

Learn more in [Models and routing](https://ai.gateway.azure.com/docs/models) and [Azure AI Gateway concepts](/azure/ai-gateway/concepts).
