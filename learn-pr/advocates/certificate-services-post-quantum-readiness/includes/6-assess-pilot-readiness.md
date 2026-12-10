Run this read-only PowerShell example on the candidate CA, Online Responder, or enrollment client. The first command identifies the product. The second returns the release, base build, and update build revision (UBR).

```powershell
Get-CimInstance Win32_OperatingSystem | Format-List Caption
Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' |
    Format-List DisplayVersion, CurrentBuild, UBR
```

Match the product and release before comparing builds. For example, `26100.7019` is a Windows 11 24H2 baseline, not the Windows Server 2025 baseline. Confirm that the installed full cumulative update contains or supersedes the update that introduced ML-DSA support. The original KB doesn't have to appear separately. A higher revision alone isn't enough evidence, particularly on a hotpatch servicing track or during a gradual feature rollout. Confirm that the intended provider exposes the chosen ML-DSA algorithm and complete a test through the workload's actual supported enrollment route.

Use the minimum update and baseline build for each pilot role:

| Candidate | Minimum update | Baseline build |
| --- | --- | --- |
| Windows Server 2025 CA or Online Responder | May 2026 security update, KB5087539 | `26100.32860` |
| Windows 11 24H2 enrollment client | October 2025 non-security update, KB5067036 | `26100.7019` |
| Windows 11 25H2 enrollment client | October 2025 non-security update, KB5067036 | `26200.7019` |

These updates mark the start of feature support, not recommended patch levels. Keep each role on a supported, up-to-date release. For other Windows releases, confirm that Microsoft supports the workload's enrollment route rather than inferring support from a higher build number. A supported platform doesn't prove that the application can use the certificate.

Record one decision per workload. For the payroll app, the release decision depends on both the signing workstation and the updater on each laptop:

| Workload | Enrollment and key provider | Platform evidence | Relying-party evidence | Decision |
| --- | --- | --- | --- | --- |
| Payroll app update | Publisher enrolled through `certreq.exe` with an ML-DSA-capable CNG key storage provider; the release tool selects the intended pilot key. | CA and signing workstation meet the documented prerequisites, and the actual signing path produces the required artifact. | Record the artifact signature and signer, updater/verifier versions, trust and publisher policy, and results for genuine, altered signed-content, and unauthorized-signer cases. The older updater rejects the new chain. | Target only matching, proven pilot configurations. Keep a separately tested classical release for other groups where policy permits; don't silently downgrade a cohort that requires post-quantum authentication. |

## Which laptops can receive the ML-DSA-signed payroll update?

Send the pilot release only to laptops whose updater verifies the ML-DSA package signature, validates the publisher's chain to the trusted pilot root, and authorizes that publisher for the payroll app. The updater must reject unsigned packages, altered signed content, untrusted chains, and unauthorized signers. Record the updater and verification-library versions, trust and policy configuration, and test evidence. Enrollment build numbers alone don't identify eligible laptops. Keep the tested classical path for incompatible or unproven groups where policy permits.

## Would an ML-DSA certificate prevent someone from decrypting recorded payslip traffic years later?

No. An ML-DSA server certificate alone can't protect recorded traffic against future decryption. When the TLS implementations support it and certificate validation succeeds, it can help authenticate the server. Confidentiality depends on how the recorded connection established its traffic secrets. Changing the certificate later can't protect an earlier recording.

> [!NOTE]
> No type of TLS server certificate can, by itself, provide this protection. For a new certificate-authenticated TLS 1.3 handshake, one quantum-resistant key-establishment option is `X25519MLKEM768`, which combines X25519 with ML-KEM-768. It doesn't require an ML-KEM certificate from AD CS. Confirm the group actually negotiated by the supported implementations, not merely a group they advertise.
>
> For resumed connections or other connections using a pre-shared key (PSK), assess the PSK's origin as well as any fresh key exchange. Client 0-RTT data depends on the PSK before a fresh exchange contributes, so a later hybrid exchange doesn't retroactively protect it. The result depends on the PSK's security; PSK use isn't itself evidence of quantum vulnerability.
