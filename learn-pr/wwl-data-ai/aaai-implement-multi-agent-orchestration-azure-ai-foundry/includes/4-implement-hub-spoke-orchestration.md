::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=65951335-99bd-4b4c-a22b-ac10b6721715]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## Hub-and-spoke anatomy

Hub-and-spoke orchestration treats spoke agents as executable tools on the hub agent. When you create the hub agent in Foundry Agent Service, you define function tool schemas that correspond to invoking each spoke agent. The hub's language model decides which spokes to invoke based on the user request, generates function calls, and your orchestration code executes those calls by running the spoke agents. The hub receives tool results, reasons about them, and decides whether to invoke additional spokes or synthesize a final response.

This design creates clear separation of concerns. The hub agent's system prompt describes the overall workflow and decision logic—"You coordinate investment research by delegating to specialized analysis agents. First invoke market analysis, then risk assessment, then compliance checking." Each spoke agent's prompt describes only its domain expertise—"You analyze equity market conditions and return a structured market report." The hub knows what order to invoke spokes; spokes know how to perform their specialized tasks.

The hub receives function definitions, while your application implements the matching handlers. Each handler invokes its configured spoke and returns the result; the orchestration loop dispatches function calls requested by the hub.

## Registering spoke agents as tools

Foundry Agents support function tools. A tool definition gives the model a name, description, and parameter schema; your application supplies the handler that invokes the corresponding spoke. Define the tools on the hub Prompt Agent when creating its version:

```python
from azure.ai.projects.models import FunctionTool, PromptAgentDefinition

spoke_tools = [
    FunctionTool(
        name="invoke_market_analysis_agent",
        description="Analyze current market conditions for selected asset classes.",
        parameters={
            "type": "object",
            "properties": {
                "asset_classes": {"type": "array", "items": {"type": "string"}},
                "analysis_depth": {"type": "string", "enum": ["summary", "detailed"]},
            },
            "required": ["asset_classes", "analysis_depth"],
            "additionalProperties": False,
        },
        strict=True,
    ),
    FunctionTool(
        name="invoke_risk_assessment_agent",
        description="Assess investment risk using supplied market analysis.",
        parameters={
            "type": "object",
            "properties": {"market_data": {"type": "string"}},
            "required": ["market_data"],
            "additionalProperties": False,
        },
        strict=True,
    ),
]

hub_definition = PromptAgentDefinition(
    model="gpt-4.1",
    instructions="Coordinate investment research by invoking analysis agents and synthesizing their results.",
    tools=spoke_tools,
)
```

Create the hub version with `project.agents.create_version(agent_name="research_orchestrator", definition=hub_definition)` as deployment setup. The function schema describes what the hub can request; it does not execute the spoke on the service. The application maps each requested function name to a handler.

## Orchestrator implementation

The current Foundry Agents API uses conversations and responses rather than Assistants API threads and runs. The project client manages agent versions, and its OpenAI client creates conversations and responses. This example assumes the hub version and the two spoke agents are already configured in the project.

```python
import json
import os

from azure.ai.projects import AIProjectClient
from azure.identity import DefaultAzureCredential
from openai.types.responses.response_input_param import FunctionCallOutput, ResponseInputParam

PROJECT_ENDPOINT = os.environ["PROJECT_ENDPOINT"]
HUB_AGENT_NAME = "research_orchestrator"


def invoke_spoke(openai, agent_name: str, prompt: str) -> str:
    response = openai.responses.create(
        input=prompt,
        extra_body={"agent_reference": {"name": agent_name, "type": "agent_reference"}},
    )
    return response.output_text


def invoke_market_analysis_agent(openai, arguments: dict) -> str:
    asset_classes = ", ".join(arguments["asset_classes"])
    depth = arguments["analysis_depth"]
    return invoke_spoke(
        openai,
        "market_analysis_agent",
        f"Analyze {asset_classes} at {depth} depth and return a structured report.",
    )


def invoke_risk_assessment_agent(openai, arguments: dict) -> str:
    return invoke_spoke(
        openai,
        "risk_assessment_agent",
        f"Assess investment risk using this market analysis: {arguments['market_data']}",
    )


def orchestrate_hub(user_query: str) -> str:
    with AIProjectClient(
        endpoint=PROJECT_ENDPOINT,
        credential=DefaultAzureCredential(),
    ) as project:
        hub_openai = project.get_openai_client(agent_name=HUB_AGENT_NAME)
        spoke_openai = project.get_openai_client()
        conversation = hub_openai.conversations.create()
        response = hub_openai.responses.create(input=user_query, conversation=conversation.id)
        handlers = {
            "invoke_market_analysis_agent": invoke_market_analysis_agent,
            "invoke_risk_assessment_agent": invoke_risk_assessment_agent,
        }

        while True:
            tool_outputs: ResponseInputParam = []
            for item in response.output:
                if item.type != "function_call":
                    continue
                result = handlers[item.name](spoke_openai, json.loads(item.arguments))
                tool_outputs.append(
                    FunctionCallOutput(
                        type="function_call_output",
                        call_id=item.call_id,
                        output=json.dumps({"result": result}),
                    )
                )
            if not tool_outputs:
                break
            response = hub_openai.responses.create(
                input=tool_outputs,
                conversation=conversation.id,
            )

        hub_openai.conversations.delete(conversation_id=conversation.id)
        return response.output_text
```

