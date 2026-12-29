::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7561542c-c52c-43cc-a6a8-ead108a13f78]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

## The orchestration framework landscape

This unit compares four framework choices relevant to Microsoft Foundry: Microsoft Agent Framework, LangGraph (part of the LangChain ecosystem), AutoGen (from Microsoft Research), and CrewAI. The list is illustrative, not exhaustive or a ranking of Python frameworks. Each framework embodies a different mental model for how agents compose and coordinate. Your choice affects not just syntax but architectural patterns—some frameworks make hub-and-spoke natural while others favor supervisor patterns.

The frameworks aren't mutually exclusive in a single system. You might use one framework for application orchestration and another for a specialized subworkflow, provided their interfaces and operational requirements fit together. Each framework has a primary architectural philosophy that shapes how you think about agent composition. Understanding these philosophies helps you select the right tool for Contoso Capital's requirements.

Framework selection balances technical factors (Azure integration, control flow expressiveness) with organizational factors (team expertise, support contracts, compliance requirements). Unlike choosing a UI framework where you're locked in for years, orchestration frameworks are relatively thin adapters—you can migrate between frameworks if requirements change, though it requires reimplementing coordination logic.

## Microsoft Agent Framework

Microsoft Agent Framework (`pip install agent-framework agent-framework-foundry`) is the primary recommendation for new Microsoft Foundry multi-agent projects. It is the direct successor to both Semantic Kernel and AutoGen, created by the same Microsoft teams. The framework introduces a data-flow Workflow model for explicit, type-safe control over multi-agent execution paths, alongside agent APIs, middleware, and observability features. Configure identity and other integrations through the credential and provider choices appropriate to the application.

The mental model is data flow: define executors (agents, functions, or subworkflows) as nodes and connect them with typed edges. The Workflow routes data explicitly through edges—no message broadcasting, strong type safety throughout, and graph-level checkpointing for long-running workflows. Hub-and-spoke patterns map naturally to a central orchestrator executor with spoke executors as downstream nodes. Concurrent patterns use fan-out edges with join semantics.

For application-owned agents that call Foundry models, use `FoundryChatClient` from `agent_framework.foundry` with an Azure Identity credential. This does not by itself create a service-managed Foundry agent. Use `FoundryAgent` to connect to an existing Prompt Agent or Hosted Agent; reuse a session and configure server-side conversation storage when cloud-persisted conversation state is required.

```python
import asyncio
import os

from agent_framework import Agent
from agent_framework.foundry import FoundryChatClient
from azure.identity import DefaultAzureCredential


async def main() -> None:
    agent = Agent(
        client=FoundryChatClient(
            project_endpoint=os.environ["PROJECT_ENDPOINT"],
            model="gpt-4o",
            credential=DefaultAzureCredential(),
        ),
        name="market_analyst",
        instructions="You analyze market trends",
    )
    result = await agent.run("Analyze current equity market conditions")
    print(result.text)


if __name__ == "__main__":
    asyncio.run(main())
```

Choose Agent Framework when you need Foundry integration and explicit workflow control. Authentication uses the Azure Identity credential you configure, including managed identity in supported deployments. Microsoft 365 and other service capabilities depend on the specific tools or integrations you add; don't assume a generic plugin is present in every agent.

**Semantic Kernel** (`pip install semantic-kernel`) is a framework teams may encounter in existing solutions, with a familiar `Kernel`-centric programming model. Microsoft describes Agent Framework as Semantic Kernel's successor and publishes a migration guide. For new Microsoft Foundry projects, consider Agent Framework; teams with existing Semantic Kernel code should consult the current Semantic Kernel documentation and migration guidance before deciding whether or when to migrate.

## LangGraph

LangGraph models multi-agent workflows as state graphs. Nodes represent agent invocations or computation steps, edges represent transitions between nodes, and state is an object that flows through the graph. You define nodes for each agent or processing step, define edges that connect nodes based on conditions, and execute the graph to coordinate agent workflow.

LangGraph asks you to draw your workflow before writing code: define nodes for each agent invocation or processing step, connect them with directed edges, and label each edge with a transition condition. The framework executes the graph by moving state from node to node according to those conditions, which makes every execution path visible and debuggable.

