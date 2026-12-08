Suppose IT signs the next payroll update with ML-DSA instead of RSA. Will employees still be able to install it? AD CS issues the publisher's certificate, but the payroll app's updater decides whether to accept the package. To answer the question, follow one update from the publisher's signing tool to an employee's laptop.

Start with the publisher: record the certificate template, enrollment route, private-key provider, signing tool and version, and package format. Select the intended pilot credential using the tool's supported mechanism, then inspect the produced artifact to confirm the package signature actually uses ML-DSA and the intended publisher key. The issuer's signature on the certificate is a separate check. Record the verification component and policy used by each target updater configuration; CA issuance or operating-system support doesn't establish support in every signing tool or package format.

Test the oldest supported updater and each other materially different supported verification configuration. The updater must verify the authenticated package content, validate the publisher's chain, and enforce the expected payroll publisher and application identity. Document how that authorization survives an intended certificate or key rollover. If issuance and trust are restricted to the payroll publisher, the updater doesn't necessarily need a new pinning mechanism. Trusting a CA that also certifies other publishers doesn't authorize all of them to publish payroll updates. For example, Windows might trust the new root while the updater accepts only the publisher's original RSA key.

Check whether the existing certificate serves more than one purpose. A compatible TLS implementation can use ML-DSA to authenticate a peer. ML-DSA can't establish a shared secret or decrypt data. If a user certificate also protects encrypted files, keep the decryption key and its recovery process; issuing an ML-DSA signing certificate won't unlock those files.

:::image type="content" source="../media/5-payroll-workload-trust.svg" alt-text="Diagram that shows payroll update checks, when ML-DSA can authenticate a TLS server, and why file decryption needs a separate key.":::

## Enroll a pilot without changing production templates

Duplicate the workload's template rather than editing the one current clients renew against.

On the duplicate of the **Code Signing** or **Web Server** template, set **Compatibility > Certification Authority** to **Windows Server 2008** or later and **Certificate recipient** to **Windows Vista / Windows Server 2008** or later. These settings make Cryptography Next Generation (CNG) providers available in the template. They don't enable ML-DSA on those older operating systems. Use a Windows Server 2025 CA with KB5087539 or later and a Windows 11 24H2 or 25H2 enrollment client with KB5067036 or later.

Set **Request Handling > Purpose** to **Signature**. On the **Cryptography** tab, select the **Key Storage Provider** category, a provider that supports ML-DSA, and the required parameter set: `ML-DSA:44`, `ML-DSA:65`, or `ML-DSA:87`. Keep only the extended key usage the application needs, such as **Code Signing**. Remove key encipherment and key agreement usages. Publish the duplicate only on the new issuing CA and restrict enrollment to the pilot group.

:::image type="content" source="../media/5-pilot-signature-template.svg" alt-text="Diagram that shows a copy of the production template published only on the pilot CA, with enrollment restricted to the pilot group.":::

On the pilot client, request a certificate through the Certificates MMC snap-in or `certreq.exe`. Test the route the workload actually uses: a successful manual request doesn't unblock a device that can enroll only through Network Device Enrollment Service (NDES), which doesn't support ML-DSA enrollment.

## Prove the workload can run, renew, and recover

If clients use Online Certificate Status Protocol (OCSP), configure the Online Responder for the pilot issuer and make sure it signs status responses with ML-DSA. If clients find the responder through the certificate's Authority Information Access (AIA) extension, configure and test its URL before issuance. Inspect a new certificate to confirm it contains that URL. Changing the AIA configuration doesn't update certificates you've already issued.

Before moving a production signer, use pilot credentials to collect evidence for each operation:

| Operation | Evidence to collect |
| --- | --- |
| Sign and verify | Inspect the actual package signature and signer. Confirm each supported updater accepts an authorized ML-DSA pilot release and rejects an unsigned package, altered authenticated payload or security-relevant signed metadata, an untrusted chain, and a signer outside its publisher-authorization policy. Check the required signing purpose and that the updater installs the content it verified. Test classical releases for cohorts whose policy still permits them. |
| Authenticate the TLS server | Use the actual client, hostname, TLS terminator, and production-equivalent proxy path for a fresh certificate-authenticated connection. Prove that the presented leaf contains the intended ML-DSA key, the handshake uses an ML-DSA signature scheme, and chain and server-identity validation succeed, using product diagnostics or equivalent evidence. Confirm an untrusted chain and wrong hostname are rejected. Assess each terminated TLS hop; resumption or a fallback classical credential isn't proof of ML-DSA authentication. |
| Renew and revoke | Renew the pilot certificate and confirm the application selects and authorizes the intended replacement. Revoke a disposable test certificate, publish a fresh certificate revocation list (CRL), and confirm clients enforcing revocation reject that certificate because of its revoked status, using current status for the correct certificate and issuer. If clients use OCSP, configure the responder for the new issuer, inspect an actual response to confirm its ML-DSA signature algorithm, and confirm the client validates and acts on it according to policy. |
| Recover and roll back | Restore the CA database and access to its signing key in isolation. Rehearse a policy-approved return of the pilot workload to its classical credential without removing trust needed for artifacts already signed. Keep the old hierarchy's issuer certificates and revocation services available for as long as workloads depend on them. |

Move only the workloads that pass. If IT can target releases to tested updater and verification configurations, it can pilot ML-DSA on compatible laptops and keep older ones on the classical signing path. If all laptops must receive the same package, defer the switch until every required updater accepts it.

## Signatures, signing, and encryption

A signature lets the payroll updater detect a change and attribute the package to a signing key. A sufficiently capable quantum computer could undermine that attribution for RSA or ECDSA. The risk isn't that yesterday's genuine update changes; it's that tomorrow's forged update could appear to come from IT.

To decide what to migrate first, ask how much longer devices will accept updates that depend on the current key or root. That's the **remaining trust lifetime**. For example, a firmware publisher's signing certificate might expire next year, but devices could trust its RSA root for another ten years. Renewing the publisher's certificate under the same root doesn't remove that dependency. If the root is built into the firmware, the publisher may need to sign one update with its current key to install the new root and add ML-DSA verification support. Start with devices that will stay in service the longest and are hardest to update.

:::image type="content" source="../media/5-firmware-trust-lifetime.svg" alt-text="Diagram that shows a one-year signing certificate, a root trusted for ten years, and a firmware update that introduces ML-DSA.":::

*Harvest now, decrypt later* is a confidentiality risk. Someone could record the encrypted payslip connection today, hoping to recover its session keys later. ML-DSA signatures can protect a firmware update against forgery. They can't change how a recorded session established its traffic secrets, including any secrets inherited through resumption.

:::image type="content" source="../media/5-quantum-risk.svg" alt-text="Diagram that shows how forged signatures threaten firmware updates and how future decryption threatens recorded TLS traffic.":::

For domain authentication and TLS, identify which peer verifies the credential. For code signing, identify the executable or device that verifies the artifact. For device enrollment, identify how the device requests a certificate. Support at the CA doesn't answer any of those questions.
