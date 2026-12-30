Production agent systems require a plan for session history, application metadata, and long-lived workflows. Microsoft Foundry Agent Service stores thread message history in the service. That history can remain available across application process restarts while the thread is available, but the application must retain the thread ID and any workflow metadata it needs. External storage is useful when the application needs its own metadata, indexing, analytics, or audit records.

## Understand thread limitations and session requirements

In Microsoft Foundry Agent Service, a **thread** holds message history in service-managed storage. An application can continue using that history after a process restart if it has retained the thread ID and still has access to the thread. A thread doesn't automatically store application-owned workflow metadata or provide a custom index, analytics store, or business audit record.

**Session requirements** exceed what service threads provide:

| Requirement | Service Thread Alone | With External Persistence |
|-------------|---------------------|---------------------------|
| Resume after app restart | Yes, if the app retained the thread ID and still has access | Store thread IDs with application metadata for lookup |
| Find sessions by app metadata | No custom application index | Query application-owned session metadata |
| Keep a business audit record | Not a substitute for an application audit record | Store the records required by your application |
| Analyze interactions with custom queries | No custom analytics store | Query application-owned analytics data |

Use service-managed thread history for conversation continuity. Persist application-owned state externally when your workflow needs additional metadata, indexing, analytics, or audit capabilities.

## Design state persistence tiers

> [!NOTE]
> Microsoft Foundry Agent Service includes a managed **Memory** feature (preview) that provides long-term memory across sessions without custom code. It extracts meaningful information from conversations, consolidates it into durable knowledge, and makes it available in future sessions. Before building a custom persistence tier, evaluate whether managed Memory meets your requirements. Use custom tiers when you need structured schemas, cross-product analytics, or permanent audit records.

Three persistence tiers trade off complexity against durability and query capabilities:

**In-memory application state with service-managed thread history** can suit short-lived interactions. The application can keep the thread ID in memory while it runs, but it needs a durable way to retain or rediscover that ID if users must resume after a process restart. For independent market quote lookups in the Contoso Capital scenario, the user can start a new interaction if the application doesn't need to resume the earlier one.

**Azure Cosmos DB persistence** provides durable, queryable state storage for long-lived workflows. The service supports two approaches:

- **Bring Your Own (BYO) thread storage**: Configure Standard Agent Setup to write thread messages directly to your Azure Cosmos DB for NoSQL account. This requires no custom serialization code and preserves full thread fidelity automatically. Use this when raw thread history is sufficient.
- **Manual serialization**: Serialize and shape thread messages to a custom document schema. Use this when you need custom fields, analytics projections, cross-system joins, or compliance-shaped records beyond what the raw thread format provides.

The patterns below demonstrate manual serialization. Key design decisions:

- **Document schema**: Store thread ID, creation timestamp, last updated timestamp, session metadata (user ID, workflow type), and serialized messages array
- **When to persist**: After each run (frequent writes, higher cost) vs. on explicit checkpoints (less durable, lower cost)
- **Thread ID as partition key**: Enables efficient single-thread lookups but limits cross-thread analytical queries
- **Separate metadata and messages**: Store metadata in one container with rich queries, messages in another for cost efficiency

Here's the implementation pattern:

```python
from azure.cosmos import CosmosClient, PartitionKey
import json

cosmos_client = CosmosClient(url=COSMOS_ENDPOINT, credential=COSMOS_KEY)
database = cosmos_client.get_database_client("agent-sessions")
container = database.get_container_client("threads")

def persist_thread_state(thread_id, metadata):
    """Serialize thread messages to Cosmos DB"""
    messages = list(agents_client.messages.list(thread_id=thread_id))
    
    # Serialize messages to JSON-compatible format
    serialized_messages = [
        {
            "id": msg.id,
            "role": msg.role,
            "content": msg.text_messages[0].text.value if msg.text_messages else "",
            "created_at": msg.created_at
        }
        for msg in messages
    ]
    
    document = {
        "id": thread_id,
        "thread_id": thread_id,
        "metadata": metadata,
        "messages": serialized_messages,
        "last_updated": datetime.utcnow().isoformat()
    }
    
    container.upsert_item(document)

def restore_thread_from_state(thread_id):
    """Restore thread from Cosmos DB to a new thread"""
    document = container.read_item(item=thread_id, partition_key=thread_id)
    
    # Create new thread
    new_thread = agents_client.threads.create()
    
    # Replay messages
    for msg in document["messages"]:
        agents_client.messages.create(
            thread_id=new_thread.id,
            role=msg["role"],
            content=msg["content"]
        )
    
    return new_thread
```

