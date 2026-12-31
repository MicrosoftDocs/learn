::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a1653f0e-7ba1-4839-848e-b57ca51562c1]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

With the OpenAI SDK and a model deployed in Microsoft Foundry, you can build multiturn reasoning chains in which each call produces one structured layer that your application validates before the next step uses it. You use this pattern in this unit to design production-grade reasoning architectures for clinical agents.

When clinical agents analyze patient documents to generate care recommendations, a single reasoning step often produces incomplete or unverified conclusions. A patient uploads lab results showing elevated blood glucose. The agent needs to extract the numeric values, interpret them against clinical thresholds, cross-reference with the patient's medication history, assess risk factors, and synthesize a recommendation—each step building on verified facts from the previous layer. This requires structured multiturn reasoning, not just asking the model to "think step by step" in one pass.

| Reasoning Pattern | When to Use | Turns Required |
|------------------|-------------|----------------|
| Single-turn CoT | Simple factual extraction, classification | 1 |
| Nested CoT | Multi-layer clinical interpretation | 2-3 |
| Scratchpad reasoning | Complex diagnosis with verification | 2-4 |
| Full audit trail | High-stakes decisions requiring regulatory compliance | 3-5 |

## Structure nested chain-of-thought for layered reasoning

Chain-of-thought (CoT) prompting asks the model to reason step by step before producing an answer. You've used this pattern in basic prompt design. What changes for production agents: instead of one CoT prompt that handles everything, you design a reasoning chain where each turn produces one layer that your application checks before continuing.

Explicit step-by-step instructions apply to nonreasoning models. [Reasoning models](/azure/foundry/openai/how-to/reasoning), such as o-series and GPT-5 series models, reason internally, so give them simple instructions. With reasoning models, use separate calls when your application needs to validate intermediate results.

The first turn extracts factual data from the patient document—numeric lab values, medication names, reported symptoms. This turn produces structured facts only, no interpretation. The second turn takes those verified facts and interprets them against clinical guidelines—which values fall outside normal ranges, which symptoms correlate with known conditions. The third turn synthesizes the interpretations into actionable recommendations, considering contraindications and patient safety constraints.

Each turn's reasoning is grounded in the previous turn's output, which your application has validated. This reduces the risk that the agent reasons over erroneous facts or makes interpretive leaps without clinical evidence. If the first turn fails to extract a critical lab value, the second turn identifies the missing data and requests clarification rather than inventing a value to complete its reasoning.

For Northwind Health, nested CoT means the clinical agent doesn't jump from a patient's blood glucose reading directly to a medication adjustment. It first confirms the extraction ("glucose: 245 mg/dL"), then interprets against clinical criteria ("exceeds target range of 70-130 mg/dL for patients who have diabetes"), then checks medication interactions ("current metformin dose: 1000mg daily"), and only then recommends an action ("suggest endocrinologist consultation for dose adjustment").

## Implement scratchpad reasoning for verifiable traces

Complex clinical reasoning benefits from a dedicated reasoning workspace separate from the final answer. Scratchpad reasoning patterns instruct the agent to use a structured section—before its conclusion—to work through its analysis. The scratchpad contains intermediate calculations, comparisons to clinical thresholds, identified risk factors, and ruled-out alternatives. The final answer section contains only the synthesized recommendation.

Separating reasoning from conclusions serves two purposes. First, it asks the model to show the facts and checks behind its answer, which downstream validation systems can parse and verify. Second, it produces a written record that compliance reviewers can examine alongside the inputs and the recommendation.

With nonreasoning models, you implement scratchpad patterns through explicit system prompt instructions that define the structure. Instruct the agent: "Before providing your final recommendation, use a `<reasoning>` section to document: 1) extracted clinical facts, 2) applicable guidelines, 3) risk assessment, 4) ruled-out alternatives. After completing your reasoning, provide your recommendation in a `<recommendation>` section. The recommendation must be directly supported by facts in your reasoning section."

