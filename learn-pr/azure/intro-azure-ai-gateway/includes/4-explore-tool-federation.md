Your support assistant needs more than a model response. It might need to retrieve an order from one service and create a ticket in another. Giving each agent separate connections to every tool service makes discovery, credentials, and access controls harder to manage consistently.

Azure AI Gateway can combine tools behind a shared Model Context Protocol (MCP) endpoint.

## Understand federation

A federated MCP server combines tools from backend services behind one MCP endpoint. Backends can include:

- Remote MCP servers.
- APIs described with OpenAPI.
- Built-in connectors.

The agent connects to the gateway endpoint to discover and invoke the tools made available there. The gateway connects to the backend services using the configured authentication.

Federation changes how tools are exposed and governed; it doesn't merge the underlying business systems. An order lookup and a ticket update remain separate backend operations with their own behavior and permissions.

## Curate tools, not just connections

A tool describes an operation and its expected inputs. Some tools only read data. Others create, update, or delete it.

When you decide which tools to publish, evaluate:

- Purpose: Does the agent need this operation to complete its intended task?
- Effect: Can the operation change business data or trigger a workflow?
- Scope: Which callers should be able to discover and invoke it?
- Backend permissions: What can the configured backend identity do?

For your assistant, an order lookup might be appropriate for a broad support audience. A refund operation needs a separate access decision because it changes business state. Publishing tools through one endpoint isn't a reason to grant every caller every operation.

## Distinguish caller access from backend authorization

Authorization to call the gateway and authorization at the backend are separate relationships.

With a shared backend connection, authorized callers use the permissions of that connection. Don't assume the backend automatically receives or enforces the signed-in user's permissions. Review the authentication options for your backend and choose the identity model deliberately.

Apply least privilege to the backend connection and to the tools you expose. Your application and backend remain responsible for their business rules and any required approval workflow.

For more information, see [Federate tool servers](https://ai.gateway.azure.com/docs/toolservers/federate-tool-servers) and [Azure AI Gateway concepts](/azure/ai-gateway/concepts).