```python
import os

from azure.identity import DefaultAzureCredential
from langchain_core.messages import HumanMessage
from langchain_azure_ai.agents import AgentServiceFactory
from langgraph.graph import END, START, MessagesState, StateGraph

factory = AgentServiceFactory(
    project_endpoint=os.environ["AZURE_AI_PROJECT_ENDPOINT"],
    credential=DefaultAzureCredential(),
)
compliance_node = factory.get_agent_node(
    name="compliance-check",
    version="latest",
)

workflow = StateGraph(MessagesState)
workflow.add_node("compliance_check", compliance_node)
workflow.add_edge(START, "compliance_check")
workflow.add_edge("compliance_check", END)
app = workflow.compile()

result = app.invoke({"messages": [HumanMessage(content="Review the risk assessment.")]})
```

Supervisor patterns express naturally in LangGraph. A supervisor node evaluates agent outputs and returns routing decisions—"high_risk" routes to compliance checking, "low_risk" proceeds to final synthesis. Conditional edges implement this routing. Retries also express cleanly—a supervisor edge can route back to the same node to re-execute an agent with modified parameters.

Use the `langchain-azure-ai` package to connect LangGraph applications to Foundry Agent Service. `AgentServiceFactory` can retrieve an existing service-managed agent as a LangGraph node with `get_agent_node`; configure agents in Foundry and compose them with local graph nodes. Custom nodes remain an option when an integration-specific requirement calls for them, but direct `AIProjectClient` thread/run plumbing is not required for the documented integration. The package also supports tracing and other Agent Service workflows.

LangGraph is useful when explicit graph control flow matters. If Contoso Capital needs to demonstrate which conditional path ran—for example, that compliance checks followed a high-risk assessment—the graph makes routing visible and debuggable. The documented Foundry integration lets the graph use managed agents without hand-implementing every service call.

## AutoGen

AutoGen organizes agents as participants in a shared group conversation. Each agent watches the discussion, decides when it has something to add, and posts a message. A group chat coordinator handles turn-taking—either round-robin (each agent speaks in order) or dynamic (agents contribute only when they have something relevant).

```python
from autogen import GroupChat, GroupChatManager, AssistantAgent

market_agent = AssistantAgent(name="market_analyst", llm_config={"model": "gpt-4o"})
risk_agent = AssistantAgent(name="risk_assessor", llm_config={"model": "gpt-4o"})
compliance_agent = AssistantAgent(name="compliance_checker", llm_config={"model": "gpt-4o"})

group_chat = GroupChat(
    agents=[market_agent, risk_agent, compliance_agent],
    messages=[],
    max_round=10
)
manager = GroupChatManager(groupchat=group_chat)
```

This pattern excels at collaborative reasoning scenarios. Contoso Capital might use AutoGen for investment committee simulations—multiple agents debate whether to recommend an investment, critique each other's reasoning, and converge on consensus. The conversation format captures the deliberation process naturally.

An AutoGen application can call a Foundry-backed model using the model/provider integration configured for that application. AutoGen agents in the usual application runtime are application-defined; they do not automatically become Foundry Prompt Agent resources. Foundry Hosted Agents also provide a hosting path for compatible open-source-framework agent applications, which is distinct from native Prompt Agent integration. Configure authentication, conversation state, and hosting according to the chosen integration and deployment.

AutoGen supports group-conversation patterns for collaborative reasoning. Microsoft publishes an AutoGen-to-Agent Framework migration guide and describes Agent Framework as AutoGen's successor. When evaluating an existing AutoGen solution, consult the current project lifecycle and migration guidance; for new Microsoft Foundry projects, consider Agent Framework and its documented Foundry integrations. Do not assume every AutoGen group-chat pattern maps one-to-one to an Agent Framework workflow.

## CrewAI

CrewAI frames orchestration as team management: your agents are specialists with defined roles, backstories, and goals; a "crew" acts like an org chart where a manager delegates tasks and collects outputs.

```python
from crewai import Agent, Task, Crew

market_analyst = Agent(
    role="Market Analyst",
    goal="Analyze market trends and identify opportunities",
    backstory="Experienced equity analyst with 10 years in financial markets"
)

research_task = Task(
    description="Analyze Q4 market performance",
    agent=market_analyst
)

crew = Crew(agents=[market_analyst], tasks=[research_task])
result = crew.kickoff()
```

