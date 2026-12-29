::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=d69c1cb1-9a1e-4d4f-a796-6a9986011580]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Why parallel execution matters

Contoso Capital's risk assessment agent and market analysis agent operate independently—risk assessment evaluates portfolio exposure to volatility, while market analysis examines current pricing trends. Running these agents sequentially wastes time. If market analysis takes 12 seconds and risk assessment takes 10 seconds, sequential execution takes 22 seconds. Parallel execution completes in 12 seconds, the maximum of the two agent runtimes.

For multi-agent workflows with independent tasks, parallel execution cuts latency proportionally to the number of concurrent agents. Four agents running in parallel complete in roughly the time of the slowest agent, rather than the sum of all agents. This matters in production scenarios where users wait for investment research reports—reducing report generation from 90 seconds to 25 seconds improves perceived responsiveness.

The implementation pattern is fan-out and fan-in. Fan-out spawns multiple agent tasks simultaneously. Fan-in waits for all (or some threshold of) agents to complete before proceeding. Your orchestration code manages synchronization to ensure downstream agents only see complete results from their upstream dependencies.

## Fan-out pattern implementation

Python's `asyncio` library provides native support for concurrent task execution. Use the current Microsoft Agent Framework Foundry integration to connect to service-managed agents, then schedule independent requests concurrently. Configure the Prompt Agents in Foundry before running this example; each agent name and version identifies a server-side definition.

```python
import asyncio
import os

from agent_framework.foundry import FoundryAgent
from azure.identity import AzureCliCredential

project_endpoint = os.environ["PROJECT_ENDPOINT"]
credential = AzureCliCredential()

market_agent = FoundryAgent(
    project_endpoint=project_endpoint,
    agent_name=os.environ["MARKET_AGENT_NAME"],
    agent_version=os.environ["MARKET_AGENT_VERSION"],
    credential=credential,
)
risk_agent = FoundryAgent(
    project_endpoint=project_endpoint,
    agent_name=os.environ["RISK_AGENT_NAME"],
    agent_version=os.environ["RISK_AGENT_VERSION"],
    credential=credential,
)
esg_agent = FoundryAgent(
    project_endpoint=project_endpoint,
    agent_name=os.environ["ESG_AGENT_NAME"],
    agent_version=os.environ["ESG_AGENT_VERSION"],
    credential=credential,
)


async def run_agent(agent: FoundryAgent, agent_id: str, user_input: str, timeout: float = 30.0) -> dict:
    """Run one Foundry agent with a caller-selected deadline."""
    try:
        async with asyncio.timeout(timeout):
            response = await agent.run(user_input)
        return {"status": "success", "agent_id": agent_id, "result": response.text}
    except TimeoutError:
        return {"status": "timeout", "agent_id": agent_id, "result": None}
    except Exception as error:
        return {
            "status": "error",
            "agent_id": agent_id,
            "result": None,
            "error": str(error),
        }


async def parallel_research_agents() -> dict:
    """Run independent Foundry agents concurrently and apply a 2-of-3 quorum."""
    agent_ids = [
        os.environ["MARKET_AGENT_NAME"],
        os.environ["RISK_AGENT_NAME"],
        os.environ["ESG_AGENT_NAME"],
    ]
    raw_results = await asyncio.gather(
        run_agent(market_agent, agent_ids[0], "Analyze current equity market conditions", timeout=15.0),
        run_agent(risk_agent, agent_ids[1], "Assess portfolio risk exposure", timeout=15.0),
        run_agent(esg_agent, agent_ids[2], "Evaluate ESG compliance", timeout=20.0),
        return_exceptions=True,
    )
    results = [
        result if isinstance(result, dict) else {
            "status": "exception",
            "agent_id": agent_id,
            "result": None,
            "error": str(result),
        }
        for agent_id, result in zip(agent_ids, raw_results)
    ]

    successful_results = [
        result for result in results if result["status"] == "success"
    ]
    if len(successful_results) < 2:
        return {
            "status": "insufficient_quorum",
            "successful_count": len(successful_results),
            "required_count": 2,
        }

    by_agent = {result["agent_id"]: result["result"] for result in successful_results}
    return {
        "status": "success",
        "market_analysis": by_agent.get(agent_ids[0]),
        "risk_assessment": by_agent.get(agent_ids[1]),
        "esg_evaluation": by_agent.get(agent_ids[2]),
    }
```

This sample uses `asyncio.timeout` (Python 3.11+) to bound each client request. The quorum and per-agent timeout values are application policy; they aren't Foundry defaults. The result normalization also ensures that an exception returned by `asyncio.gather` becomes a failed result rather than being treated like a dictionary.

## Synchronization barriers and partial results

`asyncio.gather` provides an all-or-nothing synchronization barrier—wait for all tasks to complete. For optional enrichment agents, you might want partial results. Python's `asyncio.wait` offers more flexible synchronization with completion criteria.

With `asyncio.wait(tasks, return_when=asyncio.FIRST_COMPLETED)`, you get results as soon as one task completes. This pattern supports racing multiple agents—invoke three different market data providers concurrently and use whichever responds first. With `return_when=asyncio.FIRST_EXCEPTION`, you stop waiting as soon as any task fails, implementing fail-fast logic.

For Contoso Capital's scenario, the market analysis and risk assessment agents are critical—the workflow fails if either fails. The ESG evaluation agent is optional enrichment—if it succeeds, include ESG data in the final report, but don't fail the workflow if ESG evaluation times out. You implement this with threshold-based quorum logic: require at least two of three agents to succeed.

