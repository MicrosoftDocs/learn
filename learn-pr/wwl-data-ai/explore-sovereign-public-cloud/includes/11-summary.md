::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=7a80382c-2ef0-49a0-a833-8c268d6e8aa9]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

Microsoft Sovereign Public Cloud combines Azure public cloud capabilities with sovereignty-focused guardrails. Effective implementation starts with explicit workload obligations and applies the minimum sufficient, provable controls.

In this module, you learned how to:

- Explain how Microsoft Sovereign Public Cloud uses workload-specific guardrails to support sovereignty requirements.
- Make explicit control decisions across data residency, data confidentiality, operator access and auditing, policy and governance, and business continuity.
- Evaluate Azure service capabilities and implement a classified workload with policy, encryption, access controls, and audit evidence.
- Describe how Sovereign Landing Zone provides a reusable architecture-and-policy baseline.
- Plan Data Guardian-aligned operator oversight and tamper-evident operational evidence.
- Select customer-managed keys, Managed HSM, or external key management based on mandates, assurance, and operational resilience.

The case-management exercise brings these decisions together: classify confidential data, evaluate services, enforce approved-region and encryption controls, govern access, and capture a review-ready evidence pack. Data Guardian adds operator oversight where applicable; it doesn't replace identity, policy, residency, or confidentiality controls.

Use CMK as a starting point, evaluate Managed HSM when greater assurance is required, and adopt external key management only when explicit mandates remain unmet. Plan compatibility, ownership, availability, recovery, and evidence before production.

## Clean up exercise resources

Retain any evidence required by your organization. If you created the exercise resources solely for this module, remove the dedicated resource group and its resources when you're finished. Check for resources, policy assignments, or log retention configured outside the group, and remove only those created for this exercise that are no longer required. Follow your organization's key retention and deletion procedures before removing keys.

## Learn more

- [Sovereign Public Cloud controls and principles](/azure/azure-sovereign-clouds/public/overview-controls-principles)
- [Implement workloads in Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/overview-implement-workloads)
- [Sovereign Landing Zone overview](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone)

::: zone-end
