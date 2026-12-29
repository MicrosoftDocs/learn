::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=4a47e01c-5e72-425b-ba5f-c6056b6bc7c2]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Microsoft Foundry provides multiple Azure OpenAI Service deployment tiers, from lightweight models for simple lookups to high-capability models for complex reasoning tasks. You can route requests to different tiers based on task complexity, matching cost to capability across your agent ecosystem.

Organizations deploying multi-agent systems quickly discover that using the same model for every agent is the fastest path to cost overruns. Adventure Works' shipping status agent doesn't need GPT-4o to parse a tracking number and look up delivery information—but the return policy interpreter absolutely needs advanced reasoning to handle ambiguous edge cases. The cost difference depends on the selected model versions, deployment type, region, and input/output token mix. At high request volumes, compare current rates for the actual workload before choosing a route.

## The multi-agent model routing problem

Model routing addresses a fundamental tension: powerful models deliver better quality but cost more and respond slower, while smaller models are fast and cheap but struggle with complex reasoning. In a single-agent system, you choose one model and accept the tradeoff. In a multi-agent system with 14 specialized agents handling diverse workloads, each agent's tasks have different complexity profiles, and even within a single agent, request complexity varies dramatically.

The shipping status lookup agent receives two types of requests: simple tracking number lookups that require extracting structured data, and complex "where is my order?" questions that require interpreting shipping exceptions, carrier delays, and weather-related disruptions. Routing both to the same model leaves money on the table—the simple lookups overpay for capability they don't need, while forcing the complex cases into a smaller model degrades the customer experience.

| Request characteristic | Model tier needed | Cost implication |
|------------------------|-------------------|------------------|
| Structured data extraction | GPT-4o-mini | Compare current rates; savings depend on usage |
| Multi-step reasoning with ambiguity | GPT-4o | Compare current rates |
| Complex policy interpretation | GPT-4o or o-series | Compare current rates; higher capability can cost more |

Effective routing requires classifying each request's complexity before invoking the model, then selecting the deployment that matches the requirement. The classification itself must be cheaper than the savings it produces—using GPT-4o to decide whether to use GPT-4o-mini defeats the purpose.

## Task complexity classification for intelligent routing

Adventure Works' platform engineering team defines three complexity tiers based on the cognitive demands of each request type. This classification drives routing decisions across all 14 agents.

**Tier 1 (simple requests)** includes structured data lookups, status retrievals, factual single-turn questions, and catalog searches. These requests have deterministic answers that don't require reasoning or interpretation. The input-output mapping is essentially a lookup or simple transformation. Examples: "What's my order status for order #12345?" or "What are your store hours?" Route tier 1 requests to GPT-4o-mini or equivalent small models when they meet the quality target; measure quality on representative data and compare current prices before estimating savings.

**Tier 2 (moderate complexity)** covers multi-step reasoning, intent classification with multiple overlapping categories, short-form generation that requires tone adaptation, and comparison tasks. These requests need some reasoning but not deep policy interpretation. Examples: "I need to return this product but I lost the receipt—what are my options?" or "Which of these three products best fits my needs?" Route tier 2 requests to GPT-4o, balancing quality and cost at the platform baseline.

**Tier 3 (complex reasoning)** addresses high-stakes policy interpretation with ambiguous inputs, multi-factor recommendations that weigh conflicting criteria, sensitive customer situations requiring empathy and nuance, and cases where incorrect handling creates significant business risk. Examples: "I received a damaged product three months ago but just discovered the damage—can I still return it?" or handling a customer threatening legal action. Route tier 3 requests to GPT-4o or o-series models, accepting higher cost for quality and risk mitigation.

The classification logic uses lightweight heuristics rather than model inference: keyword matching for tier 1 (contains order number pattern, matches known status query templates), request length and structural complexity for tier 2 (multi-sentence requests, contains comparison operators), and business rule triggers for tier 3 (dollar amount exceeds threshold, contains escalation keywords, mentions policy exceptions).

## Dynamic model selection with quality floor protection

Once the system classifies request complexity, it selects the appropriate Microsoft Foundry deployment and invokes the routed model. But complexity classification isn't perfect—occasionally a request classified as tier 1 actually requires tier 2 reasoning, and the initial model fails to produce a quality response. Quality floor protection prevents these misclassifications from degrading customer experience.

After each routed model invocation, the sample applies an illustrative 0-100 heuristic score. It deducts points for uncertainty phrases, very short answers, and unusually long tier 1 responses; it does not verify factual consistency against retrieved context. For production, choose evaluation criteria and thresholds for the workload and validate them before using scores to gate retries. If the score falls below the tier's configured floor, this example retries with the next tier up.

Tier 1 has a quality floor of 75—if a tier 1 response scores below 75, retry with tier 2. Tier 2 has a quality floor of 85—fall below 85 and escalate to tier 3. Tier 3 has no automatic escalation; failures at tier 3 trigger human review. This retry pattern can help respond to low heuristic scores, but it does not guarantee customer experience; validate the classifier, score, and thresholds with representative workloads.

Configure each base URL in the following example as `https://<resource>.openai.azure.com/openai/v1/` and each deployment value as its exact Azure OpenAI deployment name. The OpenAI v1 endpoint does not require an `api-version` parameter.