The quorum policy inspects the `results` from `asyncio.gather` and counts successful completions. If fewer than the required threshold succeed, the workflow fails with an `insufficient_quorum` status. If the threshold is met, return partial results with missing fields set to `None`. Downstream synthesis agents check for `None` values and adjust their output accordingly.

## Race condition prevention

When multiple agents write to shared state concurrently, you need synchronization to prevent data corruption. Contoso Capital's agents contribute sections to a shared research document. If two agents write simultaneously, one agent's output can overwrite the other's, producing an incomplete document.

Queue-based merge eliminates concurrent writes entirely. Each agent writes to isolated storage—agent A writes to `document_section_a`, agent B writes to `document_section_b`. After the synchronization barrier, a single merge task combines sections into the final document.

If you need real-time updates as agents complete, implement write serialization with locks. Python's `asyncio.Lock` provides mutual exclusion—only one coroutine holds the lock at a time. Agents acquire the lock before writing, ensuring sequential writes even when agents complete at different times.

```python
from datetime import datetime

document_lock = asyncio.Lock()
shared_document = {"sections": []}

async def agent_with_document_write(agent: FoundryAgent, agent_id: str, section_content: str):
    """Agent that writes to shared document with lock protection."""
    result = await run_agent(agent, agent_id, "Generate analysis")
    
    # Acquire lock before writing
    async with document_lock:
        shared_document["sections"].append({
            "agent": agent_id,
            "content": section_content,
            "timestamp": datetime.now().isoformat()
        })
    
    return result
```

The lock prevents interleaved writes, but it serializes write operations even though agents run in parallel. This limits parallelism benefits—if agents spend most of their time generating content (good), lock contention is minimal. If agents write frequently (problematic), contention degrades performance back toward sequential execution.

## Timeout and deadline propagation

Each parallel agent can have an individual client-side timeout to bound how long the workflow waits for its response. If you have a 60-second deadline for the entire workflow and run four agents in rounds, allocate a per-agent timeout that leaves time for later rounds and orchestration overhead.

The calculation depends on whether agents run in rounds or fully in parallel. For one parallel round, divide the total deadline by the number of sequential rounds plus buffer. For two rounds (first round has two parallel agents, second round has one dependent agent), and a 60-second deadline: first round agents get 25 seconds each, second round gets 25 seconds, leaving 10 seconds for orchestration overhead.

Pass a timeout to each `run_agent` call. When the client-side deadline expires, return a timeout status and let the orchestration policy decide whether the result counts as a partial failure. Cancellation of a client request does not by itself guarantee that remote service work stops.

## Handling partial failures with quorum policies

When one of four parallel agents fails, should the entire workflow fail? The answer depends on agent criticality. Contoso Capital defines three failure policies: fail-fast, best-effort, and minimum-quorum.

Fail-fast aborts the workflow as soon as any agent fails. Use fail-fast when all agents are critical and partial results have no value. Implement with `return_when=asyncio.FIRST_EXCEPTION` and cancel remaining tasks when one fails.

Best-effort proceeds with whatever results are available. If three of four agents succeed, use those three results and note the missing data in the final output. This policy works for enrichment scenarios where partial data is better than no data.

Minimum-quorum requires a threshold of successful agents before proceeding. For Contoso Capital's research platform, compliance regulations require at least two of three market analysis sub-agents (equities, fixed income, derivatives) to succeed. If only one succeeds, the analysis is too incomplete to meet compliance standards. You implement quorum by counting successful results and comparing against the threshold.

The code example earlier shows minimum-quorum implementation—count successful results, compare against the required threshold (2), and return an `insufficient_quorum` status if the threshold isn't met. Downstream orchestration handles insufficient quorum as a workflow failure that might trigger retry or human escalation.

## Parallel execution performance considerations

Parallel execution improves latency but increases infrastructure load. Running four agents concurrently creates four simultaneous API calls to Microsoft Foundry. Each agent consumes token quota, and all consume it simultaneously. If your deployment has rate limits, concurrent execution can hit throttling errors where sequential execution would succeed.

Monitor deployment utilization and set concurrency limits based on quota. If your deployment handles 1,000 tokens per minute and each agent uses 500 tokens, you can safely run two concurrent agents but four would risk throttling. Implement a semaphore to limit concurrent agent tasks.

```python
semaphore = asyncio.Semaphore(2)  # Application-selected concurrency limit

async def run_agent_with_limit(agent: FoundryAgent, agent_id: str, user_input: str):
    async with semaphore:
        return await run_agent(agent, agent_id, user_input)
```

The semaphore ensures that at most two agent requests run concurrently, even if you spawn four tasks. The third and fourth tasks wait until one of the first two completes and releases the semaphore; choose the limit from current deployment quotas and observed throttling.

The core orchestration patterns are implemented. What varies across teams is which framework makes them easiest to express—and the trade-offs between Azure ecosystem integration and control flow explicitness are the subject of the next unit.

## Key points

- **Fan-out/fan-in** is the core parallel pattern—schedule independent agent coroutines with `asyncio.gather`, then process the collected results.
- **Quorum policies** define failure tolerance—fail-fast aborts on any failure, best-effort proceeds with available results, and minimum-quorum requires a configurable threshold of successful agents.
- **Race condition prevention** uses queue-based merge (each agent writes to isolated storage, merge after barrier) or `asyncio.Lock` for real-time shared document updates.
- **Timeout and deadline propagation** divides total workflow deadlines across sequential rounds plus orchestration buffer, ensuring individual agent timeouts fit within the overall constraint.
- **Concurrency limits** via `asyncio.Semaphore` prevent parallel execution from exceeding deployment rate limits—set the semaphore value based on your token quota capacity.

::: zone-end
