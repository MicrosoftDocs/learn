::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=0072b6be-4e24-47d7-81f0-bdbc716e1194]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Azure Blob Storage and Azure OpenAI Service can support replay debugging for multi-agent production failures. A custom replay framework can store execution snapshots—including model versions, system prompt references, tool call responses, and trace context—in Azure Blob Storage for investigation in an isolated environment.

Production bugs in multi-agent systems are frustratingly nondeterministic. A customer reports a checkout failure, but when the support engineer tries the same product in staging, checkout completes successfully. The original failure involved a specific combination of model version, cached prompt, customer context, and tool response timing that's difficult to recreate manually. Agent replay helps by capturing relevant context from production failures for use in an isolated environment. Engineers can then step through execution, modify inputs, and compare behavior with the recorded execution.

## Why replay-based debugging is essential for multi-agent systems

Multi-agent systems exhibit nondeterministic behavior from multiple sources. Language model outputs vary slightly between invocations even with identical inputs due to sampling strategies and internal model state. Tool calls access live data sources that change over time—the inventory level returned today differs from yesterday. Agent-to-agent delegation decisions depend on runtime routing logic that considers current load and availability. Caching introduces variability where the same question might hit cache on one run and miss on another. These sources of nondeterminism make traditional "just run it again" debugging unreliable.

Replay debugging reduces some variability by recording inputs and responses from a production execution. Depending on the application's instrumentation, a snapshot might include model deployment versions, prompt versions with content hashes, tool responses or mocked equivalents, cache decisions, and OpenTelemetry trace context. Replaying recorded outputs can make those steps repeatable, but reexecuting a live model call doesn't guarantee an identical response, even with matching settings. See [reproducible output in Azure OpenAI](/azure/foundry-classic/openai/how-to/reproducible-output).

Replay can support debugging workflows that are difficult with live systems. Engineers can set breakpoints at agent boundaries, inspect context state, inject different tool responses, compare prompt versions, and run variations to identify edge cases. Isolate the replay environment and prevent production side effects.

## What must be captured for reliable replay

Reliable replay requires comprehensive context capture that goes beyond standard application logging. Adventure Works' replay snapshot schema includes five critical categories of data.

**Input data** can include the customer request, structured inputs, session context, and conversation history. Capture only data needed for the investigation under your organization's privacy and retention policies. Redact or replace sensitive values as appropriate, restrict access to snapshots, and account for any impact on replay fidelity.

**Model deployment metadata** records which specific model versions handled each agent invocation. Azure OpenAI deployments are versioned (gpt-4o-2025-01-21 differs from gpt-4o-2024-11-20), and model behavior can vary between versions. The snapshot includes the deployment name, model version identifier, and inference endpoint URL for each agent. If the production system used three different agents, the snapshot lists all three model deployments.

**System prompt versions** can be recorded with content hashes to detect changes. Prompts change frequently as teams optimize agent behavior, and a bug might be introduced by a recent prompt update. The example stores each prompt and its SHA-256 hash, but production systems should apply data-protection policies and consider storing a secure version reference instead. Comparing hashes helps identify prompt differences; matching hashes don't guarantee identical model output.

**Tool call responses** capture either the actual API responses from production or mocked versions that preserve response structure. Storing actual tool responses creates PII and data consistency challenges (what if the order referenced in the response was deleted?), so Adventure Works uses mock equivalents: the replay framework intercepts tool calls and returns predefined responses that match the production data structure but use synthetic values. For example, if production called `order_lookup(order_id=12345)` and received an order record, the mock returns a structurally identical record using synthetic values.

**OpenTelemetry trace context** helps reconstruct the timeline: which agents were called, how long steps took, where errors occurred, and the parent-child relationships between recorded spans. Trace completeness depends on instrumentation and sampling; a trace ID alone doesn't guarantee that all execution details are available.

| Snapshot component | Purpose | Example |
|-------------------|---------|---------|
| Input data | Exact customer request | "I want to return order 12345" |
| Model versions | Specific model deployments | `gpt-4o-2025-01-21` |
| System prompts | Exact prompts with hashes | `sha256:abc123...` |
| Tool responses | Mocked equivalent data | Synthetic order record |
| Trace context | Execution timeline | OpenTelemetry trace ID |

The example stores a JSON snapshot in Azure Blob Storage with the trace ID as its blob name and a timestamp in its content. A separate indexing mechanism is needed to search by timestamp. An engineer can use the trace ID to locate a snapshot for replay.

## Designing replay infrastructure

The replay infrastructure has four components. A snapshot recorder captures production execution context. A replay runner executes agent chains with captured inputs. A mock tool interceptor provides deterministic tool responses. A comparison validator detects divergences between replay and production outputs.

Adventure Works designs a custom snapshot recorder to integrate with its OpenTelemetry instrumentation. The application must implement trace flagging, collection, and upload; these behaviors aren't provided automatically by the sample. Available trace attributes depend on instrumentation, sampling, and data-protection settings.