The loop inspects function-call items in each response, executes the matching application handler, and sends function-call outputs in a follow-up response. Keep tool handlers small and validate their arguments and results in production. Use Foundry's current [function-calling guidance](/azure/foundry/agents/how-to/tools/function-calling) for the supported request/response shape.

## Partial failure recovery

Production orchestration must handle spoke failures gracefully. When a spoke agent times out or returns an error, you have three recovery strategies: fallback responses, circuit breakers, and graceful degradation.

Fallback responses provide substitute data when a spoke fails. If the market analysis spoke times out, you might return cached market data from 30 minutes ago rather than failing the entire workflow. The hub agent receives the fallback data with a status indicator—`{"status": "fallback", "data": {...}, "age_minutes": 30}`—allowing it to adjust its final synthesis. For non-critical information enrichment spokes, you can return empty results and let the hub proceed with available data.

Circuit breakers prevent repeated invocation of failing spokes. Track consecutive failure counts per spoke and stop invoking it after a configurable threshold—for example, three consecutive failures—then keep the circuit open for a configurable cooldown or recovery period. This prevents cascading failures where the hub repeatedly invokes a broken spoke, wasting time and tokens. The circuit breaker returns immediately with a "circuit open" status, and the hub can proceed without that spoke's contribution.

Graceful degradation means producing partial results rather than complete failure. If three of four market analysis sub-agents succeed, return the three successful analyses with a completeness indicator. The hub's prompt guides it to synthesize partial results with appropriate caveats—"Market analysis is based on equities, fixed income, and commodities data; derivatives analysis was unavailable."

Failure handling belongs in the orchestration layer, not in individual spokes. Each spoke simply performs its task and reports success or failure — the orchestrator owns retry logic, fallback selection, and partial result synthesis because it has workflow-level context that individual spokes don't.

## Concurrent spoke invocation

A hub can invoke independent spokes in separate application-controlled tasks, while dependent spokes must run in separate rounds. The function-call loop above handles the current Responses API request/response protocol; it does not assume that a service response launches local handlers concurrently. If the application chooses to run independent spokes in parallel, use an explicit orchestration mechanism such as `asyncio.gather` and follow the synchronization and failure-handling guidance in the next unit.

For example, if risk assessment requires market analysis results, wait for the market spoke to complete before invoking risk assessment. If both spokes are independent, the application can schedule them concurrently. In either case, validate dependencies in the orchestration logic rather than relying only on prompt wording.

> [!TIP]
> Imagine your hub agent generates tool calls for both a market analysis spoke and a risk assessment spoke in the same response, but risk assessment depends on market analysis results. How would you redesign the hub's system prompt and orchestration logic to prevent this dependency violation while still allowing independent spokes to run concurrently?

Hub-and-spoke coordinates spokes sequentially, which works well when spoke outputs depend on each other. Contoso Capital's market analysis pipeline has independent agents that waste time running one after another. The next unit builds the parallel execution pattern, including the synchronization barriers and quorum policies that make concurrent agent workflows reliable.

## Key points

- **Spoke agents as tools** is the key architectural pattern—register each spoke as a function definition on the hub agent, letting the LLM decide which spokes to invoke based on the user request
- **Orchestration loop** handles function-call items in Responses API output, invokes the matching application handlers, and sends function-call outputs in a follow-up response
- **Partial failure recovery** uses three strategies—fallback responses (cached or substitute data), circuit breakers (stop invoking broken spokes after consecutive failures), and graceful degradation (partial results with completeness indicators)
- **Concurrent spoke invocation** is an application-level choice for independent spokes; make dependencies explicit and use the synchronization pattern that fits the workflow
- **Failure handling belongs in the orchestration layer**—individual spokes simply report success or failure, while the orchestrator implements retry logic, fallback selection, and partial result synthesis

::: zone-end
