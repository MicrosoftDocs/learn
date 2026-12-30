::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=bec1b8e4-d2d9-447d-9884-53d0d918cac4]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Unit 2 covered the Agents v1 run lifecycle in depth—eight status values, polling loops, tool output submission. That model works well, but the Foundry Agents v2 Responses API is a different design with a simpler execution model and a modernized SDK. Before applying production patterns in Units 4–6, you need to understand how the v2 model maps to what you already know.

## Map Agents v2 runtime components to Agents v1 concepts

Agents v2 uses three runtime components: **agents**, **conversations**, and **responses**. Each maps directly to a v1 concept, but with meaningful behavioral differences.

| Agents v1 | Agents v2 | Key difference |
|-----------|-----------|----------------|
| Assistant / agent (GUID-based) | Agent (name + version) | Agents are now named, versioned assets stored in Foundry—not ephemeral GUIDs |
| Thread (messages only) | Conversation (items) | Conversations store messages, tool calls, tool outputs, and other data as typed items |
| Run (async, polled) | Response (synchronous or background) | Synchronous responses return without v1 polling; response status can be `completed`, `failed`, or `incomplete`. Background responses have an asynchronous status lifecycle. |
| Message | Item | Items are typed: message, function_call, function_call_output, and others |

The most significant conceptual shift is the run → response change. In v1, you create a run and poll its status until it reaches `completed`, `requires_action`, or a terminal state. A Responses API object has its own status: a synchronous call can return `completed`, `failed`, or `incomplete`, so inspect the status rather than assuming every unsuccessful result raises an exception. Synchronous calls don't use the v1 polling loop. Background responses are asynchronous and can remain `queued` or `in_progress` before reaching a terminal status.

## Initialize the split client architecture

Agents v1 used a single `AgentsClient` for everything. Agents v2 splits responsibilities across two clients:

- **Project client** (`AIProjectClient`): creates and versions agents, manages agent definitions. This client is the admin plane.
- **OpenAI client** (obtained from the project client): creates conversations and generates responses. This client is the runtime plane.

```python
import os
from azure.identity import DefaultAzureCredential
from azure.ai.projects import AIProjectClient

# Initialize the project client
project = AIProjectClient(
    endpoint=os.environ["PROJECT_ENDPOINT"],
    credential=DefaultAzureCredential(),
)

# Obtain the OpenAI client from the project client
openai = project.get_openai_client()
```

> [!IMPORTANT]
> In Python, use the OpenAI client returned by `project.get_openai_client()` for conversations and responses. The migration guide documents an `AttributeError` when `conversations.create()` is called on the project client; use the OpenAI client for that call.

## Implement the v2 core agent loop

With both clients initialized, the core agent loop follows a clean four-step pattern: create an agent version, create a conversation, generate a response, and read the output.

```python
from azure.ai.projects.models import PromptAgentDefinition

# Step 1: Create a versioned agent (use project client)
agent = project.agents.create_version(
    agent_name="investment-analyst",
    definition=PromptAgentDefinition(
        model="gpt-4.1",
        instructions=(
            "You are an expert investment analyst for Contoso Capital. "
            "Analyze stocks using provided market data tools."
        ),
    ),
)

# Step 2: Create a conversation (use openai client)
conversation = openai.conversations.create()

# Step 3: Generate a response (use openai client)
response = openai.responses.create(
    input="Analyze MSFT and provide a buy/hold/sell recommendation.",
    conversation=conversation.id,
    extra_body={
        "agent_reference": {
            "name": agent.name,
            "type": "agent_reference",
        }
    },
)

# Step 4: Read output items
for item in response.output:
    if item.type == "message":
        for part in item.content:
            if hasattr(part, "text"):
                print(part.text)
```

Agents are durable assets in Foundry—you create a version once and reuse it by name across many response calls. In production, you typically call `create_version()` during deployment, not on every request.

## Handle tool call output items

In v1, when an agent needed a tool, the run entered `requires_action` and you submitted outputs via `submit_tool_outputs_and_poll()`. In v2, function calls appear as items in `response.output`. You iterate the output, find `function_call` items, execute the functions locally, then generate a new response with the results as input.

```python
import json

def run_agent_with_tools(conversation_id, user_input, agent_name):
    """Run one agent turn, handling any function calls in the response."""
    response = openai.responses.create(
        input=user_input,
        conversation=conversation_id,
        extra_body={
            "agent_reference": {
                "name": agent_name,
                "type": "agent_reference",
            }
        },
    )

    # Iterate output items to find function calls
    function_outputs = []
    for item in response.output:
        if item.type == "function_call":
            result = execute_tool(
                item.name,
                json.loads(item.arguments)
            )
            function_outputs.append({
                "type": "function_call_output",
                "call_id": item.call_id,
                "output": json.dumps(result),
            })

    # If there were function calls, submit results and get the final response
    if function_outputs:
        response = openai.responses.create(
            input=function_outputs,
            previous_response_id=response.id,
            extra_body={
                "agent_reference": {
                    "name": agent_name,
                    "type": "agent_reference",
                }
            },
        )

    return response
```

