Contoso Bakeries runs a central bakehouse and a chain of neighborhood shops. A domain controller (DC) authenticates users and computers and stores certificate templates in Active Directory. A root certification authority (CA) signs the enterprise issuing CA's certificate. The update publisher enrolls with the issuing CA for a code-signing certificate and signs payroll app updates on a release workstation. The payroll server uses its computer account to enroll with the same CA for a server authentication certificate. That certificate lets the app verify the server's identity before retrieving a payslip.

:::image type="content" source="../media/1-payroll-certificate-architecture.svg" alt-text="Diagram that shows the domain controller and certificate authorities serving the payroll publisher and server.":::

On the release workstation, the update publisher signs the update with its private code-signing key. Before installing the update, the break-room laptop verifies the signature using the public key in the update publisher's certificate.

:::image type="content" source="../media/1-bakehouse-payroll-rollout.svg" alt-text="Diagram that shows the bakehouse testing the 4 a.m. pay premium before releasing the update to shops.":::

On payday, bakers check the Windows payroll app on the break-room laptop to see how much dough they've made. In the next release, each payslip lists the extra pay for a 4 a.m. start on its own line.

Opening a payslip requires a different check compared to determining the authenticity of the software package. The app connects to the payroll server over Transport Layer Security (TLS). The server uses a machine key to prove its identity. 

:::image type="content" source="../media/1-payroll-trust-paths.svg" alt-text="Diagram that shows the laptop checking a signed update and a TLS connection using certificates from one issuing CA.":::

The two payroll roles use different templates and keys. Grant enrollment only to the account that needs each certificate:

| Role | Template | Private key | Enrollment permissions |
| --- | --- | --- | --- |
| Update publisher: signs payroll app releases | **PQC Code Signing**, a copy of **Code Signing** | ML-DSA-44 user key on the release workstation | Only the publisher's user account can enroll. It needs **Read** and **Enroll**. |
| Payroll server: proves its identity to the app over TLS | **PQC Payroll TLS**, a copy of **Web Server** limited to **Server Authentication** | ML-DSA-65 machine key on the payroll server | Only the payroll server's computer account can enroll. It needs **Read** and **Enroll**. |

:::image type="content" source="../media/1-payroll-enrollment-roles.svg" alt-text="Diagram that shows separate templates, keys, and enrollment rights for the publisher and payroll server.":::

The pilot assumes this environment:

- **Certificate authorities:** A prepared ML-DSA-87 root CA and an ML-DSA-65 enterprise issuing CA on Windows Server 2025 with KB5087539 or later. These parameter sets are choices for this pilot, not requirements for those CA roles. Keep the classical production hierarchy in service.
- **Template management:** Use a privileged access workstation running Windows 11 version 24H2 or 25H2 with KB5067036 or later and the AD CS management tools installed. To manage templates, use an account with Domain Admins membership or equivalent delegated rights.
- **Enrollment:** The publisher enrolls on the domain-joined release workstation running Windows 11 version 24H2 or 25H2 with KB5067036 or later. The domain-joined payroll server runs Windows Server 2025 with KB5087539 or later and enrolls using its computer account. Both hosts create their private keys with Microsoft Software Key Storage Provider.
- **Relying party:** The break-room laptop runs Windows 11 version 24H2 or 25H2 with KB5067036 or later. Its certificate-validation environment trusts the pilot root and can obtain the required issuing certificates and revocation information.

:::image type="content" source="../media/1-parallel-certificate-authorities.svg" alt-text="Diagram that shows the new ML-DSA hierarchy beside the classical CAs, which remain in service.":::

These host configurations define the prepared pilot. They aren't claims about the earliest supported build for every role, and they don't establish application compatibility. Confirm algorithm availability on each host before starting.

The application flows assume compatible pilot components. Before using the publisher's certificate, confirm ML-DSA-44 support in the signing tool, package or signature format, and updater's verification component on their deployed versions. Before using the server certificate, confirm that both TLS endpoints support its ML-DSA-65 authentication key and the algorithms in its certificate chain. Successful enrollment alone doesn't establish either application outcome.

