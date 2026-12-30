::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=36f6e199-15f4-4fa1-ae1e-444ed9f230a7]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Production agent systems require architectural patterns that go beyond basic request-response loops. Stateful agentic loops manage complex run lifecycles, implement multi-pass reasoning through reflection cycles, architect persistent session state, and enable workflow branching through fork-based patterns. As Microsoft Foundry introduces the Agents v2 Responses API, understanding both generations—and the migration path between them—is essential for building durable production systems.

You explored how the run status taxonomy determines agent behavior in Agents v1—handling `requires_action` for tool submission, using documented error details to guide recovery, and implementing loop termination conditions. You then learned how synchronous calls to the Foundry Responses API return response objects without a v1-style polling loop. Check the returned status and output; background responses are asynchronous and have a status lifecycle.

Reflection cycles transform single-pass generation into iterative refinement, with plan-then-act and act-then-reflect patterns providing structured approaches to complex reasoning tasks—in both v1 (thread message injection) and v2 (`previous_response_id` chaining).

Agents v1 service threads retain message history in service-managed storage. External persistence can support application-owned metadata, indexing, analytics, or audit records. In Agents v2, conversation-based history and `previous_response_id` chaining provide context-management options, and preview Memory can support some cross-session needs. Use external storage when your application requires its own records or controls; `store=False` alone doesn't guarantee zero data retention.

Fork-based session patterns enable exploring alternative reasoning paths from shared checkpoints. In v2, `previous_response_id` forks avoid application-managed serialization for response chaining. Background mode lets an application track branch responses asynchronously but doesn't guarantee that the service schedules them in parallel.

The migration unit gives you a structured path from v1 to v2: update packages, split the client, migrate agent creation to named versioned assets, use synchronous responses where appropriate, and adapt tool handling from `requires_action` to output item iteration.

**Key architectural decisions from this module:**

- **Run status handling** determines production robustness in v1—handle each v1 run state with an appropriate recovery strategy; synchronous v2 responses don't use v1 polling but still expose response statuses, while background responses require status tracking
- **Reflection depth** is task-specific—set iteration limits using evaluation rather than assuming a default; `previous_response_id` chaining supports v2 reflection patterns
- **Context management strategy** differs by generation—v1 threads provide service-managed history, while v2 offers conversations, `previous_response_id` chains, and `store=False` for responses that shouldn't be stored for later retrieval
- **Fork branching** in v2 can avoid application-managed serialization with `previous_response_id`; use conversation duplication when each branch needs its own conversation history
- **Migration planning** requires timeline consideration—Agents v1 retires March 31, 2027; review current tool availability and update integrations as needed, including Azure Functions, Web Search, and A2A

The patterns you implemented support Contoso Capital's production multi-agent platform. The same architectural principles apply to any production agent system requiring persistent state, complex reasoning, and workflow flexibility.

## Learn more

- [Microsoft Foundry Agent Service documentation](/azure/foundry/agents/overview)

::: zone-end