```python
from azure.identity import DefaultAzureCredential, get_bearer_token_provider
from openai import OpenAI

class ModelRouter:
    def __init__(self, config):
        self.tier_deployments = {
            1: {
                "base_url": config["gpt_4o_mini_base_url"],
                "model": config["gpt_4o_mini_deployment"]
            },
            2: {
                "base_url": config["gpt_4o_base_url"],
                "model": config["gpt_4o_deployment"]
            },
            3: {
                "base_url": config["gpt_4o_reasoning_base_url"],
                "model": config["gpt_4o_reasoning_deployment"]
            }
        }
        self.quality_floors = {1: 75, 2: 85, 3: 60}
        token_provider = get_bearer_token_provider(
            DefaultAzureCredential(), "https://ai.azure.com/.default"
        )
        self.clients = {
            tier: OpenAI(base_url=deployment["base_url"], api_key=token_provider)
            for tier, deployment in self.tier_deployments.items()
        }
    
    def classify_complexity(self, request_text, context):
        """Classify request complexity using lightweight heuristics."""
        # Tier 3 triggers: high-value amounts, policy exceptions, escalation keywords
        if any(keyword in request_text.lower() for keyword in ["exception", "legal", "complaint"]):
            return 3
        if context.get("transaction_amount", 0) > 500:
            return 3
        
        # Tier 1 triggers: structured patterns, known templates
        if len(request_text.split()) < 10 and any(char.isdigit() for char in request_text):
            return 1
        
        # Default to tier 2 for moderate complexity
        return 2
    
    def evaluate_quality(self, response, tier):
        """Lightweight quality scoring (0-100)."""
        score = 100
        
        # Deduct points for uncertainty indicators
        if any(phrase in response.lower() for phrase in ["i'm not sure", "i don't know", "unclear"]):
            score -= 20
        
        # Deduct for incomplete responses (very short)
        if len(response.split()) < 15:
            score -= 15
        
        # Tier-specific expectations
        if tier == 1 and len(response.split()) > 100:
            score -= 10  # Tier 1 should be concise
        
        return max(score, 0)
    
    def route_with_quality_floor(self, request_text, context, max_tier=3):
        """Route request to appropriate model with quality floor retry."""
        tier = self.classify_complexity(request_text, context)
        
        while tier <= max_tier:
            client = self.clients[tier]
            response = client.chat.completions.create(
                model=self.tier_deployments[tier]["model"],
                messages=[{"role": "user", "content": request_text}]
            )
            response_text = response.choices[0].message.content or ""
            
            quality_score = self.evaluate_quality(response_text, tier)
            
            # Check quality floor
            if quality_score >= self.quality_floors[tier]:
                return {
                    "response": response_text,
                    "tier_used": tier,
                    "quality_score": quality_score,
                    "retry_count": tier - self.classify_complexity(request_text, context)
                }
            
            # Quality floor breach—escalate to next tier
            tier += 1
        
        # All tiers exhausted—flag for human review
        return {
            "response": response_text,
            "tier_used": max_tier,
            "quality_score": quality_score,
            "needs_human_review": True
        }
```

## Routing metrics and continuous optimization

Effective model routing requires continuous measurement and refinement. Adventure Works logs every routing decision with rich metadata: the tier assigned by classification, the tier actually used after quality floor retries, the final quality score, response latency, and estimated cost. This data feeds a monthly routing analysis that identifies optimization opportunities.

Over-routing occurs when the system consistently classifies requests as tier 2 or tier 3, but those requests achieve high quality scores with the more expensive models despite being handleable by cheaper tiers. The pattern suggests the classification heuristics are too conservative. Under-routing appears as frequent quality floor retries—requests initially routed to tier 1 that consistently fail and escalate to tier 2. The classification logic is too aggressive and needs recalibration.

The optimization loop works as follows: each month, query the routing logs for requests with quality scores above 90 at tier 2 or tier 3. Sample 200 of these high-confidence successes and test whether tier 1 could have handled them. If tier 1 achieves similar quality on 70% or more of the sample, adjust the classification heuristics to route more requests to tier 1. Simultaneously, identify tier 1 requests with retry rates above 15% and analyze the common characteristics—then refine the classification rules to route those patterns directly to tier 2.

This data-driven optimization converges on the ideal routing policy for Adventure Works' specific workload distribution. The first month might show 40% tier 1, 50% tier 2, and 10% tier 3. After three months of optimization, the distribution shifts to 60% tier 1, 35% tier 2, and 5% tier 3—reducing average per-request cost by 30% while maintaining quality metrics.

Model routing transforms multi-agent cost optimization from a blunt "use cheaper models everywhere" approach into a sophisticated matching system that delivers the right quality at the right price for each unique request. The next challenge: reducing the number of requests that need model inference at all through intelligent caching strategies.

> [!NOTE]
> **Open-source model alternatives:** Azure-hosted GPT-4o-mini and GPT-4o cover most routing scenarios, but cost-optimized open-source models from Hugging Face (such as Phi-4-mini, Mistral-7B, or Llama-3.1-8B) are valid routing targets for the "simple" and "moderate" tiers when deployed on Azure Machine Learning managed endpoints or serverless inference. Open-source models reduce per-token cost further but require you to manage model quality benchmarking, version pinning, and serving infrastructure. Incorporate them into the routing tier where quality floors are demonstrably met.

## Key takeaways

- Model routing is a critical component of multi-agent systems, enabling cost-effective and high-quality responses.
- Continuous monitoring and optimization of routing decisions are essential for maintaining performance and cost efficiency.
- Caching strategies at multiple levels can significantly reduce the number of model inference calls and associated costs.
- Open-source models offer a cost-effective alternative for certain use cases, but require careful management and benchmarking.

::: zone-end