CrewAI provides role-, task-, and crew-based abstractions for defining application orchestration. These abstractions can speed up some prototypes; teams should verify that the framework exposes the control, error handling, and synchronization their workflow requires.

CrewAI defines orchestration in the application, while a compatible framework-built application can be hosted through Foundry Hosted Agents. This hosting option is distinct from a native CrewAI-to-Prompt-Agent integration. Authentication depends on the model/provider and hosting configuration; use only identity mechanisms documented for the selected integration.

CrewAI may suit rapid prototyping or scenarios where its task-delegation abstractions meet the requirements. For a production system, evaluate its control flow, observability, authentication, hosting, and failure-handling needs against the specific integrations and deployment model you plan to use.

## Framework comparison matrix

| Framework | Azure and Foundry integration | Control flow | Example patterns |
|-----------|-------------------------------|--------------|------------------|
| Microsoft Agent Framework | Foundry model and service-managed agent integrations are available; configure credentials and sessions for the chosen integration | Agent APIs and explicit Workflow graphs | Workflow orchestration, hub-and-spoke, concurrent tasks |
| Semantic Kernel | Existing framework with Azure integrations; verify the specific Foundry integration and current lifecycle guidance | Kernel and agent abstractions | Plugins, agents, orchestration |
| LangGraph | `langchain-azure-ai` provides documented Foundry Agent Service integration | Explicit state graph | Supervisor, conditional routing, sequential pipelines |
| AutoGen | Application framework can use configured model integrations; compatible applications may use Foundry Hosted Agents | Group conversation and other framework patterns | Collaborative group chat |
| CrewAI | Application framework; compatible applications may use Foundry Hosted Agents | Role- and task-based abstraction | Task delegation, hierarchical teams |

For new Microsoft Foundry projects, start by evaluating Microsoft Agent Framework and its documented service integrations. Teams with existing Semantic Kernel or AutoGen code can consult Microsoft's migration guidance and current lifecycle information before deciding whether to migrate. LangGraph offers explicit graph control flow and a documented Foundry Agent Service integration; CrewAI and other application frameworks may also be hosted through supported framework-hosting options. Select based on the specific workflow, integration, identity, and operational requirements rather than an assumed universal ranking.

## The framework-agnostic insight

The orchestration patterns you learned—hub-and-spoke, hierarchical, supervisor, and parallel execution with quorum policies—are design patterns rather than exclusive features of one framework. Map them to the primitives and integrations available in the framework you choose.

Framework selection depends on ecosystem fit, control-flow preferences, team skills, and supported integrations. The architecture decisions—which orchestration pattern solves your coordination problem, how to handle partial failures, and when to execute agents in parallel—still need to be made for the specific application. Learn the patterns first, then choose the framework that fits your environment and requirements.

For Contoso Capital's Microsoft Foundry investment platform, evaluate Microsoft Agent Framework's documented integrations for the required model or service-managed agent, workflow control, authentication, and conversation state. LangGraph can be composed with Foundry Agent Service through the documented `langchain-azure-ai` integration when explicit graph control flow is useful. Teams with existing Semantic Kernel investments can consult Microsoft's migration guide and current lifecycle guidance before choosing whether to continue or migrate.

Now that you understand framework trade-offs and selection criteria, you're ready to implement Contoso Capital's hierarchical research orchestration in a hands-on exercise.

## Key points

- **Microsoft Agent Framework** is Microsoft's successor to Semantic Kernel and AutoGen; use the relevant documented Foundry integration and configure credentials, sessions, and tools for the application.
- **Semantic Kernel** is an existing framework with a published migration guide to Agent Framework; consult current lifecycle guidance rather than assuming a support commitment.
- **LangGraph** models workflows as explicit state graphs with conditional edges. `langchain-azure-ai` documents integration with Foundry Agent Service.
- **AutoGen** supports collaborative group-conversation patterns. Its application-defined agents are distinct from Foundry Prompt Agents; compatible framework applications can also be hosted through Foundry Hosted Agents.
- **CrewAI** offers role- and task-based abstractions. Hosting, identity, and service integration depend on the selected application and documented deployment path.
- **Framework choice is contextual**—orchestration patterns such as hub-and-spoke, hierarchical, and supervisor are design patterns; choose framework primitives and integrations that meet the application's requirements.
::: zone-end
