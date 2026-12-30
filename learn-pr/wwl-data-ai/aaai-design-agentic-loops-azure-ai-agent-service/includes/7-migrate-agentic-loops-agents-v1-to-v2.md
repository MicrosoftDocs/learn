::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=1088e655-0f29-4129-aec6-015347452aef]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

You've spent the preceding units learning v1 production patterns and v2 equivalents side by side. This unit brings it together as a structured migration guide. You'll update SDK packages, rewrite client initialization, migrate each API surface, and verify the result—with side-by-side code for every major change.

> [!NOTE]
> A [migration tool](https://aka.ms/agent/migrate/tool) is available to help automate this migration. It migrates code constructs such as agent definitions, thread creation, message creation, and run creation. It doesn't migrate state data (past runs, threads, or messages). Use the tool for initial code conversion, then apply the production patterns in this guide for the loop and tool handling changes.

## Understand the migration scope and timeline

Agents v1 (the `azure-ai-agents` SDK with `AgentsClient`) retires **March 31, 2027**. Plan your migration with enough lead time to test production workloads—the migration tool automates most code changes, but production verification takes time.

High-level migration steps:

1. Update SDK packages
2. Update client initialization
3. Migrate agent creation to versioned agents
4. Migrate threads and message creation to conversations
5. Migrate runs and polling to responses
6. Migrate tool handling from `requires_action` to output item iteration
7. Verify behavior and retire v1 code paths

## Update SDK packages and client initialization

### SDK packages

Replace the v1 package with the v2 package:

**Before (Agents v1):**
```bash
pip install azure-ai-agents
pip install azure-identity
```

**After (Agents v2):**
```bash
pip install "azure-ai-projects>=2.3.0"
pip install azure-identity
```

> [!IMPORTANT]
> The current migration guide uses `azure-ai-projects>=2.3.0` for this migration. Check the supported version for your project, then update the affected package, imports, and API calls as needed.

### Client initialization

The single-client architecture changes to a split client architecture.

**Before (Agents v1):**
```python
from azure.ai.agents import AgentsClient
from azure.identity import DefaultAzureCredential

agents_client = AgentsClient(
    endpoint=os.environ["PROJECT_ENDPOINT"],
    credential=DefaultAzureCredential(),
)
```

**After (Agents v2):**
```python
from azure.ai.projects import AIProjectClient
from azure.identity import DefaultAzureCredential

project = AIProjectClient(
    endpoint=os.environ["PROJECT_ENDPOINT"],
    credential=DefaultAzureCredential(),
)
openai = project.get_openai_client()
```

Use `project` for all agent creation and versioning. Use `openai` for all conversations and responses.

## Migrate agent creation and versioning

Agents are no longer created per-request with a GUID-based ID. They're now **named, versioned assets** created once and referenced by name.

**Before (Agents v1):**
```python
agent = agents_client.create_agent(
    model="gpt-4.1",
    name="investment-analyst",
    instructions="You are an expert investment analyst for Contoso Capital.",
    tools=[{"type": "function", "function": market_data_schema}],
)
# agent.id = "asst_abc123..." (GUID used in all subsequent calls)
```

**After (Agents v2):**
```python
from azure.ai.projects.models import PromptAgentDefinition, FunctionTool

agent = project.agents.create_version(
    agent_name="investment-analyst",
    definition=PromptAgentDefinition(
        model="gpt-4.1",
        instructions="You are an expert investment analyst for Contoso Capital.",
        tools=[FunctionTool(market_data_schema)],
    ),
)
# agent.name = "investment-analyst" (used in all subsequent calls)
# agent.version = "1" (auto-assigned)
```

In production, call `create_version()` during deployment, not on every request. Reference the agent by name in response calls.

## Migrate threads and runs to conversations and responses

This section covers the most significant code changes: thread creation, message injection, run creation, and the polling loop.

### Thread creation to conversation creation

**Before (Agents v1):**
```python
thread = agents_client.threads.create()
agents_client.messages.create(
    thread_id=thread.id,
    role="user",
    content="Analyze MSFT",
)
```

**After (Agents v2):**
```python
conversation = openai.conversations.create()
# Initial input is passed directly in responses.create()—see below
# Or add items to the conversation explicitly:
openai.conversations.items.create(
    conversation_id=conversation.id,
    items=[
        {
            "type": "message",
            "role": "user",
            "content": "Analyze MSFT",
        }
    ],
)
```

### Run creation and polling to response creation

The v1 polling loop is replaced by a synchronous response call for the common request path.

**Before (Agents v1):**
```python
run = agents_client.runs.create_and_process(
    thread_id=thread.id,
    agent_id=agent.id,
)

# Status polling loop
while run.status in ("queued", "in_progress"):
    time.sleep(1)
    run = agents_client.runs.get(thread_id=thread.id, run_id=run.id)

if run.status == "completed":
    messages = list(agents_client.messages.list(thread_id=thread.id))
    result = messages[0].text_messages[0].text.value
elif run.status == "failed":
    print(f"Run failed: {run.last_error.code}: {run.last_error.message}")
```

**After (Agents v2):**
```python
response = openai.responses.create(
    input="Analyze MSFT",
    conversation=conversation.id,
    extra_body={
        "agent_reference": {
            "name": "investment-analyst",
            "type": "agent_reference",
        }
    },
)

# Inspect the response status; synchronous calls don't use the v1 polling loop
if response.status in ("failed", "incomplete"):
    raise RuntimeError(f"Response ended with status {response.status}")

for item in response.output:
    if item.type == "message":
        for part in item.content:
            if hasattr(part, "text"):
                result = part.text
```

The v1 `RunStatus` taxonomy doesn't define the Responses API. A response has its own `status`, which can be `completed`, `failed`, `in_progress`, `cancelled`, `queued`, or `incomplete`. Synchronous calls don't use a v1 polling loop, but inspect the returned status and handle `failed` or `incomplete` responses as well as request exceptions. For background responses, poll while the status is `queued` or `in_progress` and handle the terminal status.

## Migrate tool handling

### Handle requires_action loops with output items

The v1 tool submission pattern—polling for `requires_action`, calling `submit_tool_outputs_and_poll()`—is replaced by iterating output items.

**Before (Agents v1):**
```python
run = agents_client.runs.create_and_process(thread_id=thread.id, agent_id=agent.id)

while run.status == "requires_action":
    tool_calls = run.required_action.submit_tool_outputs.tool_calls
    tool_outputs = []
    for tool_call in tool_calls:
        result = execute_tool(tool_call.function.name, tool_call.function.arguments)
        tool_outputs.append({"tool_call_id": tool_call.id, "output": result})
    run = agents_client.runs.submit_tool_outputs_and_poll(
        thread_id=thread.id,
        run_id=run.id,
        tool_outputs=tool_outputs,
    )
```

**After (Agents v2):**
```python
import json

def run_with_tools(conversation_id, user_input, agent_name):
    response = openai.responses.create(
        input=user_input,
        conversation=conversation_id,
        extra_body={"agent_reference": {"name": agent_name, "type": "agent_reference"}},
    )

    tool_outputs = []
    for item in response.output:
        if item.type == "function_call":
            result = execute_tool(
                item.name,
                json.loads(item.arguments),
            )
            tool_outputs.append({
                "type": "function_call_output",
                "call_id": item.call_id,
                "output": json.dumps(result),
            })

    if tool_outputs:
        response = openai.responses.create(
            input=tool_outputs,
            previous_response_id=response.id,
            extra_body={"agent_reference": {"name": agent_name, "type": "agent_reference"}},
        )

    return response
```

### Tool availability changes

Several tools changed availability between v1 and v2. Review this table before migrating:

| Tool | Agents v1 (classic) | Agents v2 (new) |
|---|---|---|
| Azure AI Search | GA | GA |
| Code Interpreter | GA | GA |
| File Search | GA | GA |
| Function | GA | GA |
| Grounding with Bing Search | GA | GA |
| MCP | Preview | **GA** |
| OpenAPI | GA | GA |
| **Azure Functions** | **GA** | **GA** |
| **Web Search** | Not available | **GA** |
| **Image Generation** | Not available | **Public preview** |
| **Agent to Agent (A2A)** | Not available | **GA** (`a2a_preview` remains in preview) |
| Connected Agents | Preview | Removed—use Workflow and A2A tool |
| Browser Automation | Preview | Preview |
| Computer Use | Preview | Preview |

> [!IMPORTANT]
> Azure Functions is available in the new Agent Service. If your v1 agents use Azure Functions, review and update the integration and calling configuration for the new experience. See the [Azure Functions integration](/azure/foundry/agents/how-to/tools/azure-functions) and the [migration guide](/azure/foundry/agents/how-to/migrate).

## Verify the migration

After updating your code, run through this verification checklist before promoting to production:

1. **Package imports compile**—no `azure.ai.agents` imports remain in migrated files
2. **Agent creation succeeds**—`create_version()` returns an object with `name` and `version` fields
3. **Conversation creation succeeds**—`openai.conversations.create()` returns a conversation with an `id` starting with `conv_`
4. **Single-turn response works**—`responses.create()` returns output items with at least one message item
5. **Tool calls execute**—if your agent uses function tools, confirm tool call items appear in `response.output` and results are submitted correctly
6. **Multi-turn context retained**—send two responses to the same conversation and confirm the agent references the first response in the second
7. **Error handling works**—force an error (invalid input or model overload) and confirm your `try/except` catches it correctly

### Common migration mistakes

| Mistake | Symptom | Fix |
|---|---|---|
| Calling `conversations.create()` on the project client | `AttributeError: 'AIProjectClient' has no attribute 'conversations'` | Use `project.get_openai_client().conversations.create()` |
| Writing a `requires_action` polling loop | Loop never triggers | Remove the loop—v2 has no `requires_action` |
| Passing GUID `agent_id` where name is expected | `404 Not Found` | Pass `agent.name` string, not `agent.id` |
| Not iterating `response.output` for function calls | Tools appear to do nothing | Check for `function_call` items and submit `function_call_output` items |
| Treating every unsuccessful response as an exception | Failed or incomplete response status | Inspect `response.status` and handle noncompleted results |

## Summary

- **SDK and client changes** are the first migration step—use the package version specified in the migration guide for your project, and replace the single `AgentsClient` with `AIProjectClient` (admin) plus `project.get_openai_client()` (runtime).
- **Agent creation** moves from GUID-based `create_agent()` to named, versioned `create_version()`—agents become durable Foundry assets, not per-request objects.
- **Synchronous responses don't use the v1 polling loop**—inspect the Responses API status and handle `failed` or `incomplete` results; background responses still have a status lifecycle.
- **Tool handling** moves from `requires_action` + `submit_tool_outputs_and_poll()` to iterating `response.output` for `function_call` items and passing `function_call_output` results as input to the next response.
- **Tool availability changes require migration checks**—Azure Functions is available in the new Agent Service; Web Search and A2A are GA, Image Generation is in public preview, and `a2a_preview` remains in preview.

::: zone-end