The team can build a CLI runner that loads a snapshot, verifies prompts, configures mocks, and compares replay outputs with recorded outputs. The following code illustrates parts of that design; it isn't a complete runner. Its mock responses don't generally preserve the original response schema. Implement the omitted telemetry query, redaction, agent execution, comparison, and side-effect controls before using it.

```python
import json
import hashlib
from datetime import datetime
from typing import Dict, Any, List, Callable
from azure.storage.blob import BlobServiceClient
from openai import AzureOpenAI

class AgentReplayFramework:
    def __init__(self, blob_connection_string: str, insights_connection_string: str):
        self.blob_client = BlobServiceClient.from_connection_string(blob_connection_string)
        self.insights_connection = insights_connection_string
        self.mock_responses = {}
    
    def capture_snapshot(self, trace_id: str) -> Dict[str, Any]:
        """Capture selected fields from a production trace."""
        # Query Application Insights for trace details
        trace_data = self.query_trace_from_insights(trace_id)
        
        snapshot = {
            "trace_id": trace_id,
            "timestamp": trace_data["timestamp"],
            "input_data": {
                "customer_message": trace_data["root_span"]["attributes"]["customer.message"],
                "session_context": trace_data["root_span"]["attributes"].get("session.context", {}),
                "conversation_history": trace_data["root_span"]["attributes"].get("conversation.history", [])
            },
            "model_deployments": {},
            "system_prompts": {},
            "tool_responses": {},
            "trace_timeline": []
        }
        
        # Extract model deployments and prompts from each agent span
        for span in trace_data["spans"]:
            if span["name"].startswith("agent_"):
                agent_id = span["attributes"]["agent.id"]
                
                # Capture model deployment
                snapshot["model_deployments"][agent_id] = {
                    "deployment_name": span["attributes"]["model.deployment"],
                    "model_version": span["attributes"]["model.version"],
                    "endpoint": span["attributes"]["model.endpoint"],
                    "api_version": span["attributes"]["model.api_version"]
                }
                
                # Capture system prompt with hash
                system_prompt = span["attributes"]["prompt.system"]
                prompt_hash = hashlib.sha256(system_prompt.encode()).hexdigest()
                
                snapshot["system_prompts"][agent_id] = {
                    "content": system_prompt,
                    "hash": prompt_hash
                }
            
            # Capture tool call responses (mocked for replay)
            if span["name"].startswith("tool_"):
                tool_name = span["attributes"]["tool.name"]
                tool_response = span["attributes"]["tool.response"]
                
                # Create an illustrative mock response
                mock_response = self.create_mock_response(tool_name, tool_response)
                snapshot["tool_responses"][span["span_id"]] = {
                    "tool_name": tool_name,
                    "mock_response": mock_response
                }
            
            # Timeline reconstruction
            snapshot["trace_timeline"].append({
                "span_id": span["span_id"],
                "parent_id": span.get("parent_id"),
                "name": span["name"],
                "duration_ms": span["duration_ms"],
                "status": span["status"]
            })
        
        # Store snapshot to Blob Storage
        blob_container = self.blob_client.get_container_client("replay-snapshots")
        blob_container.upload_blob(
            name=f"{trace_id}.json",
            data=json.dumps(snapshot, indent=2),
            overwrite=True
        )
        
        return snapshot
```

The illustrative `capture_snapshot` method expects application-specific trace attributes, including the API version, and stores selected data in Azure Blob Storage. It doesn't implement the Application Insights query or redaction. The next methods load stored snapshots and compare prompt hashes:

```python
    def load_snapshot(self, trace_id: str) -> Dict[str, Any]:
        """Load previously captured snapshot from Blob Storage."""
        blob_container = self.blob_client.get_container_client("replay-snapshots")
        blob_data = blob_container.download_blob(f"{trace_id}.json").readall()
        return json.loads(blob_data)
    
    def verify_prompt_hashes(self, snapshot: Dict[str, Any], current_prompts: Dict[str, str]) -> List[str]:
        """Verify that current prompts match snapshot hashes."""
        mismatches = []
        
        for agent_id, prompt_data in snapshot["system_prompts"].items():
            if agent_id not in current_prompts:
                mismatches.append(f"{agent_id}: prompt not found in current deployment")
                continue
            
            current_hash = hashlib.sha256(current_prompts[agent_id].encode()).hexdigest()
            snapshot_hash = prompt_data["hash"]
            
            if current_hash != snapshot_hash:
                mismatches.append(f"{agent_id}: hash mismatch (prompt changed since production failure)")
        
        return mismatches
```

Prompt hash verification detects whether system prompts changed between the production incident and the current replay—a common source of "works on my machine" confusion during debugging. If hashes differ, the replay might not reproduce the original behavior. The following `replay_agent_chain` method sketches client initialization and mock configuration:

