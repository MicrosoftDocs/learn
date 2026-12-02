::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7136c031-a7ab-4433-823c-1c1c97940edc]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

A US agency's public website needs to handle busy periods. Its case-management system must meet regulations, and its mission services must keep running when external connections fail. These workloads don't all need the same cloud just because they belong to a government agency.

## Compare the public-sector options

Building on workload-based model selection, distinguish sovereign controls from a government-specific cloud environment.

| Option | When to assess it |
| --- | --- |
| Sovereign Public Cloud pattern | Microsoft-operated public cloud controls can meet residency, confidentiality, governance, and operator-oversight needs while preserving service breadth. |
| US government cloud environment | Policy, procurement, or mission obligations require government-specific boundaries and assurance. Confirm customer and workload eligibility. |
| Sovereign Private Cloud, connected | Local infrastructure control is required, but permitted Azure integrations remain useful. |
| Sovereign Private Cloud, disconnected | Mission functions require supported local operation independent of external cloud connectivity. |
| National/partner-operated model, where applicable | A jurisdiction requires national ownership or non-Microsoft operating authority. Verify the specific offering; this isn't a general substitute for Azure Government. |

Azure Government uses physically isolated US datacenters and networks. Eligibility is validated, and service availability, authorizations, endpoints, and features can differ from global Azure. A commercial US region with sovereignty policies isn't Azure Government.

## Establish workload fit before selecting

For each workload, record:

- **Obligations:** legal, regulatory, contractual, and acquisition requirements.
- **Sensitivity:** compromise impact, residency, and handling boundaries.
- **Operations:** who must administer infrastructure and services.
- **Connectivity:** connected, constrained, or disconnected behavior.
- **Continuity:** outage tolerance, dependencies, and recovery needs.
- **Delivery:** time-to-value, cost, skills, and sustainable operating responsibility.

In the agency scenario, test public cloud controls for the portal. Evaluate Azure Government for case management only when its obligations and eligibility support that choice. Test supported disconnected private services for mission functions requiring independent operation.

Mixed portfolios preserve cloud value where possible and reserve greater operational responsibility for demonstrated needs. Don't select by label, existing contracts alone, or maximum restriction.

## Document a defensible recommendation

Retain workload classification, explicit comparison criteria, the chosen model, rejected alternatives, and control evidence. Include policy evaluations, access records, logging, continuity tests, accepted residual risks, and the accountable approver.

Before approval, identify the agency requirement that changes your recommendation. What evidence proves that the selected environment satisfies it?

> [!TIP]
> Consult [Azure Government guidance](/azure/azure-government/documentation-government-welcome), the [sovereignty decision framework](/azure/cloud-adoption-framework/sovereignty/executive-strategy), the [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud), and the [public](/azure/azure-sovereign-clouds/public/overview-sovereign-public-cloud) and [private](/azure/azure-sovereign-clouds/private/overview/sovereign-private-cloud) cloud overviews. Verify service scope rather than assuming parity.

::: zone-end
