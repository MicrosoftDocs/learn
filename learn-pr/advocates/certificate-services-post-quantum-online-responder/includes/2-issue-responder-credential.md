The payroll release team signs app updates. The payroll server uses a different key to prove its identity to the app. The Online Responder needs neither of those keys. Its job is to sign a statement about the server certificate's status.

:::image type="content" source="../media/2-payroll-private-key-roles.svg" alt-text="Diagram that shows why the release team, payroll server, and Online Responder each use a separate private key.":::

The **OCSP Response Signing** certificate authorizes the responder to answer for the issuing CA. The responder signs each answer with its own private key.

Use the Certificate Templates console to prepare the signing template for the responder's computer account:

1. In `certtmpl.msc`, duplicate **OCSP Response Signing**. Give the copy a distinct display name, such as **PQC OCSP Response Signing**. Record the **Template name** separately from the display name. The responder wizard uses this internal name to identify the template.
1. On **Request Handling**, keep **Signature** as the purpose.
1. Set template compatibility for the CA to Windows Server 2008 or later. For the recipient, choose Windows Vista/Server 2008 or later. These template settings make CNG key storage providers available. They aren't the minimum operating systems for ML-DSA.
1. Select **Key Storage Provider** and `ML-DSA:65`. The public key size is fixed at 15,616 bits. The request hash is `NoHash`.
1. On **Extensions**, confirm that **OCSP Signing** (`1.3.6.1.5.5.7.3.9`) is the only application policy. Check that **Key Usage** allows digital signatures but excludes key encipherment and key agreement.
1. On **Security**, grant **Read**, **Enroll**, and **Autoenroll** to the responder **computer account**, not your administrator account. Review direct permissions and group memberships so that only approved responder computers have enrollment rights.
1. Preserve the issuing CA's **Read** access to the template. If you remove **Authenticated Users**, explicitly grant **Read** to the computer account of each CA that issues certificates from this template.
1. Select **OK** to save the duplicate. Allow Active Directory Domain Services (AD DS) replication to complete before publishing it.
1. On the pilot issuing CA, select **Certificate Templates > New > Certificate Template to Issue**. Publish the duplicate template.

:::image type="content" source="../media/2-responder-certificate-template.svg" alt-text="Diagram that shows the pilot CA publishing the ML-DSA template and the responder computer account enrolling for a signing certificate.":::