:::image type="content" source="../media/1-pilot-certificate-compatibility.svg" alt-text="Diagram that shows ML-DSA-44 checks for signed updates and ML-DSA-65 key and chain checks for TLS.":::

## Certificate template overview

A certificate template is a reusable set of rules stored in Active Directory Domain Services (AD DS). It tells the client what kind of key to create and the CA what certificate to issue. For example, Contoso's code signing template specifies the signing algorithm, the allowed use, and how long the certificate is valid. Its permissions let the publisher enroll without giving the payroll server the same right.

:::image type="content" source="../media/1-certificate-template-overview.svg" alt-text="Diagram that shows Active Directory storing template rules, an enterprise CA issuing certificates, and eligible accounts enrolling.":::

AD DS stores templates in the forest's **Configuration** partition under **Services > Public Key Services > Certificate Templates**. This partition replicates to every domain controller in the forest, so all domains share the same template definitions. Each forest maintains its own set.

Only **enterprise CAs** can issue certificates from AD CS templates. Although the template definition is forest-wide, you publish it only on the enterprise root or subordinate CAs that should issue certificates from it. A **standalone CA** can't use templates, whether it's a root or a subordinate. Instead, the requester supplies the certificate details in the request, and the standalone CA applies its own issuance policy.

:::image type="content" source="../media/1-certificate-authority-template-policy.svg" alt-text="Diagram that shows an enterprise CA using a directory template and a standalone CA applying its own issuance policy.":::

## Why duplicate a certificate template?

Enterprise CAs in the forest share template definitions. If you change a template in place, the new settings can affect enrollments and renewals on every CA that issues certificates from it. Certificates already issued don't change. Some built-in templates, including **Code Signing**, are version 1 templates: you can change their permissions, but you need a copy to change the signing algorithm.

For the code-signing template, give the copy a distinct name, grant enrollment only to the payroll publisher, and publish it only on the pilot issuing CA. That lets you test ML-DSA without changing how the shops enroll or renew. If you need to stop the pilot, remove the copy from the CA's issuance list and leave the original template in place.

:::image type="content" source="../media/1-duplicate-template-pilot.svg" alt-text="Diagram that shows shops using the original template while only the payroll publisher enrolls from the pilot copy.":::

## Choose a built-in template to adapt

Some existing templates already have **Purpose** set to **Signature**. When choosing a template to adapt, select the one that matches the job. For payroll releases, duplicate **Code Signing**. For a responder that signs certificate status information, duplicate **OCSP Response Signing** instead. The **Signature** setting tells Windows what the key is for, not which signing algorithm to use. On the duplicate's **Cryptography** tab, set **Provider Category** to **Key Storage Provider**, then select an ML-DSA parameter set, such as `ML-DSA:44` for the payroll publisher.

These are the built-in signing templates, grouped by role:

| Group | Built-in templates |
| --- | --- |
| User and signing | User Signature Only; Authenticated Session; Code Signing; Trust List Signing; Exchange Signature Only |
| Enrollment agents | Enrollment Agent; Exchange Enrollment Agent (Offline request); Enrollment Agent (Computer) |
| PKI services | Root Certification Authority; Subordinate Certification Authority; Cross Certification Authority; OCSP Response Signing |

:::image type="content" source="../media/1-signature-templates-by-role.svg" alt-text="Diagram that shows built-in signing templates for users, enrollment agents, and public key infrastructure services.":::

Some mixed-purpose templates also make good starting points. For the payroll server, duplicate **Web Server** and change **Signature and encryption** to **Signature**. For client TLS, you might adapt **User** or **Computer**. In each copy, keep only the required authentication policy and remove encryption key usages. Don't choose ML-DSA for an encryption-only workload such as **Basic EFS**. ML-DSA can sign data, but it can't encrypt files.