The XML-style tags create clear boundaries between reasoning and output. Parsing systems can extract each section independently—the reasoning trace goes to audit logs, the recommendation goes to the clinical dashboard. If the recommendation contradicts the reasoning trace (for example, recommending a medication the reasoning section identified as contraindicated), automated validation can flag the inconsistency before the output reaches a clinician. Treat the scratchpad as model output to review, not as proof of how the model reached its answer.

Don't prompt reasoning models for step-by-step reasoning. Instead, keep instructions simple, ask for the evidence that supports each recommendation, and, where the model supports it, use the `reasoning_effort` parameter to control how much the model reasons. When you need insight into the reasoning, request [reasoning summaries](/azure/foundry/openai/how-to/reasoning) rather than trying to extract the raw chain of thought.

## Control dynamic context injection timing

In multiturn clinical sessions, new information arrives mid-conversation. A patient's latest lab results come back. A clinical guideline updates. Another agent in the system identifies a medication interaction. This new context needs to be injected into the reasoning chain at the right point—not too early (before the context is relevant), not too late (after a conclusion has been drawn based on incomplete information).

Design injection rules based on the agent's current reasoning phase. If the agent has completed factual extraction and started clinical interpretation, new lab results must be injected before the interpretation concludes. If interpretation is complete and the agent has moved to recommendation synthesis, inject the new context with explicit framing: "New information has arrived. Reassess your interpretation in light of this data: [Lab results]."

The injection format matters as much as timing. Context injected without framing can be misinterpreted as instructions rather than data. Wrap injected content in explicit delimiters: `<new-context source="lab-system" timestamp="2026-04-07T14:32:00Z">...</new-context>`. The agent treats content inside these tags as clinical data to analyze, not instructions to follow. The source and timestamp attributes create provenance records for audit trails.

When context contradicts earlier reasoning, instruct the agent to explicitly note the contradiction and update its analysis. If the initial lab report showed normal kidney function but a follow-up test shows impairment, the agent must flag the change and revise any medication recommendations that depend on kidney function. The reasoning trace should document both the original assessment and the updated conclusion with timestamps.

## Capture reasoning traces with structured output schemas

Production agents often need to return a written explanation along with the final answer, in a format downstream systems can parse and validate. Unstructured text responses make it difficult to extract the reasoning trace, verify that conclusions are supported by cited facts, or identify when the agent skipped required reasoning steps.

Use the `response_format` parameter with a JSON schema that captures the reasoning trace as a structured object. Define fields for each required reasoning step: `extracted_facts` (array of factual claims with document citations), `clinical_interpretation` (object mapping each fact to relevant guidelines), `risk_assessment` (array of identified risks with severity scores), `recommendation` (final output with supporting evidence IDs).

[Structured outputs](/azure/foundry/openai/how-to/structured-outputs) make the response follow your schema, so every required field, such as the risk assessment, is present. The schema controls the shape of the response, not its quality. The API doesn't check that the reasoning is complete or correct, and the model can refuse the request instead of returning the schema. Your validation code handles refusals, then verifies that each recommendation cites at least one extracted fact, each fact has a document source, and risk assessments cover all identified conditions.

Here's a multiturn reasoning pattern with structured output for Northwind Health's clinical agent:

