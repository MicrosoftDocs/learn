::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=1e0e8b3b-6f56-4e75-91c2-a39f202bb51d]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Evaluate OSS components for sovereign architecture use

- Assess security, governance, licensing, maintainability, and supply-chain risk

- Define adoption gates for OSS in regulated and high-impact workloads

- Build an evidence-based OSS decision record for audit and assurance

## Why this unit matters

Open source can improve portability and reduce lock-in, but unmanaged OSS adoption can introduce compliance, operational, and security risk. Sovereign programs need a structured way to approve OSS components without slowing delivery.

## Sovereign OSS evaluation model

Assess each candidate component across five dimensions:

- **Security posture**<br>
  Vulnerability history, patch responsiveness, secure defaults, hardening guidance.

- **Governance quality**<br>
  Maintainer model, release discipline, roadmap transparency, issue response cadence.

- **Licensing and legal fit**<br>
  License obligations, redistribution constraints, policy compatibility, legal review outcome.

- **Maintainability and operability**<br>
  Documentation quality, upgrade predictability, ecosystem maturity, observability support.

- **Supply-chain integrity**<br>
  Artifact provenance, dependency chain visibility, signing/verification posture, build reproducibility.

## Practical scoring approach

Use a 1–5 score per dimension and define minimum thresholds by workload tier.

Example gates:

- Tier 1 workloads: minimum 4 in security and supply-chain dimensions

- Tier 2 workloads: minimum 3 with compensating controls

- Tier 3 workloads: broader tolerance with monitoring and review cadence

Any failed hard gate triggers reject/defer/remediate decision.

## OSS adoption workflow

1. Identify component purpose and workload criticality

2. Perform five-dimension assessment

3. Validate legal/licensing constraints

4. Define compensating controls for any borderline scores

5. Approve with conditions, reject, or defer

6. Record decision and review date in OSS register

## Control measures for approved OSS

For approved components, enforce:

- Version pinning and update policy

- Continuous vulnerability scanning

- SBOM generation and dependency tracking

- Integrity checks for artifacts/packages

- Change control for major upgrades

- Exit plan if project health declines

## Common anti-patterns

- Selecting OSS solely on feature velocity

- No legal review for transitive licenses

- Blind trust in popular repositories without provenance controls

- No owner assigned for lifecycle maintenance

- No deprecation/exit strategy for critical components

## Recommended references

- NIST SSDF (secure software development framework):<br>
  [https://csrc.nist.gov/Projects/ssdf](https://csrc.nist.gov/Projects/ssdf)

- SLSA supply-chain framework:<br>
  [https://slsa.dev](https://slsa.dev/)

- OpenSSF resources:<br>
  [https://openssf.org](https://openssf.org/)

- [Sovereign CAF context](/azure/cloud-adoption-framework/sovereignty/executive-strategy)

## Key takeaway

Open source is a sovereignty enabler only when adopted through disciplined evaluation: security, governance, licensing, maintainability, and supply-chain integrity must all pass workload-tiered approval gates.

## Knowledge check

A team proposes an OSS component for a Tier 1 sovereign workload. It has excellent functionality but weak release discipline and unclear artifact provenance. What is the best decision?

- A. Approve immediately because functionality is strong<br>
- B. Approve with no conditions to avoid delivery delay<br>
- C. Reject or defer until governance and supply-chain controls meet Tier 1 gate requirements<br>
- D. Use it only in production and skip non-production rollout

::: zone-end
