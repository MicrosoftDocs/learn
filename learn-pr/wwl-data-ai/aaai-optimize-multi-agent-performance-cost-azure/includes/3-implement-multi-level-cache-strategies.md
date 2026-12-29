::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7cffb462-3193-40d7-9ee1-a8e63470a932]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Azure OpenAI prompt caching can reduce input-token cost and latency for eligible repeated prefixes. Azure Managed Redis can provide the Redis endpoint for semantic and result-level caching; semantic caching itself is an application pattern, not a Redis-managed feature. Together, these approaches can reduce redundant inference calls, depending on workload and cache overhead.

> [!NOTE]
> Azure Cache for Redis remains available for existing workloads, but Basic, Standard, and Premium tiers are scheduled to retire on September 30, 2028, and Enterprise tiers on March 31, 2027. Microsoft recommends Azure Managed Redis for migration and current deployments. See the [retirement FAQ](https://learn.microsoft.com/azure/azure-cache-for-redis/retirement-faq) and [Azure Managed Redis overview](https://learn.microsoft.com/azure/redis/overview). Azure Managed Redis uses a clustered architecture. The local-scan sample below uses the OSS clustering policy and a cluster-aware client; choose the client configuration that matches your selected policy. See the [clustering policy guidance](https://learn.microsoft.com/azure/redis/choose-clustering-policy) and [client-library guidance](https://learn.microsoft.com/azure/redis/best-practices-client-libraries).

A semantic-cache hit can avoid a downstream chat-model call, but it still requires embedding generation and a cache lookup. Hits reduce cost or latency only when those operations cost less than the call they avoid; misses add lookup overhead. Adventure Works processes thousands of similar customer queries every day: "Where is my order?", "What's your return policy?", and "Do you ship to Canada?" Cached responses can serve repeated queries when they remain valid, but stale or mismatched results require careful invalidation. Exact-string caching can miss differently phrased requests, so effective multi-agent caching combines prompt reuse, semantic similarity, and deterministic result storage.

## Three cache levels for multi-agent systems

Multi-agent caching operates at three distinct levels, each optimizing a different aspect of the inference pipeline. The levels stack: a request flows through all three, and each level provides incremental cost reduction.

**Prompt caching** uses Azure OpenAI's built-in prefix caching to reduce costs when the system prompt remains constant across requests. Adventure Works' agents use long, detailed system prompts (1,500-3,000 tokens) that define the agent's role, provide policy context, and establish response formatting. These prompts never change within a deployment version. On supported models and deployment types, Azure OpenAI prompt caching is enabled by default when a prompt has at least 1,024 tokens and its first 1,024 tokens match a cached prefix; some newer model families require explicit cache breakpoints. Eligible cache reads receive the applicable model-specific input-token discount and can reduce latency; cache hits are not guaranteed. No separate cache infrastructure is needed, but usage is still billed. Keep stable content first and variable customer context or retrieved documents after it.

**Semantic caching** addresses the "same question, different words" problem using embedding similarity. Adventure Works uses two semantic caching patterns based on deployment constraints. One approach uses local cosine matching: generate a query embedding, incrementally scan primary shards for a bounded set of matching Redis keys, and compute similarity in Python. If the previous question "What's the status of my delivery?" matches with 0.92 similarity, return the cached response without invoking the model. For vector-capable Redis deployments, the same pattern can be implemented with native vector search. Semantic caching requires careful threshold tuning: too low (0.80) produces false hits where dissimilar questions return incorrect cached responses, while too high (0.98) misses legitimate cache opportunities.

**Result caching** stores final agent outputs keyed by the complete input signature. This works best for deterministic workloads where the same input always produces the same output. Product catalog lookups, policy explanations, and store location queries are perfect candidates—the answers don't change unless the underlying data changes. Result caching requires careful cache invalidation: when the product catalog updates, all cached catalog responses must be purged. Adventure Works implements a tagging system where each cached result stores metadata about which data sources it depends on, enabling targeted cache invalidation when those sources change.

| Cache level | Hit rate | Cost reduction per hit | Implementation complexity |
|-------------|----------|------------------------|---------------------------|
| Prompt cache | Workload-dependent; measure eligible-prefix hit rate | Discounted cached input-token rate varies by model | Low (design-time only) |
| Semantic cache | 20-40% | Avoided chat-model call; embedding and lookup still cost | Medium (Redis + embeddings) |
| Result cache | 10-25% | Avoided repeat model call; storage and lookup still cost | Medium (invalidation logic) |

These levels can compound, but the hit rates and savings in this table are Adventure Works example assumptions, not service guarantees. Prompt caching applies only to eligible prefixes; semantic and result caching help only when requests repeat and cached data remains valid. Treat the combined 60-70% reduction as a scenario estimate and measure net cost, including embeddings, Redis lookups, and cache misses.

## Semantic cache implementation with local cosine matching

Semantic caching transforms natural language questions into high-dimensional vectors that capture meaning rather than exact phrasing. When a request arrives, the system generates an embedding and incrementally examines up to 500 matching keys across the Redis primary shards to find semantically similar questions. This bounded sample can miss matches outside the keys examined. Similarity is computed locally with numpy cosine matching rather than server-side Redis vector search.

Local cosine matching uses Redis data structures and client-side calculations, so it does not require vector-search modules. In deployments with native vector search, you can replace the local scan with vector queries, but revalidate threshold values against the selected metric and workload; similarity and distance scales can differ.

> [!NOTE]
> This example assumes Azure Managed Redis OSS clustering and uses `RedisCluster` to discover shards from the cache endpoint on port 10000. Install the current `redis` and `redis-entraid` packages. The Entra credential provider refreshes tokens; register the runtime identity as a Redis user and grant the commands the sample needs. OSS redirects can send clients to shard IP addresses, so the sample disables TLS hostname checking while retaining certificate-chain validation. Use a private endpoint with this configuration. The scan visits each primary incrementally and caps keys examined by the cache lookup at 500. `HGETALL`, `HSET`, `EXPIRE`, and `DEL` each operate on one key, so the sample does not issue cross-slot multi-key commands. For authentication and topology details, see [Microsoft Entra authentication](https://learn.microsoft.com/azure/redis/entra-for-authentication), [private endpoint guidance](https://learn.microsoft.com/azure/redis/private-link), and [clustering policies](https://learn.microsoft.com/azure/redis/choose-clustering-policy).

The semantic cache stores three components for each entry: the embedding vector of the original question, the agent's response to that question, and metadata including timestamp, agent ID, and data dependency tags. When searching for a cache hit, the workflow loads a bounded key set and computes cosine similarity scores in-process. If the highest score meets or exceeds the threshold (0.92), the system returns the cached response. If no entry meets or exceeds the threshold, the request proceeds to model inference, and the resulting response gets cached for future requests.

Cache invalidation for semantic caching requires time-based and content-based strategies. Time-based invalidation removes entries older than a configured TTL (time-to-live)—Adventure Works uses 7 days for general queries, 24 hours for time-sensitive information like shipping estimates, and 30 days for stable policy explanations. Content-based invalidation uses the dependency tags: when product data changes for product ID 12345, all cache entries tagged with that product ID are purged. The tagging system prevents stale responses while maximizing cache retention.

```python
import os
from datetime import datetime

import numpy as np
from openai import AzureOpenAI
from redis.cluster import RedisCluster
from redis_entraid.cred_provider import create_from_default_azure_credential

class SemanticCache:
    def __init__(self, redis_host, redis_port, openai_client, threshold=0.92):
        credential_provider = create_from_default_azure_credential(
            ("https://redis.azure.com/.default",)
        )
        self.redis_client = RedisCluster(
            host=redis_host,
            port=redis_port,  # Azure Managed Redis OSS endpoint: 10000
            ssl=True,
            ssl_check_hostname=False,  # Use a private endpoint; certificate-chain validation remains enabled.
            decode_responses=True,
            credential_provider=credential_provider
        )
        self.openai_client = openai_client
        self.threshold = threshold
        self.embedding_model = os.getenv("AZURE_EMBEDDING_DEPLOYMENT", "text-embedding-3-large")
    
    def get_embedding(self, text):
        """Generate embedding vector for input text."""
        response = self.openai_client.embeddings.create(
            input=text,
            model=self.embedding_model
        )
        return np.array(response.data[0].embedding)
    
    def cosine_similarity(self, vec1, vec2):
        """Calculate cosine similarity between two vectors."""
        return np.dot(vec1, vec2) / (np.linalg.norm(vec1) * np.linalg.norm(vec2))
    
    def _iter_matching_keys(self, pattern, max_keys=None):
        """Scan each primary with SCAN; optionally cap the entries yielded."""
        examined = 0
        for node in self.redis_client.get_primaries():
            cursor = 0
            while True:
                cursor, keys = self.redis_client.scan(
                    cursor=cursor,
                    match=pattern,
                    count=500,
                    target_nodes=[node]
                )
                for key in keys:
                    yield key
                    examined += 1
                    if max_keys is not None and examined >= max_keys:
                        return
                if cursor == 0:
                    break

    def check_cache(self, query_text, agent_id):
        """Check for semantically similar cached responses."""
        query_embedding = self.get_embedding(query_text)
        
        # Bound the number of cache entries examined across the primary shards.
        search_key = f"cache:{agent_id}:*"
        best_match = None
        best_similarity = 0.0
        
        for key in self._iter_matching_keys(search_key, max_keys=500):
            cached_data = self.redis_client.hgetall(key)
            if not cached_data:
                continue
            
            cached_embedding = np.array([float(x) for x in cached_data["embedding"].split(",")])
            similarity = self.cosine_similarity(query_embedding, cached_embedding)
            
            if similarity > best_similarity:
                best_similarity = similarity
                best_match = cached_data
        
        # Check threshold
        if best_similarity >= self.threshold:
            return {
                "hit": True,
                "response": best_match["response"],
                "similarity": best_similarity,
                "cached_timestamp": best_match["timestamp"]
            }
        
        return {"hit": False, "similarity": best_similarity}
    
    def store_cache(self, query_text, response, agent_id, dependencies=None):
        """Store new response in semantic cache with dependency tags."""
        query_embedding = self.get_embedding(query_text)
        cache_key = f"cache:{agent_id}:{hash(query_text)}"
        
        cache_entry = {
            "embedding": ",".join(str(x) for x in query_embedding),
            "response": response,
            "agent_id": agent_id,
            "timestamp": datetime.utcnow().isoformat(),
            "dependencies": ",".join(dependencies) if dependencies else ""
        }
        
        self.redis_client.hset(cache_key, mapping=cache_entry)
        self.redis_client.expire(cache_key, 604800)  # 7-day TTL
    
    def invalidate_by_dependency(self, dependency_id):
        """Invalidate all cache entries that depend on a specific data source."""
        for key in self._iter_matching_keys("cache:*"):
            cached_data = self.redis_client.hgetall(key)
            if dependency_id in cached_data.get("dependencies", "").split(","):
                self.redis_client.delete(key)
```

## Cache invalidation strategies for distributed agent systems

Maintaining cache consistency across a distributed multi-agent system is genuinely complex: a single data change can simultaneously invalidate cached responses across multiple independent agents. When product pricing changes, every cached response that mentioned that product's price becomes incorrect. When policy updates, every cached policy explanation becomes outdated. Adventure Works needs invalidation strategies that prevent stale responses without purging so aggressively that cache hit rates collapse.

**Dependency tagging** associates each cached response with the data entities it references. When caching a product recommendation response, tag it with the product IDs mentioned in the response. When caching a shipping estimate, tag it with the warehouse ID and carrier ID. When product 12345's price changes, invalidate all cache entries tagged with product 12345. The tagging system requires extracting entity references from responses—use simple regex patterns for structured IDs or a lightweight named entity recognition (NER) model for complex references.

**Version-based invalidation** handles schema changes and policy updates. Each data source (product catalog, policy database, inventory system) maintains a version number. Cached responses store the version numbers of all data sources they accessed. When product catalog v47 ships, all cache entries accessing versions lower than v47 are invalidated. This approach prevents gradual drift where some agents use stale policy while others use current policy.

**Cascading invalidation** addresses multi-agent dependencies. The recommendation agent's output depends on the inventory agent's stock levels and the pricing agent's current prices. When pricing data changes, invalidate not just the pricing agent's cache but also the recommendation agent's cache. Building the dependency graph requires tracing which agents call which other agents and which data sources each agent accesses.

Cache hit analysis identifies optimization opportunities. Track cache hit rate per agent, per hour, and per question category. Low hit rates indicate either excessive query variety (questions are too diverse to benefit from caching) or overly strict similarity thresholds. High hit rates with customer complaints about stale information suggest invalidation isn't aggressive enough. Adventure Works targets 30-40% semantic cache hit rates—lower suggests the cache isn't useful, higher suggests the workload is repetitive enough that the agents might be underutilized.

## Cost-benefit analysis of caching infrastructure

Implementing semantic caching requires investment: Redis infrastructure costs, embedding model inference costs for calculating query vectors, and engineering time for building invalidation logic. Adventure Works needs to verify that the cost savings from reduced model calls exceed the caching infrastructure costs.

This worked ROI example uses illustrative assumptions, not current Microsoft prices. Replace them with current prices for the selected region, Redis SKU and availability configuration, embedding/chat models, deployment type, and token mix before using the result. Embedding and cache-lookup work also adds cost and latency on each eligible lookup. The calculation follows this formula:

- **Cache infrastructure cost** = Redis compute (illustrative $200/month HA-cluster estimate) + embedding model costs (illustrative $0.0001 per request × 1M requests/month = $100/month) + engineering time (illustrative 160 hours @ $100/hour = $16,000 one-time)
- **Savings per cached request** = Avoided model call cost (illustrative tier 2 estimate = $0.002 per request)
- **Monthly cache hits** = Total requests × cache hit rate = 1M requests × 35% hit rate = 350,000 hits
- **Monthly savings** = 350,000 × $0.002 = $700/month
- **Payback period** = One-time cost ÷ (monthly savings - monthly infrastructure cost) = $16,000 ÷ ($700 - $300) = 40 months

Under these assumptions, the 1M-request example has a 40-month payback. For a separate 10M-request scenario, retain the illustrative $200/month Redis cost and $0.0001 embedding cost per request:

- Monthly cache hits = 10M × 35% = 3.5M
- Monthly savings = 3.5M × $0.002 = $7,000
- Monthly embedding cost = 10M × $0.0001 = $1,000
- Monthly infrastructure cost = $200 Redis + $1,000 embeddings = $1,200
- Payback period = $16,000 ÷ ($7,000 - $1,200) ≈ 2.8 months

Under these illustrative 10M-request assumptions, the calculation yields an approximately 2.8-month payback. This is not a forecast: measure cache hit rates and net cost, including embedding and lookup overhead, for the actual workload before deciding whether caching is cost-effective.

With intelligent routing selecting the right model and multi-level caching eliminating redundant inference, Adventure Works has cut per-request costs significantly. The next optimization frontier: making each request that does require model inference as token-efficient as possible through aggressive context management.

## Key takeaways

- Multi-level caching is a powerful technique for reducing the cost of model inference in multi-agent systems.
- Dependency tagging, version-based invalidation, and cascading invalidation are essential strategies for maintaining cache freshness and accuracy.
- Cost-benefit analysis is crucial for determining the viability of caching infrastructure investments.
- At large scale, caching can provide significant cost savings and improve overall system performance.

::: zone-end
