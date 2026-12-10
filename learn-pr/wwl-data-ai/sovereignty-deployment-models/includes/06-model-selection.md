::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=38f7af6c-61e0-4dcc-94f0-a8228c2143ff]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

A public-sector customer needs to choose where to run citizen services, case management, and crisis operations. Start with what each workload needs, rather than choosing one cloud model for the whole organization.

## Translate concerns into testable requirements

Use the assessment dimensions you already know: **data boundaries**, **access and operations**, **cryptographic authority**, **jurisdiction and governance**, and **continuity**. Requirements can arise from regulation, security, mission risk, procurement, operational ownership, and public trust.

Replace "keep control" with "crisis operators can sign in throughout the specified connectivity outage." Record duration, an accountable owner, and an acceptance test. Separate mandatory obligations from preferences; ask legal specialists to interpret the former.

## Apply the six-step selection framework

1. Classify workload criticality and sensitivity.
1. Map mandatory controls across the five dimensions.
1. Test Sovereign Public Cloud with enhanced controls first.
1. Assess Sovereign Private Cloud when public controls can't meet local-operation or continuity requirements.
1. Assess National Partner Clouds for explicit national operator or governance mandates.
1. Document evidence, alternatives, trade-offs, and residual risks.

This isn't a maturity ladder: national ownership and disconnection remain independent decisions. Choose minimum sufficient control.

| Customer workload | Candidate and rationale |
| --- | --- |
| Citizen services | Sovereign Public Cloud for scale, with policy and access hardening. |
| Case management | Stronger public cloud key, access, and evidence controls; escalate only for demonstrated gaps. |
| Crisis operations | Supported private connected/disconnected services when mission continuity requires them. |
| Domain with a national operator mandate | National Partner Cloud assessed against ownership and operating agreements. |

## Explain trade-offs and approval evidence

Compare control effectiveness, service breadth, innovation, operational effort, complexity, cost, skills, support, and implementation time. Where candidates meet mandatory requirements, prefer lower burden and better agility without overlooking recovery commitments.

Submit a requirement-to-control mapping, chosen-model rationale, rejected alternatives, responsibility matrix, residual-risk acceptance, and evidence plan. Include configuration, logs, approvals, policy evaluations, and continuity results.

:::image type="content" source="../media/11-decision-tree-final-check.png" alt-text="Diagram prompting evidence checks, minimum sufficient model selection, and tested continuity before approving a deployment." lightbox="../media/11-decision-tree-final-check.png":::

The diagram's transition check applies only to supported transitions. Residency alone, architecture labels, and maximum restriction don't establish suitability.

Before approval, name one condition that reopens the decision, such as changed obligations or an unsupported dependency.

> [!TIP]
> Use the [Cloud Adoption Framework sovereignty decision framework](/azure/cloud-adoption-framework/sovereignty/executive-strategy) to structure stakeholder discussions and evidence.

::: zone-end