```python
    def replay_agent_chain(
        self,
        snapshot: Dict[str, Any],
        replay_deployments: Dict[str, Dict[str, str]],
        replay_token_provider: Callable[[], str],
    ) -> Dict[str, Any]:
        """Sketch isolated replay setup for a captured agent chain."""
        # Prepare replay context; the application must enforce it
        replay_context = {"mode": "replay", "snapshot_trace_id": snapshot["trace_id"]}
        
        # Configure mock tool responses
        self.configure_tool_mocks(snapshot["tool_responses"])
        
        # Initialize clients with separately configured replay deployments
        agent_clients = {}
        for agent_id, deployment in snapshot["model_deployments"].items():
            replay_deployment = replay_deployments[agent_id]
            if replay_deployment["endpoint"].rstrip("/").lower() == deployment["endpoint"].rstrip("/").lower():
                raise ValueError(f"{agent_id}: replay endpoint must differ from production")
            agent_clients[agent_id] = AzureOpenAI(
                azure_endpoint=replay_deployment["endpoint"],
                api_version=deployment["api_version"],
                azure_deployment=replay_deployment["deployment_name"],
                azure_ad_token_provider=replay_token_provider,
            )
        
        # Prepare a placeholder result
        replay_result = {
            "snapshot_trace_id": snapshot["trace_id"],
            "replay_timestamp": str(datetime.now()),
            "step_comparisons": [],
            "final_output": None,
            "divergences_detected": []
        }
        
        # Run agent chain (implementation depends on your agent framework)
        # Compare outputs at each step to production trace
        
        return replay_result
```

Supply a mapping of agent IDs to separate replay endpoint and deployment names, and a token provider for an identity restricted to replay resources. The endpoint comparison only catches identical endpoint strings; it doesn't prove resource isolation or prevent aliases from reaching production. Enforce isolation with permissions and network controls. The captured API version must also be supported by the replay deployment.

The replay method doesn't execute an agent chain, intercept tool calls, or compare outputs. Implement and test those operations for your application. Capturing the original API version helps align the environment but doesn't guarantee identical output. The helper methods below are also incomplete:

```python
    def create_mock_response(self, tool_name: str, production_response: Any) -> Any:
        """Create an illustrative mock tool response using synthetic data."""
        # Implement mock response generation based on tool type
        if tool_name == "order_lookup":
            return {
                "order_id": "MOCK-12345",
                "status": "delivered",
                "items": [{"product": "MOCK-PRODUCT", "quantity": 1}],
                "total": 99.99
            }
        # Add other tool mocks as needed
        return {"mock": True, "original_structure": type(production_response).__name__}
    
    def configure_tool_mocks(self, tool_responses: Dict[str, Any]):
        """Configure tool interceptor to return mocked responses during replay."""
        self.mock_responses = {
            resp["tool_name"]: resp["mock_response"]
            for resp in tool_responses.values()
        }
    
    def query_trace_from_insights(self, trace_id: str) -> Dict[str, Any]:
        """Query Application Insights for complete trace data."""
        # Implementation using Azure Monitor Query API
        # Returns structured trace data with all spans
        pass
```

## Step-by-step execution and bisection debugging

An implementation with step-by-step replay can let engineers pause between agent invocations, inspect context state, and inject modifications. For example, when a replay diverges at step 5, an engineer can examine earlier steps and test different inputs at step 5. This helps narrow the investigation, but divergence alone doesn't establish the cause.

An implementation can also compare component versions. If an agent prompt was updated three times between the production failure and the current debug session, the engineer can test each prompt version and compare outcomes to investigate a possible regression.

## Safe replay environment and production safeguards

Replay must never trigger real actions. A replay of a checkout failure shouldn't actually charge the customer's credit card, send order confirmation emails, or decrement inventory. Adventure Works implements a replay-mode flag that all agent code checks before executing side effects. When `context.get("mode") == "replay"`, all tool calls route through mock interceptors that return predefined responses without calling actual APIs.

The replay environment should use separate resources and restricted permissions, such as test storage and identities without write access to production databases. Configure network isolation and mock or block external side effects. Test these safeguards before replaying an incident; a replay-mode flag alone doesn't guarantee isolation.

Replay helps engineers test a proposed fix against captured conditions before shipping it to production. Results can differ from the original execution, especially when model calls are reexecuted or sensitive data is replaced. Root cause analysis builds on this foundation—replay becomes one tool in a broader process for tracing failures back to their origin.

## Key takeaways

- **Replay** uses captured execution context to investigate failures in isolated environments; new model calls can still produce different results.
- **Snapshot recording** requires application-specific instrumentation and data-protection controls to capture selected replay data and store it by trace ID.
- **Mock tool interceptors** replace live API calls with predefined responses during replay, preventing side effects like charging credit cards or decrementing inventory while preserving response structure.
- **Bisection debugging** enables engineers to pause between agent steps, inject modifications, and systematically narrow which specific input or version change caused a failure.
- **Safe replay environments** use isolated Azure resources with separate model deployments, test storage, and restricted permissions to ensure replay can't cause production side effects.

::: zone-end
