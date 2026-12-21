The publisher signs the update and signs out of the release workstation for the night. At 4 a.m., the payroll server still has to prove its identity to the first baker's laptop. Give the publisher's user account a profile for signing code. Give the server's computer account a profile for server authentication.

Both pilot certificates list **Digital Signature** under **Key Usage**. That tells you the keys are for signing. It doesn't tell you what each signature is for.

Look under **Application Policies** for the enhanced key usage (EKU). The laptop updater expects **Code Signing** on the publisher's certificate. The payroll app expects **Server Authentication** on the server's certificate.

An **object identifier (OID)** is a dotted number that identifies a permitted use in the certificate's EKU extension. For example, Windows displays **Code Signing** for `1.3.6.1.5.5.7.3.3`. The OID stays the same whether the publisher signs with RSA or ML-DSA.

The payroll pilot needs code signing and server authentication. Use a separate client authentication template if a TLS client also needs to prove its identity. Each profile uses Digital Signature without Key Encipherment or Key Agreement:

| Source template | Change in the duplicate | Application policy | Account that enrolls |
| --- | --- | --- | --- |
| Code Signing | To expose the key storage provider options, set CA compatibility to Windows Server 2008 or later and recipient compatibility to Windows Vista / Server 2008 or later. Keep **Signature** and select `ML-DSA:44`. | Code Signing (`1.3.6.1.5.5.7.3.3`) | Authorized payroll publisher |
| Web Server | On **PQC Payroll TLS**, set **Signature**, select `ML-DSA:65`, and build the DNS SAN from AD DS. | Server Authentication only (`1.3.6.1.5.5.7.3.1`) | Payroll server computer account |
| User or Computer for client TLS | Select **Signature** and your ML-DSA parameter set. Remove Encrypting File System and Secure E-mail. | Client Authentication (`1.3.6.1.5.5.7.3.2`) | Authenticating user or computer |

:::image type="content" source="../media/3-enrollment-context.svg" alt-text="Diagram that shows the publisher key on the release workstation and the authentication key on the payroll server.":::

The server certificate helps the laptop identify the payroll server. TLS uses separate session keys to encrypt the payslip. Protection against future decryption depends on how TLS establishes those keys. An ML-DSA certificate alone isn't enough. Before rollout, confirm that the payroll app accepts the server certificate.
