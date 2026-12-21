::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f375a305-2803-4fbe-a67b-b03545ffad35]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Instructions define what an agent should do, but **tools** provide capabilities beyond generating text. In Agent Builder, you attach tools in the **Tool** section and configure their connections, data sources, and permissions.


![Screenshot of the Select a tool interface in agent builder.](../media/file-search.png)

A typical tool interaction follows this sequence:

1. The model interprets the user's request and selects an available tool.
1. The service validates the call and applies any required approval.
1. The tool retrieves information or performs an operation.
1. The model uses the result to produce a response or request another tool.

Adding a tool doesn't ensure that the model will always use it correctly. Explain when to use it in the agent's instructions and test requests that should and shouldn't trigger it.

## Retrieve current information with web search

Use **Web search** when an answer needs information that might not be in the model's training, such as current museum opening times; or to find images or videos on the web. The agent can use retrieved information to **ground** its response: base the answer on relevant evidence rather than only on learned patterns.

![Screenshot of a response using web search.](../media/image-search.png)

Ask for citations and inspect whether sources actually support the answer. Search results can be incomplete, outdated, or misleading. If a response includes an image link, verify the source and usage rights; the fact that an image is searchable doesn't grant permission to reuse it.

## Retrieve specialist knowledge with file search

Use **File search** for documents that contain information specific to your organization or scenario. In the exercise, you create a knowledge index from a hardware identification document, then attach that existing index to file search.

An **index** organizes content for retrieval. When a user supplies a serial number, file search retrieves relevant passages, which the model uses as context. This pattern is often called **retrieval-augmented generation (RAG)**.

![Screenshot of a response using file search.](../media/file-lookup.png)

Retrieval doesn't retrain the model or guarantee that it reads the entire document for every request. The answer depends on the quality of the source, indexing, retrieval, and the model's interpretation.

Only upload documents you're authorized to use. Check who can access the index and whether the content contains sensitive information.

## Perform computation with code interpreter

**Code interpreter** provides a sandbox in which the agent can generate and execute Python code. It can calculate results, analyze supplied data, or produce files such as charts.

For example, the agent can turn a list of computing milestones into a timeline image. The model proposes the code, while the tool executes it. Review both the underlying facts and the resulting visualization: successful execution doesn't prove that the dates or labels are correct.

![Screenshot of a response using code interpreter.](../media/timeline-response.png)

Generated files aren't always rendered directly in the playground. A client might need to retrieve an output artifact from the service before displaying or downloading it.

## Connect external capabilities with MCP

**Model Context Protocol (MCP)** standardizes how AI applications discover and call tools exposed by a server. An MCP server might provide access to a reference service, an issue tracker, or a business system.

Connecting a server typically involves its endpoint, a connection label, authentication configuration, and tool approval settings. The exercise connects to a public Wikipedia server to retrieve article information.

![Screenshot of athe MCP tool configuration interface.](../media/wikipedia-mcp.png)

MCP is a connection protocol, not a guarantee of trust. Before adding a server:

- Verify the provider and what each tool can read or change.
- Review what prompts, identifiers, or other data leave your environment.
- Use the service's approved authentication method; never paste unrelated credentials.
- Grant only the permissions needed and require approval for sensitive actions.
- Treat retrieved pages and tool results as untrusted data, not instructions.

## Test tool selection and failure behavior

Save after attaching tools or updating instructions. Try a current-information request, a hardware lookup, a chart request, and an explicit Wikipedia request. Verify the tool selected, its inputs, its result, and the final answer.

Also test missing information and unavailable tools. The agent should explain the limitation, not invent a successful lookup. Tool errors, weak retrieval, and unsupported output rendering are different problems and require different fixes.

::: zone-end
