You investigate a synthetic application after a credential exposure alert. Your task is to separate confirmed activity from assumptions about impact.

## Connect the application to its tenant identity

You distinguish the app registration's application object, APP-A, from SP-A, its local service principal. The application object defines the application, while the service principal represents its identity and access in the tenant.

In app-only authentication, the application presents its own credential without a signed-in user. You investigate [service principal sign-ins](/entra/identity/monitoring-health/concept-service-principal-sign-ins), not interactive user authentication. A user's multifactor authentication (MFA) doesn't by itself address this credential abuse.

## Correlate the six supplied events

You review this **synthetic teaching sequence**, not actual logs, product UI, or a log schema. APP-A, SP-A, APP-B, SP-B, and SOURCE-1 are labels, not real identifiers or literal log fields. All events occur on December 9, 2026, in UTC. Your evidence window runs from 09:00 through 09:10 UTC.

| Event | Time (UTC) | Supplied evidence |
|---|---|---|
| E1 | 09:00 | A repository exposure alert reports an APP-A credential in public code. No credential value appears here. |
| E2 | 09:02 | An administrator rotates a credential for unrelated APP-B and SP-B during approved maintenance. |
| E3 | 09:03 | SP-A sign-in from SOURCE-1 to Azure Resource Manager fails. |
| E4 | 09:04 | SP-A sign-in from SOURCE-1 to Azure Resource Manager succeeds. |
| E5 | 09:05 | SP-A adds a credential to APP-A. The application owner confirms no approved change. |
| E6 | 09:06 | SP-A successfully reads vault resource metadata through Azure Resource Manager, not secret contents. |

You separate E2's approved maintenance from E5's unapproved credential addition. E3 establishes an attempt, E4 establishes successful authentication, and E5 needs investigation as possible persistence. Your response handoff includes investigation of the added credential and authorized removal of unauthorized credentials, not just rotation of the exposed credential.

## Bound the impact conclusion

Authentication establishes identity. Authorization determines permitted operations. Neither alone proves actual data access. For Key Vault, control-plane access through Azure Resource Manager differs from data-plane access to secrets. You therefore interpret E6 as a successful metadata read, not a secret read or proof of exfiltration.

Vault data-plane diagnostic logs are absent from your evidence. You need relevant [Key Vault logging](/azure/key-vault/general/logging) evidence, such as secret-read operations with caller identity, time, target, and result. Missing logs prove neither access nor its absence. You report secret access and exfiltration as unknown, rather than declaring no exfiltration.

With these limits clear, you next evaluate Perception findings against the same evidence.

> [!TIP]
> Pause and decide: If you had to brief leadership in 60 seconds, what one conclusion is confirmed, and what one impact statement remains unresolved because evidence is missing?