This pattern enables session resumption after arbitrary delays. An analyst starts investment research Monday, persists state to Cosmos DB, and resumes Tuesday by restoring the thread. The agent sees complete conversation history.

**Azure Managed Redis** can cache thread ID and session metadata lookups for workloads that benefit from a cache. Keep data that must persist in a durable store such as Cosmos DB, and design and measure the read path for your workload. Azure Cache for Redis has an announced retirement; [Microsoft recommends migrating to Azure Managed Redis](/azure/azure-cache-for-redis/cache-migration-guide).

## Manage context window pressure

As thread history grows, token use and processing time can increase, subject to the selected model's context limit and service behavior. If the conversation exceeds the model's supported context window, the service can truncate input for a response.

**Context window pressure** can manifest in three ways:

- **Cost escalation**: Token consumption grows linearly with message count
- **Latency increase**: Longer contexts take longer to process
- **Context overflow**: A conversation can exceed the selected model's supported context window, which varies by model

Track context size proactively:

```python
def estimate_thread_tokens(thread_id):
    """Estimate total token count for a thread"""
    messages = list(agents_client.messages.list(thread_id=thread_id))
    
    # Rough estimate: 4 characters = 1 token
    total_chars = sum(
        len(msg.text_messages[0].text.value) if msg.text_messages else 0
        for msg in messages
    )
    
    return total_chars // 4

token_count = estimate_thread_tokens(thread_id)
if token_count > 50000:
    # Implement context management strategy
    apply_sliding_window(thread_id)
```

## Implement context management strategies

Three strategies manage growing threads:

**Sliding window retention** keeps only the N most recent messages in active context. Older messages are persisted externally but excluded from the active thread. When context pressure builds, create a new thread and copy only recent messages:

```python
def apply_sliding_window(thread_id, window_size=20):
    """Keep only recent messages, archive the rest"""
    messages = list(agents_client.messages.list(thread_id=thread_id))
    
    # Persist full history to Cosmos DB
    persist_thread_state(thread_id, {"archived": True})
    
    # Create new thread with recent messages only
    new_thread = agents_client.threads.create()
    recent_messages = messages[:window_size]
    
    for msg in reversed(recent_messages):  # Replay in chronological order
        agents_client.messages.create(
            thread_id=new_thread.id,
            role=msg.role,
            content=msg.text_messages[0].text.value if msg.text_messages else ""
        )
    
    return new_thread
```

Sliding window works when recent context matters most. Investment research workflows care more about the last few exchanges than the initial 50 messages of data gathering.

**Selective retention with summarization** prunes low-importance messages while preserving high-value content. Define importance criteria—keep analyst questions, final recommendations, and error messages; summarize intermediate tool results and data fetches. Replace 30 messages of raw market data with a single summarized message: "Market data collected for MSFT covering 2020-2025, showing 15% revenue CAGR."

**Importance-weighted pruning** assigns priority scores to messages. System messages and user instructions score high (9-10), agent responses with final outputs score medium-high (7-8), tool call results score low (3-4), and acknowledgments score minimal (1-2). When context pressure builds, prune lowest-scored messages first:

```python
def prune_low_importance_messages(thread_id, target_token_count):
    """Remove low-importance messages until token count drops below target"""
    messages = list(agents_client.messages.list(thread_id=thread_id))
    
    # Score messages by importance
    scored_messages = [
        (msg, calculate_importance_score(msg))
        for msg in messages
    ]
    
    # Sort by score ascending (lowest importance first)
    scored_messages.sort(key=lambda x: x[1])
    
    # Create new thread, exclude low-scored messages
    new_thread = agents_client.threads.create()
    current_tokens = 0
    
    for msg, score in reversed(scored_messages):  # Add highest-scored first
        msg_tokens = len(msg.text_messages[0].text.value) // 4 if msg.text_messages else 0
        if current_tokens + msg_tokens > target_token_count:
            break
        
        agents_client.messages.create(
            thread_id=new_thread.id,
            role=msg.role,
            content=msg.text_messages[0].text.value if msg.text_messages else ""
        )
        current_tokens += msg_tokens
    
    return new_thread
```

