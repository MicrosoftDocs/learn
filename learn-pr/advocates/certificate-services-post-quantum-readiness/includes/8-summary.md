Pilot a signing workload on a new parallel hierarchy when its keys, enrollment route, and required verifiers all support ML-DSA. Keep the classical path for workloads that fail those checks. Track confidentiality requirements separately: a signing certificate isn't a key establishment mechanism.

## More information

Consult these references for the support matrix, servicing baselines, and protocol and workload-validation details:

- [Post-quantum cryptography in AD CS overview](/windows-server/identity/ad-cs/post-quantum-cryptography-overview)
- [ML-DSA support in AD CS](/windows-server/identity/ad-cs/ml-dsa-overview)
- [NIST security strength categories (section 4.A.5)](https://csrc.nist.gov/projects/post-quantum-cryptography/post-quantum-cryptography-standardization/evaluation-criteria/security-%28evaluation-criteria%29)
- [Configure a certification authority to use ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-certification-authority)
- [Configure certificate templates for ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-certificate-templates)
- [Configure Online Responders for ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-online-responder)
- [Windows Server 2025 update KB5087539](https://support.microsoft.com/help/5087539)
- [Windows 11 update KB5067036](https://support.microsoft.com/help/5067036)
- [PowerShell Format-List reference](/powershell/module/microsoft.powershell.utility/format-list?view=powershell-5.1&preserve-view=true)
- [Windows hotpatch release cycles](/windows/deployment/windows-autopatch/manage/windows-autopatch-hotpatch-updates#release-cycles)
- [Microsoft SignTool options](/windows/win32/seccrypto/signtool)
- [MSIX package publisher identity - a format-specific example](/windows/msix/package/create-certificate-package-signing#determine-the-subject-of-your-packaged-app)
- [Authenticode PE signature coverage](/windows/win32/secbp/understanding-pe-signatures#security-implications)
- [Operate certificate revocation](/windows-server/identity/ad-cs/operate-certificate-revocation-crl-cdp)
- [RFC 5280: X.509 certificates, CRLs, and key-usage policy](https://www.rfc-editor.org/rfc/rfc5280.html)
- [RFC 9846: TLS 1.3, including resumption and early data](https://www.rfc-editor.org/rfc/rfc9846.html)
- [RFC 9525: Service-identity verification in TLS](https://www.rfc-editor.org/rfc/rfc9525.html)
- [RFC 10024: Hybrid key establishment in TLS 1.3](https://www.rfc-editor.org/rfc/rfc10024.html)
- [RFC 9882: ML-DSA in CMS and content-digest requirements](https://www.rfc-editor.org/rfc/rfc9882.html)
- [RFC 10073: Composite ML-DSA for X.509](https://www.rfc-editor.org/rfc/rfc10073.html)
- [ML-DSA in TLS - Internet-Draft, work in progress](https://www.ietf.org/archive/id/draft-ietf-tls-mldsa-06.html)
- [Composite ML-KEM - Internet-Draft, work in progress](https://datatracker.ietf.org/doc/draft-ietf-lamps-pq-composite-kem/)
