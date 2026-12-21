The exercise ends with an authorized response handoff for APP-A and SP-A. In this unit, you evaluate the evidence needed to complete that response without making live changes.

## Verify credential remediation

Removing the exposed secret from a repository doesn't invalidate the credential. You confirm that the authorized identity responder revokes or replaces it and invalidates the old credential. E5 also requires review of added credentials, grants, owners, and other persistence on the application and service principal.

You coordinate with application and cloud owners to assess business dependencies before disruptive changes. You preserve relevant logs and configuration without delaying authorized containment. Deleting the enterprise application isn't your first response. The [compromised application playbook](/security/zero-trust/security-operations-playbook-compromised-malicious-app) helps you assess containment and recovery options.

## Check access after the change

Credential rotation alone doesn't necessarily stop already issued tokens. You check the relevant resource's token-validity behavior and follow-up access, rather than assuming universal revocation. You review [credential revocation effects](/entra/workload-id/troubleshoot-revoked-credentials#understand-why-a-credential-was-revoked) for resource-dependent limits.

You correlate [service principal sign-ins](/entra/identity/monitoring-health/concept-service-principal-sign-ins) with resource operations after containment. An absence of new events is useful only within known collection, retention, time, and resource scope. Missing [Key Vault data-plane logs](/azure/key-vault/general/logging) remain an impact gap, not proof that no secret access occurs.

## Require a recovery record

You track these items before you recommend closure:

- **Changes:** What changes, when, and under whose authorization.
- **Acceptance:** Which identity, application, and cloud owners accept the response work.
- **Validation:** Evidence that unauthorized credentials and access are removed, including follow-up checks.
- **Functionality:** Owner-confirmed tests that expected Inventory sync operations work.
- **Residual investigation:** Unresolved impact, telemetry gaps, and an owner and due date for follow-up.

A completed agent session doesn't replace this record. Recon's read-only assessments and Posture Prioritization recommendations aren't remediation. The [Perception quickstart](/security/agentic-security/perception-soc-quickstart) requires response verification and owner acceptance. A report with no findings isn't proof of safety.

> [!TIP]
> Pause and decide: If you had to approve incident closure now, which missing evidence would block your approval?
