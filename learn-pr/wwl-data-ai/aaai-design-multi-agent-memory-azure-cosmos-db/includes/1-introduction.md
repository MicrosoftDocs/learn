::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f6fe9a95-cf6a-4d32-afe4-865b06c65a76]

::: zone-end

::: zone pivot="text"

Northwind Health's clinical agents assist with patient consultations, medication reviews, and diagnostic discussions. When a patient returns for a follow-up visit three weeks later, the agent starts fresh—no memory of previous conversations, concerns the patient raised, or preferences they expressed. The clinician must manually brief the agent on the patient's history, wasting time and risking that important context gets omitted. Without memory, agents can't provide the continuity of care that patients expect and that quality healthcare requires.

Effective clinical agents are built around several capability layers—how the agent reasons through complex queries, what external tools it can invoke, and where it retrieves clinical information. This module adds the layer that gives agents continuity across sessions: memory. Reasoning chains invoke tools and retrieve knowledge for each session, but without memory, every session is independent. Memory ties the other layers together by giving the agent context that persists across encounters: patient preferences, tool results worth remembering, and knowledge retrieval patterns that improve over time.

Multi-agent systems require **multi-tier state persistence**—different types of shared context that span different scopes and survive different durations:

- **Session state**—per-conversation working memory that the agent maintains within a single interaction. This is the active context window: the current conversation history, intermediate reasoning steps, and tool results from the current session. How long it lasts depends on your design: history that only your application holds is gone when you discard it, while a Foundry conversation persists history that you can reuse across sessions.
- **Shared team state**—cross-agent shared context that multiple agents in a workflow can read and write. When Northwind Health's scheduling agent and billing agent both need the current appointment status, pub/sub notifications can tell each agent to refresh its copy instead of repeatedly querying the source. Delivery is asynchronous, so design for eventual consistency.
- **Long-term semantic memory**—cross-session knowledge stored as vector embeddings in Azure Cosmos DB. This is what makes future conversations context-aware: past clinical observations, established patient preferences, and prior treatment outcomes retrieved by semantic similarity to the current query.

> [!IMPORTANT]
> The Foundry Responses API can keep conversation state for you. By default, the service stores response history, so you can chain turns with `previous_response_id`, or use a conversation to persist history across turns. If you set `store=False`, your application must carry the context forward on each call, including recent conversation history. Persisted history isn't the same as curated memory: episodic memories (past interaction records) and semantic memories (patient patterns and preferences) still follow the application-managed architecture this module teaches. Which mode your agents use determines how much session state your application manages.

In this module, you design and implement memory architectures that enable agents to recall relevant information from past interactions. You understand the differences between working memory, episodic memory, and semantic memory, and when each type serves agent requirements. You implement semantic memory using Azure Cosmos DB's vector search capabilities to retrieve contextually relevant past observations. You optimize context window usage by selecting which memories to inject based on relevance and importance. You design memory lifecycle policies that balance retention requirements with privacy compliance and cost management. By the end of this module, you build memory systems that give agents the continuity and context needed for effective clinical decision support.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