## Make session scoping decisions

Deciding when to create a new thread versus continuing an existing thread shapes the agent's memory behavior. Two common patterns:

**Task-scoped threading** creates one thread per discrete task. Each investment research request gets its own thread. When the research completes, persist the thread summary to Cosmos DB and close the thread. Subsequent research requests start fresh threads. This pattern keeps context focused and prevents unrelated research from polluting the thread.

**Conversation-scoped threading** creates one thread per user conversation, spanning multiple tasks. An analyst has a single long-lived thread for their entire workday, covering multiple research requests. The thread accumulates context—prior decisions, mentioned preferences, established constraints. This pattern benefits workflows where carry-over context adds value ("Use the same risk parameters as the last analysis").

For the investment research platform, the team chose task-scoped threading. Each research request is independent—the thread focuses on one stock, one time period, one set of criteria. When research completes, the final recommendation gets persisted with metadata (stock ticker, timestamp, analyst ID, decision), and the thread closes. This prevents context pollution—research on MSFT doesn't influence later research on AAPL.

## Choose context management modes in Agents v2

The session state patterns in this unit—custom Cosmos DB persistence, Redis caching, message pruning—apply to Agents v1 threads. Agents v2 introduces its own context management model with three strategies that map to the tiers you've already learned.

- **Conversation-based (server-managed history):** Create a conversation with `openai.conversations.create()` and pass `conversation.id` to each response call. The service stores all items automatically—the v2 equivalent of v1 thread persistence. See Unit 3 for code examples.
- **`previous_response_id` chaining:** Chain responses by reference without a conversation object. You control context depth on each call—the v2 equivalent of sliding window retention. See Unit 3 for code examples.
- **`store=False` (don't store the response):** The response isn't stored for later retrieval. Manage the context yourself and pass prior context explicitly in each request. This setting alone doesn't guarantee zero data retention; review the service's current data-retention terms for your requirements.

### When custom Cosmos DB is still needed in v2

Agents v2 managed history reduces the need for custom persistence, but some scenarios still require it:

| Scenario | v2 managed history enough? | When external storage might help |
|---|---|---|
| Multi-turn conversational agent | Often—use a conversation for service-managed history | If the application needs its own session index or metadata |
| Cross-session memory (user preferences, past decisions) | Evaluate Foundry Memory (preview) for managed memory needs | If the application needs its own memory schema or controls |
| Audit trail with custom metadata | Conversation items don't replace an application audit record | Store conversation or response IDs with required business metadata |
| `store=False` workflow | The response isn't stored for later retrieval; this setting isn't a zero-data-retention guarantee | If the application needs to manage context or records itself |
| Research near a model's context limit | The service can truncate input for a response | Store and reintroduce key facts when the application requires them |

> [!NOTE]
> The v2 service can truncate conversation input when it exceeds the model's context window. The conversation itself isn't modified—only the input for a response is trimmed. If your application needs specific facts to remain available, store them and reintroduce them as context when appropriate.

## Summary

- **Thread history** is managed by the service and can be used after an app restart when the application retains the thread ID and access. External storage is for application-owned metadata, indexing, analytics, or audit needs.
- **Persistence tiers** trade complexity for durability—in-memory application state may suit independent interactions, Cosmos DB can store application-managed workflow data, and Azure Managed Redis can cache data alongside a durable store.
- **Context window pressure** manifests as cost escalation, latency increase, and eventual context overflow—track token estimates proactively and trigger management strategies before hitting model limits.
- **Context management strategies** include sliding window retention (keep recent messages), selective summarization (compress low-value messages), and importance-weighted pruning (score and remove by priority).
- **Session scoping** is an architectural decision—task-scoped threads keep context focused and prevent pollution, while conversation-scoped threads enable carry-over context across multiple related tasks.
- **Agents v2 history and memory** can reduce custom persistence needs for some scenarios—evaluate conversations and preview Memory, and use external storage when application-owned records or controls are required. `store=False` doesn't guarantee zero data retention.