The key difference from v1 is that synchronous responses don't use a run-status polling loop. Check the response status and process output items when the response is `completed`; handle `failed` or `incomplete` results separately. Background responses have a status lifecycle that you can retrieve and track.

## Choose a context management strategy

Agents v2 provides three context management strategies, each suited to different scenarios.

**Conversation-based (server-managed history):** The service stores items in the conversation object. Reference the same `conversation.id` across response calls to provide conversation history for later responses. If the history exceeds the model's supported context size, the service can truncate the input, so the model might not receive every stored item. This scenario is the closest equivalent to v1 threads.

```python
# All responses use the same conversation_id—history is managed server-side
response1 = openai.responses.create(input="Analyze MSFT", conversation=conversation.id, ...)
response2 = openai.responses.create(input="Now compare to GOOG", conversation=conversation.id, ...)
```

**`previous_response_id` chaining (stateless):** No conversation object is needed. Pass the ID of the previous response to carry forward context. Each response stores its own history, and you chain them by reference. This scenario gives you more control over context without a persistent conversation object.

```python
# Stateless chaining—no conversation needed
response1 = openai.responses.create(input="Analyze MSFT", ...)
response2 = openai.responses.create(
    input="Now compare to GOOG",
    previous_response_id=response1.id,
    ...
)
```

**`store=False` (don't store the response):** This setting prevents the response from being stored for later retrieval. It doesn't by itself guarantee zero data retention. You must carry forward the conversation context yourself by passing previous output items as input to the next request. Review the service's current data-retention terms for your requirements.

| Strategy | Server stores history | Control over what's retained | Use when |
|---|---|---|---|
| Conversation | Yes | Service manages | Long-lived sessions, debugging, cross-session continuity |
| `previous_response_id` | Yes (per response) | You control the chain | Stateless flows, flexible branching |
| `store=False` | Response isn't stored for later retrieval | Full control | Requests that manage context explicitly, subject to applicable data-retention requirements |

> [!NOTE]
> If a conversation exceeds the model's context window, the service can truncate input for a response without modifying the conversation itself. For high-value content that must remain available, store it as application data and reintroduce it when appropriate.

## Apply streaming and background execution modes

Agents v2 supports streaming and a **background mode** for long-running tasks. Responses are synchronous by default; background responses run asynchronously and have a status lifecycle.

**Background mode** runs the agent asynchronously and returns immediately. Use it for tasks that may take minutes, such as image generation, deep research, or complex code execution. Poll the response status by ID until it completes.

```python
# Launch a long-running agent task in background mode
response = openai.responses.create(
    input="Generate a comprehensive equity research report for MSFT covering 2020-2025.",
    conversation=conversation.id,
    background=True,
    extra_body={
        "agent_reference": {
            "name": "research-analyst",
            "type": "agent_reference",
        }
    },
)

# Poll until the response reaches a documented terminal status
import time
terminal_statuses = ("completed", "failed", "cancelled", "incomplete")
while response.status not in terminal_statuses:
    time.sleep(2)
    response = openai.responses.retrieve(response.id)

# Handle terminal results instead of treating every stopped poll as success
if response.status != "completed":
    raise RuntimeError(f"Background response ended with status {response.status}")

# Read final output
for item in response.output:
    if item.type == "message":
        for part in item.content:
            if hasattr(part, "text"):
                print(part.text)
```

Background mode also supports disconnect/reconnect: store the `response.id` and retrieve it from any process or instance. This approach complements the session state patterns from Unit 5—background responses are naturally resumable.

**Decision guide:**

| Mode | When to use |
|---|---|
| Synchronous (default) | Backend workflows, short-to-medium tasks |
| Streaming | User-facing applications, real-time output display |
| Background | Long-running tasks (minutes), disconnect/reconnect scenarios |

## Summary

- **Three runtime components** map v1 to v2: agents (name + version) replace GUID-based agents; conversations (typed items) replace threads (messages only); synchronous responses replace the v1 polling loop while their status still needs checking.
- **Split client architecture** is the first code change in any v2 migration—use `AIProjectClient` for agent admin and `project.get_openai_client()` for all conversations and responses.
- **Tool call handling** moves from a `requires_action` polling loop to explicit output item iteration—find `function_call` items in `response.output`, execute locally, and submit results as `function_call_output` items to the next response call.
- **Context management** offers three strategies: conversation-based (server-managed history), `previous_response_id` chaining (flexible response history), and `store=False` (the response isn't stored for later retrieval, but this setting alone doesn't guarantee zero data retention).
- **Background mode** enables long-running agent tasks with disconnect/reconnect support—launch with `background=True`, store the response ID, poll while its status is `queued` or `in_progress`, and handle the terminal status.

::: zone-end
