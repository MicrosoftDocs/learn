Azure AI Gateway is a fully managed service that governs how AI applications, agents, and users access models and tools across providers. Instead of connecting each application directly to every backend, you direct supported requests through gateway runtime endpoints.

The gateway becomes a shared point of control. Platform teams manage backend connections and governance while application teams consume approved capabilities. You don't operate the gateway infrastructure yourself.

## Understand where the gateway fits

An AI application can need two distinct kinds of access:

- Model inference: Send a prompt or other supported input to a deployed model and receive its output.
- Tool access: Discover and invoke operations exposed through Model Context Protocol (MCP), such as looking up an order or creating a support ticket.

Azure AI Gateway can govern both types of traffic. It connects to existing models and tools; registering a model doesn't deploy or train a new one. It also isn't the agent itself. Your application or agent still determines how to use model responses and when to request tools.

For example, your support assistant can call an approved chat model through a gateway model alias and use a gateway MCP endpoint to reach approved support tools. The gateway handles the configured controls around those requests. Your application still owns the support workflow.

## Separate configuration from runtime traffic

The management interface is where you configure providers, aliases, tools, and policies. Runtime endpoints are where applications send model and tool requests.

These access paths have different permissions. Permission to configure a gateway doesn't automatically grant permission to invoke its models or tools.

Gateway controls apply to requests that use the gateway. Merely registering a model doesn't govern applications that continue calling the provider directly. Include application routing and backend access paths in your governance design.

## Distinguish Azure AI Gateway from Azure API Management

Azure AI Gateway is a dedicated product, not another name for AI gateway capabilities in Azure API Management.

| Area | Azure AI Gateway | Azure API Management |
| --- | --- | --- |
| Primary purpose | Govern AI model and tool traffic. | Manage APIs throughout their lifecycle. |
| Core management concepts | Providers, registered models, model aliases, and MCP servers with tools. | APIs, operations, products, and subscriptions. |
| Azure resource type | `Microsoft.ApiManagement/aigateways` | `Microsoft.ApiManagement/service` |
| Management experience | Dedicated Azure AI Gateway portal, command-line tools, and management APIs. | Azure portal and API Management tools and management APIs. |

Both products belong to the same product family and share a resource provider, but they use distinct resource types and management models. You can keep business APIs in Azure API Management and use Azure AI Gateway for model and tool traffic.

For more information, see [What is Azure AI Gateway?](https://ai.gateway.azure.com/docs/what-is-ai-gateway) and [Compare Azure AI Gateway and Azure API Management](/azure/ai-gateway/compare-api-management-service).