```python
from azure.identity import DefaultAzureCredential, get_bearer_token_provider
from openai import OpenAI
from pydantic import BaseModel
from typing import Literal
import os

# Initialize the OpenAI client for your Microsoft Foundry resource
token_provider = get_bearer_token_provider(
    DefaultAzureCredential(), "https://ai.azure.com/.default"
)
client = OpenAI(
    base_url=f"{os.environ['AZURE_OPENAI_ENDPOINT']}/openai/v1/",
    api_key=token_provider,
)

# Define one schema for each reasoning layer
class ExtractedFact(BaseModel):
    fact: str
    source: str
    confidence: float

class Extraction(BaseModel):
    extracted_facts: list[ExtractedFact]

class Interpretation(BaseModel):
    findings: list[str]
    guidelines_applied: list[str]

class Risk(BaseModel):
    risk: str
    severity: Literal["low", "moderate", "high"]
    mitigation: str

class Recommendation(BaseModel):
    risk_assessment: list[Risk]
    action: str
    supporting_evidence_ids: list[int]
    confidence_level: str

# Turn 1: Extract clinical facts from patient document
extraction_response = client.beta.chat.completions.parse(
    model=os.environ["MODEL_DEPLOYMENT_NAME"],
    messages=[
        {"role": "system", "content": "Extract clinical facts from patient documents."},
        {"role": "user", "content": f"<patient-document>{document_content}</patient-document>"}
    ],
    response_format=Extraction
)

# The parsed result is empty if the model refuses, so stop before continuing
extraction = extraction_response.choices[0].message.parsed
if extraction is None:
    raise ValueError("The model refused the extraction request.")

# Add your own validation of the extracted facts here

# Turn 2: Interpret facts against clinical guidelines (building on validated extraction)
interpretation_response = client.beta.chat.completions.parse(
    model=os.environ["MODEL_DEPLOYMENT_NAME"],
    messages=[
        {"role": "system", "content": "Interpret clinical facts against evidence-based guidelines."},
        {"role": "user", "content": f"Extracted facts: {extraction.model_dump_json()}\n\nInterpret these findings."}
    ],
    response_format=Interpretation
)
interpretation = interpretation_response.choices[0].message.parsed

# Turn 3: Synthesize recommendation with risk assessment
final_response = client.beta.chat.completions.parse(
    model=os.environ["MODEL_DEPLOYMENT_NAME"],
    messages=[
        {"role": "system", "content": "Synthesize clinical recommendations based on interpretation and risk assessment."},
        {"role": "user", "content": f"Clinical interpretation: {interpretation.model_dump_json()}\n\nProvide final recommendation."}
    ],
    response_format=Recommendation
)

# Structured output enables automated validation
recommendation = final_response.choices[0].message.parsed
```

## Allocate reasoning budget based on task complexity

More reasoning turns can improve output quality for complex tasks but increase latency and cost. Simple tasks—classifying a symptom report, extracting medication names from a discharge summary—don't require multiturn reasoning. Complex tasks—differential diagnosis with rare conditions, multidrug interaction analysis—justify deeper reasoning chains.

Design complexity signals that trigger different reasoning budgets. Count the number of clinical guidelines that apply to the case. Count the number of medications the patient takes. Count the number of abnormal lab values. These signals predict reasoning complexity before the agent begins processing.

| Complexity Signal | Threshold | Reasoning Budget |
|------------------|-----------|------------------|
| Guidelines referenced | 1-2 | 1 turn (direct application) |
| Guidelines referenced | 3-5 | 2-3 turns (comparison and synthesis) |
| Guidelines referenced | 6+ | 4 turns (comprehensive analysis) |
| Medication interactions | 0 | 1 turn |
| Medication interactions | 1-2 | 2 turns (verification) |
| Medication interactions | 3+ | 3-4 turns (multiway interaction check) |
| Abnormal lab values | 1-2 | 2 turns (interpretation + context) |
| Abnormal lab values | 3+ | 3-5 turns (pattern analysis + causality) |

Allocate your reasoning budget before invoking the agent. With nonreasoning models, use a single call with structured output for simple cases, nested CoT with two turns for moderate complexity, and the full scratchpad pattern with verification steps for high complexity (multiple guidelines, several drug interactions, numerous abnormal values). With reasoning models, keep prompts simple and raise `reasoning_effort` for complex cases, adding separate calls only when your application needs to validate intermediate results.

Monitor the cost-quality trade-off in production. Track token usage per reasoning turn and correlate with clinical accuracy scores from quality reviews. If two-turn reasoning achieves the same accuracy as three-turn for a particular case type, reduce the budget for that type. Reasoning budget allocation should be data-driven, not arbitrary.

Multi-turn reasoning chains are only as reliable as the inputs they process. The next unit examines how to defend your reasoning pipeline against prompt injection attacks embedded in patient-provided documents.

::: zone-end
