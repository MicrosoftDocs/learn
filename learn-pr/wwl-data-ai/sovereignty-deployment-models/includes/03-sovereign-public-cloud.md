::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=19bdcb2b-32f6-4a48-847c-530666a1251b]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

An agency's citizen portal, benefits system, and national incident response need different controls. The goal is to meet those needs while keeping access to the wide range of public cloud services.

## Map requirements to five control areas

If you use Azure identity and policy, Sovereign Public Cloud builds on that foundation. It isn't a separate disconnected cloud or a temporary stage before private cloud.

| Control area | Establish and evidence |
| --- | --- |
| Data boundaries | Storage and processing for content, replicas, backups, logs, and support artifacts. |
| Operator access | Least privilege, time-bound elevation, applicable approvals, and traceability. |
| Cryptographic authority | Key ownership, custody, rotation, revocation, availability, and recovery. |
| Policy and assurance | Enforced baselines, monitoring, exceptions, and remediation. |
| Continuity | Recovery, break-glass, and tested dependency behavior. |

Customer-managed keys don't automatically establish custody outside Microsoft infrastructure. Policy compliance alone doesn't prove every operational or legal requirement.

## Compare regional patterns

| Dimension | EMEA emphasis | US emphasis |
| --- | --- | --- |
| Driver | Jurisdiction, residency, regulator confidence | Mission assurance, sector mandates, authorizations |
| Control narrative | Data boundaries, access, key governance, legal transparency | Personnel screening, data handling, service eligibility |
| Architecture | In-region governance | Mission-tier segmentation and interoperability |

Both require workload-level evidence and minimum sufficient control. European government, healthcare, and finance examples don't establish universal EMEA commitments. Verify EU Data Boundary service scope, configuration, categories, and transfer exceptions. Professional Services Data has a storage-at-rest commitment, not identical processing commitments.

US state/local, federal, justice, and emergency workloads have different assurance needs. Commercial Azure controls don't convert a deployment into the separate, eligibility-restricted Azure Government environment.

## Implement, test, and escalate only for gaps

Classify sensitivity and criticality; translate obligations into measurable controls; design a public cloud baseline; test assurance; rehearse continuity; then escalate placement only for unmet requirements.

Implement in five phases: **define control intent**, **build policy and identity guardrails**, **apply cryptographic governance**, **operationalize evidence**, and **validate and iterate**. Sovereign Landing Zone supplies supported policy guardrails.

For the agency, harden the portal baseline, deepen case-management key/access evidence, and test incident coordination's elevated continuity needs. Greater criticality alone doesn't mandate private placement.

Before approval, identify evidence that distinguishes residency from effective operator control. Don't leave evidence engineering until audit.

> [!TIP]
> Review [Sovereign Public Cloud](/azure/azure-sovereign-clouds/public/overview-sovereign-public-cloud), [Sovereign Landing Zone](/azure/azure-sovereign-clouds/public/overview-sovereign-landing-zone), and [EU Data Boundary scope](/privacy/eudb/eu-data-boundary-learn).

::: zone-end
