ML-DSA (Module-Lattice-Based Digital Signature Algorithm) is a post-quantum signing algorithm standardized in NIST FIPS 204. The publisher still signs an update with a private key, and the break-room laptop verifies it with the public key. A sufficiently powerful quantum computer could recover RSA signing keys by factoring large integers or ECDSA signing keys by solving elliptic-curve discrete logarithms. ML-DSA instead relies on lattice problems for which no efficient quantum algorithm is known. Its public keys and signatures are typically larger than those used for RSA or ECDSA.

## Configure the publisher's code-signing template

For payroll releases, configure ML-DSA on **PQC Code Signing**, the pilot's copy of the built-in **Code Signing** template. A template copy starts with the original's cryptographic settings, so ML-DSA might not appear in its algorithm list. Leave the original unchanged so the shops can enroll and renew as before.

Check two settings on the duplicate:

- **Purpose** controls which operations the template requests. Choose **Signature** because ML-DSA can't encrypt data.
- **Provider Category** controls which kind of provider creates the key. Choose **Key Storage Provider** to use Windows Cryptography Next Generation (CNG). A legacy provider can't create the publisher's ML-DSA key.

:::image type="content" source="../media/2-signature-template-options.svg" alt-text="Diagram that shows Signature as the template purpose and Key Storage Provider as the provider category for ML-DSA.":::

On the privileged access workstation, duplicate the built-in **Code Signing** template and configure the copy:

1. In `certtmpl.msc`, right-click the source template and select **Duplicate Template**.
1. On **Compatibility**, set **Certification Authority** to **Windows Server 2008** or later. Set **Certificate recipient** to **Windows Vista / Server 2008** or later. These settings show the CNG options in the editor. Older operating systems still don't support ML-DSA.
1. On **Request Handling**, set **Purpose** to **Signature**.
1. On **Cryptography**, select **Key Storage Provider**. For the payroll publisher, choose `ML-DSA:44`.
1. Check **Minimum key size**. The ML-DSA parameter set fixes this value. Under **Request hash**, expect `NoHash` because ML-DSA handles hashing internally.

:::image type="content" source="../media/2-configure-code-signature-template.svg" alt-text="Diagram that shows how to set compatibility, signature purpose, key provider, and ML-DSA parameters on a Code Signing copy.":::

Before publishing **PQC Code Signing**, review these settings on the duplicate:

| Template tab | What to consider for the payroll pilot |
| --- | --- |
| **General** | Set **Template display name** to **PQC Code Signing** and confirm **Template name** is `PQCCodeSigning`. Set validity and renewal periods that give the publisher time to test a replacement before the certificate expires. |
| **Subject Name** | Select **Build from this Active Directory information** to identify the publisher by its directory account rather than a name supplied in the request. |
| **Request Handling** | Leave **Allow private key to be exported** cleared so the publisher can't export the signing key from the release workstation. |
| **Security** | Restrict **Enroll** to the payroll publisher. Both the publisher and the issuing CA need **Read** access to the template. |
| **Issuance Requirements** | Select **CA certificate manager approval** if requests need manual review. An authorized certificate manager must approve and issue the request before the requester can retrieve and install the certificate. Record the issuing CA and request ID when a request is pending. |
| **Superseded Templates** | Don't list the original **Code Signing** template. The shops should keep using it during the pilot. |

Select **OK** to save the code-signing template.

## Configure the payroll server's TLS template

When the app opens a payslip, it checks that the server certificate names the host it connected to. In this pilot the app uses the payroll server's fully qualified DNS name, not an alias. Use the DNS name on the server's AD DS computer account so the requester doesn't have to supply one.

:::image type="content" source="../media/2-payslip-server-identity.svg" alt-text="Diagram that shows the payroll app checking the server certificate and TLS handshake signature before requesting a payslip.":::

On the privileged access workstation, create the server template separately from the publisher's template:

1. In `certtmpl.msc`, right-click **Web Server** and select **Duplicate Template**. On **Compatibility**, set **Certification Authority** to **Windows Server 2008** or later and **Certificate recipient** to **Windows Vista / Server 2008** or later to expose the CNG settings.
1. On **General**, set **Template display name** to **PQC Payroll TLS** and confirm **Template name** is `PQCPayrollTLS`. Set the validity and renewal periods to allow time to replace the certificate on the pilot TLS endpoint. Don't supersede the built-in **Web Server** template.
1. On **Request Handling**, change **Purpose** from **Signature and encryption** to **Signature**. Leave **Allow private key to be exported** cleared. On **Cryptography**, choose **Key Storage Provider** and select `ML-DSA:65`. The parameter set fixes the minimum key size. **Request hash** should show `NoHash`.
1. On **Subject Name**, select **Build from this Active Directory information** and use **Common name** for the subject format. Under **Include this information in alternate subject name**, select **DNS name**. The resulting **Subject Alternative Name** (SAN) must contain the name the payroll app uses.
1. On **Extensions**, edit **Application Policies** so only **Server Authentication** (`1.3.6.1.5.5.7.3.1`) remains. Under **Key Usage**, keep **Digital Signature**, not **Key Encipherment** or **Key Agreement**. The server signs during TLS authentication. Its certificate key doesn't encrypt the payslip.
1. On **Security**, give the payroll server's computer account **Read** and **Enroll**. Remove enrollment rights for other users and computers on this copy, but retain the issuing CA's **Read** access. Leave **Autoenroll** off for this manual pilot. Select **OK** to save the template.
