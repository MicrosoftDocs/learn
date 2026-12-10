Contoso's payroll publisher needs to renew its signing certificate even when the root CA is offline. The domain-joined issuing CA handles that renewal. Choose a provider for each CA's signing key: one for the offline root and one for the issuing CA.

![Diagram that shows the payroll publisher renewing its certificate through the domain-joined issuing CA while the root CA stays offline.](../media/pilot-enrollment-topology.svg)

Use two Windows Server 2025 hosts, one for each CA. Both need the May 2026 security update (KB5087539) or later. Install the Certification Authority role service on both hosts. Use an account authorized to configure each CA. Windows Server 2025 or later is recommended for the domain controller.

For the laptop verification steps, use a prepared Windows client with ML-DSA certificate-chain and CRL verification support. Use Windows 11 24H2 or 25H2 in an edition that's currently in servicing, with KB5067036 or a later cumulative update applicable to that release. Check the edition's servicing status and installed cumulative update before the demonstration.

Windows readiness doesn't establish support in the payroll updater. Before releasing a pilot package, require the updater to verify the expected publisher's signature, build the chain to the pilot root, and check revocation. Test a modified copy of the package and require the updater to reject it. Stop the pilot release if any check fails or the updater doesn't support ML-DSA. If all checks pass, publish the original signed package to the pilot channel without rebuilding or repackaging it. Keep regular shop laptops on the RSA-signed release.

Select the setup type according to how each host will operate:

| CA | Setup type | Operational reason |
| --- | --- | --- |
| Production-style root | Standalone root, not domain-joined | Keep the root disconnected. Use it to sign subordinate CA certificates and CRLs. |
| Test root alternative | Enterprise root, domain-joined in an isolated test forest | Use a connected root for testing. Its trust can extend to domain members throughout that test forest, not just computers targeted by a pilot GPO. |
| Issuing CA | Enterprise subordinate, domain-joined | Use Active Directory certificate templates for enrollment while the root stays offline. |

![Diagram that shows an offline standalone root or a connected enterprise test root in an isolated test forest above a domain-joined issuing CA.](../media/certificate-authority-deployment-options.svg)

Read the provider name in two parts. For example, in `ML-DSA:87#Microsoft Software Key Storage Provider`, `ML-DSA:87` selects the algorithm and parameter set. `Microsoft Software Key Storage Provider` names the provider that stores the key.

| Cryptographic provider | Fixed public-key length |
| --- | ---: |
| `ML-DSA:44#Microsoft Software Key Storage Provider` | 10,496 bits |
| `ML-DSA:65#Microsoft Software Key Storage Provider` | 15,616 bits |
| `ML-DSA:87#Microsoft Software Key Storage Provider` | 20,736 bits |

![Diagram that shows ML-DSA-44, ML-DSA-65, and ML-DSA-87 public keys at 10,496, 15,616, and 20,736 bits, respectively.](../media/post-quantum-public-key-lengths.svg)

## Resources

These resources document the platform and servicing requirements:

- [ML-DSA platform requirements](/windows-server/identity/ad-cs/ml-dsa-overview#platform-requirements)
- [Windows 11 release information](/windows/release-health/windows11-release-information)
