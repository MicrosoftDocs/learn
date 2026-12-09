Contoso Freight doesn't need the same ML-DSA parameter set for every key. Keep ML-DSA-87 for the long-lived pilot root. Use ML-DSA-65 for the issuing CA because its 3,309-byte signature is the smallest that meets Contoso's NIST level 3 requirement. The payroll publisher can use ML-DSA-44 if level 2 is sufficient for code signing, or ML-DSA-65 if the update itself requires level 3. Where the package's signature format uses a content digest, that digest must also meet the required security strength.

On the publisher's certificate, **Signature Algorithm** tells you how the CA signed the certificate. **Subject Public Key Info** identifies the publisher's public key, which the laptop uses to verify the update. These are separate signatures on different objects, not a composite signature. CAs sign their revocation lists, an authorized Online Responder signs status responses, and the payroll server signs TLS handshake data when a driver opens a payslip. An ML-DSA leaf beneath a classical issuer doesn't make the certification path fully post-quantum.

Successful enrollment doesn't mean the update is ready for payday. At a pilot depot, measure the signed package and encoded chain. Can the oldest supported updater validate the chain to a trusted root and install the genuine fix before dispatch needs the laptop back? Does a payslip for a shift crossing midnight now show the correct overtime? Roll out only when supported updaters reject altered signed contents, untrusted certificate paths, and unauthorized publishers, and follow Contoso's revocation policy. Otherwise, keep the approved release process.

## More info

Use these references for Windows support, standardized parameter sets, certificate validation, and signature formats:

- [ML-DSA support in AD CS](/windows-server/identity/ad-cs/ml-dsa-overview)
- [Configure ML-DSA certificate templates](/windows-server/identity/ad-cs/configure-ml-dsa-certificate-templates)
- [FIPS 204: Module-Lattice-Based Digital Signature Standard](https://csrc.nist.gov/pubs/fips/204/final)
- [NIST security strength categories (section 4.A.5)](https://csrc.nist.gov/projects/post-quantum-cryptography/post-quantum-cryptography-standardization/evaluation-criteria/security-%28evaluation-criteria%29)
- [RFC 9882: ML-DSA in CMS](https://www.rfc-editor.org/rfc/rfc9882.html)
- [RFC 5280: Certificate path validation](https://www.rfc-editor.org/rfc/rfc5280.html)
- [RFC 9881: ML-DSA algorithm identifiers in X.509 certificates and CRLs](https://www.rfc-editor.org/rfc/rfc9881.html)
- [RFC 6960: OCSP response validation and freshness](https://www.rfc-editor.org/rfc/rfc6960.html)
- [RFC 3161: Trusted timestamp verification](https://www.rfc-editor.org/rfc/rfc3161.html)
- [Windows 11 release information and servicing dates](/windows/release-health/windows11-release-information)
- [Understanding executable file signing and protected content](/windows/win32/secbp/understanding-pe-signatures)
- [RFC 8446: TLS client and server CertificateVerify](https://www.rfc-editor.org/rfc/rfc8446.html)
