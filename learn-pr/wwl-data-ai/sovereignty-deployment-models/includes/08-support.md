::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=0d2c7f00-3ac6-4e51-8e18-b223ec39829b]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

When a critical public-sector system fails during a regional outage, teams need to restore it quickly without weakening controls. Support teams need diagnostic data that includes personal information while local staff restore essential services. Fast recovery must still respect sovereignty requirements.

## Extend support controls, not just documentation

If you use severity, least privilege, and access logging, retain them. Sovereignty adds workload-specific access, jurisdiction, approval, data-handling, and continuity requirements. Standard cloud support doesn't imply unrestricted engineer access.

| Support area | Standard foundation | Sovereignty-specific design question |
| --- | --- | --- |
| Troubleshooting | Controlled access | Who approves, who acts, from where, under which authority? |
| Restoration | Service recovery | How do you restore service while preserving required controls? |
| Diagnostics | Protected handling | What can be collected, transferred, shared, and retained? |
| Escalation | Severity-based response | Which technical, legal, compliance, and executive owners participate? |
| Evidence | Incident records | Can you trace approvals, access, actions, outcomes, and exceptions? |
| Continuity | Recovery procedures | How does support work with degraded connectivity or unavailable identity? |

## Assign shared responsibilities

Microsoft operates its platform, security response, and applicable support controls. Customers configure workload identity, policy, keys, approvals, runbooks, retention, and risk acceptance. National operators provide contracted local operations, escalation, and assurance.

Public cloud retains platform/customer boundaries. Private cloud adds local infrastructure, patching, recovery, and potentially offline support duties. National Partner Clouds require offering-specific contracts and accountability; a standard Azure ticket doesn't establish equivalent commitments.

## Plan and rehearse support controls

- Classify technical severity and sovereignty impact.
- Define approvers, responders, and access constraints for each incident class.
- Establish technical, legal/compliance, and executive escalation paths.
- Define diagnostic content, boundaries, transfer routes, and retention.
- Protect customer break-glass credentials; require authorized, time-bound use, logging, and review.
- Exercise restoration and review control adherence afterward.

For the outage, authorize appropriate access, activate local continuity runbooks, minimize diagnostic data, and retain the incident evidence chain. Don't bypass controls for speed or defer evidence until audit.

Most Microsoft support operations don't require customer-data access. Customer Lockbox covers applicable requests in supported services, not every operation, emergency, incidental exposure, or legal demand. Plan provider emergency exceptions separately.

Before accepting the runbook, explain how responders obtain support without normal identity or communications services.

> [!TIP]
> Check [Customer Lockbox scope](/azure/security/fundamentals/customer-lockbox-overview) and [disconnected Azure Local log collection](/azure/azure-local/manage/disconnected-operations-on-demand-logs). Disconnected support can still involve authorized diagnostic transfers to Microsoft.

::: zone-end
