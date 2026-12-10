The phase 1 pilot uses pure ML-DSA rather than a composite signature format. A composite ML-DSA signature combines classical and ML-DSA components. The verifier must support the composite format and verify both components; it doesn't select whichever one it recognizes. For signatures on unauthorized new messages, the construction retains security while at least one component remains secure and its common pre-hash remains collision-resistant. This isn't a fallback format for classical-only clients.

The AD CS support boundary differs for signatures and key establishment:

| Algorithm | Standard | What it does | AD CS status |
| --- | --- | --- | --- |
| Pure ML-DSA | FIPS 204 | Signs data | Available in phase 1 |
| ML-KEM | FIPS 203 | Establishes a shared secret by key encapsulation | Planned for phase 2 |
| Composite ML-DSA | RFC 10073 for X.509; Microsoft's overview cites its predecessor draft | Combines classical and post-quantum signatures | Planned for phase 2 |
| Composite ML-KEM | IETF draft cited by Microsoft | Combines classical and post-quantum key encapsulation | Planned for phase 2 |

Standards and product support are separate. RFC 10073 was published in November 2026; this doesn't establish that AD CS implements it or that a future implementation will conform to that version. The composite ML-KEM specification remains an Internet-Draft as of December 2026. Recheck both the standards status and Microsoft's support matrix before planning a pilot.

:::image type="content" source="../media/4-post-quantum-algorithm-support.svg" alt-text="Diagram that shows pure ML-DSA support in AD CS phase 1 and planned support for ML-KEM and composite algorithms in phase 2.":::

To enroll an ML-DSA certificate, use the Certificates MMC snap-in or `certreq.exe` on Windows 11 24H2 or 25H2 with KB5067036 or later. Run the pilot CA and Online Responder on Windows Server 2025 with KB5087539 or later. The responder can sign status responses with ML-DSA. Broader role-service coverage is planned. Don't assume Certificate Enrollment Policy Web Service (CEP) or Certificate Enrollment Web Service (CES) supports the same pilot. Network Device Enrollment Service (NDES) doesn't currently provide ML-DSA enrollment.

## What ML-DSA can't do in Windows Server AD CS

ML-DSA protects signatures. Issuing an ML-DSA certificate doesn't make an entire workload quantum-resistant. Use these limits to decide what can move to the new CA and what needs a different solution:

| What you need | Where ML-DSA stops |
| --- | --- |
| Keep intercepted payslips confidential | ML-DSA can contribute to server authentication when the TLS endpoints support it and the client validates the certificate and server identity. It can't encrypt a payslip or establish TLS session keys. Protection against future decryption depends on how the connection's traffic secrets are established, including any secrets inherited through resumption. |
| Upgrade an existing RSA or ECDSA hierarchy | AD CS doesn't support converting an existing CA to ML-DSA in place. Install a parallel hierarchy. A new publisher key doesn't change old signatures or remove a classical issuer signature from its certificate chain. |
| Keep an existing enrollment process | ML-DSA requires supported Windows updates, a signing-only template, and a compatible CNG key storage provider. A legacy cryptographic provider won't work. Certificates MMC and `certreq.exe` support enrollment; a device that can enroll only through NDES can't use that route for ML-DSA. |
| Send one update to every laptop | AD CS currently supports pure ML-DSA signatures, not composite signatures. An RSA-only updater can't fall back to RSA within an ML-DSA signature. Keep a separately signed RSA release for that group until its updater can verify both the new package signature and the certificate chain. |

:::image type="content" source="../media/4-certificate-deployment-limits.svg" alt-text="Diagram that shows ML-DSA pilot limits for TLS confidentiality, CA migration, enrollment, and RSA-only updaters.":::

## Which certificate templates can use ML-DSA?

Look at what the template requires the certificate holder's key to do, not just the template name. Before you issue an ML-DSA certificate, check compatibility, purpose, key usage, and application policies:

| Template setting | ML-DSA limitation |
| --- | --- |
| **Compatibility** | For the documented **Code Signing** and **Web Server** duplicates, check that **Certification Authority** is **Windows Server 2008** or later and **Certificate recipient** is **Windows Vista / Windows Server 2008** or later so CNG choices are available. These are template compatibility settings, not the actual operating-system support requirements. |
| **Request Handling > Purpose** | Set the purpose to **Signature**. Templates set to **Encryption** or **Signature and encryption** can't be used as-is. On the **Cryptography** tab, select an ML-DSA-capable CNG key storage provider. |
| **Key Usage** | RFC 9881 prohibits `keyEncipherment`, `dataEncipherment`, `keyAgreement`, `encipherOnly`, and `decipherOnly` for an ML-DSA public key. A payroll publisher or TLS server uses `digitalSignature`; a CA can use `keyCertSign` to sign certificates and `cRLSign` to sign revocation lists. |
| **Application Policies (enhanced key usage, or EKU)** | Microsoft's AD CS guidance excludes **Encrypting File System** and **Secure E-mail** from ML-DSA templates. Keep only the policy the workload needs, such as **Code Signing** or **Server Authentication**. Retain existing encryption certificates and private keys if users still need to decrypt files or messages. |

:::image type="content" source="../media/4-certificate-template-compatibility.svg" alt-text="Diagram that shows the compatibility settings, signature purpose, key usages, and application policies for an ML-DSA template.":::

For the payroll server, duplicate the built-in **Web Server** template rather than changing the production template. Change its default **Signature and encryption** purpose to **Signature**, keep **Server Authentication**, and remove **Key Encipherment**. This configures a signing certificate; it doesn't establish TLS interoperability. The server can use the certificate for authentication only when its TLS implementation can use the key and both endpoints support the required certificate and handshake signature algorithms. The client must validate the chain and the server's identity. Keep the production TLS credential unchanged until the actual pilot path passes these checks.
