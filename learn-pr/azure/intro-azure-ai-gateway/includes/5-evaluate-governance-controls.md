Centralizing model and tool connections gives you a place to apply shared controls. It doesn't make every control automatic. You need to decide who can configure the gateway, who can call it, and how it reaches each backend.

## Evaluate three access relationships

| Relationship | What you govern | Key consideration |
| --- | --- | --- |
| Administrator to gateway | Who can configure the gateway and its resources. | Azure role-based access control (RBAC) governs management access. |
| Caller to gateway | Which applications, agents, or users can invoke runtime endpoints. | Microsoft Entra ID runtime access and gateway runtime API keys are distinct access options. |
| Gateway to backend | How the gateway authenticates to models and tool services. | A managed identity or backend credential needs the required upstream permissions. |

Configuring one relationship doesn't grant the other permissions. For example, assigning an operator a management role doesn't automatically authorize an application to call a model. Likewise, a caller's gateway credential doesn't grant the gateway permission to access a private backend.

Gateway runtime API keys grant gateway-wide access. Don't treat one as a credential limited to one model or one tool. Evaluate Microsoft Entra ID runtime access when your requirements include identity-based authorization. Keep caller credentials, backend credentials, and deployment credentials separate.

## Govern consumption and estimated spend

Azure AI Gateway supports consumption controls such as request-rate limits, token quotas, and estimated model-spend limits. These controls address different questions:

- Request-rate limits: How frequently can a caller make requests?
- Token quotas: How much token consumption do you allow?
- Estimated model-spend limits: How do you constrain estimated consumption cost for an identity or other configured grouping?

Choose controls that match your allocation model. A shared request limit can protect traffic volume, but it doesn't by itself express how much each team may spend.

Estimated model spend supports governance, not final accounting. Provider billing remains the source for actual charges. Reconcile estimates against billing rather than assuming a gateway budget is an exact invoice ceiling.

## Apply safety controls deliberately

The documented capabilities include screening prompts with Azure AI Content Safety and controlling which tools are available. Evaluate these controls alongside application validation and backend authorization.

Treat safety screening as one layer of your design, not proof that all model output or tool activity is safe. Decide how your application handles a blocked request and which actions require additional business checks.

## Plan connectivity

Separate how callers reach the gateway from how the gateway reaches backends. Private endpoints and virtual network integration address different parts of that design.

Identify private backend requirements before creating a gateway. Confirm the supported networking configuration for your region and workload, including name resolution and access to required services. A gateway identity with sufficient permissions still needs a working network path.

## Configure visibility before relying on it

Azure AI Gateway can export telemetry to Azure Application Insights or a custom destination. Configure the destination before using telemetry to assess traffic.

Use telemetry to investigate questions such as:

- Which alias and backend served a request?
- How much latency and token consumption did the request involve?
- Where did a model or tool operation fail?

Review telemetry collection, access, and retention requirements as part of your data-handling design. Don't assume you must collect request content to answer every operational question.

See the in-product guidance for [Security and identity](https://ai.gateway.azure.com/docs/security-identity), [Policies](https://ai.gateway.azure.com/docs/policies), [Cost management](https://ai.gateway.azure.com/docs/finops), and [Observability](https://ai.gateway.azure.com/docs/observability).
