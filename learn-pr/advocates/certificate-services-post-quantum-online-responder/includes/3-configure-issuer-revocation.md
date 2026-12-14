The bakery laptop trusts Contoso's root CA. But the pilot issuing CA signed the payroll server certificate. If you revoke that certificate, the responder needs the issuing CA's updated revocation list.

:::image type="content" source="../media/3-payroll-certificate-issuer.svg" alt-text="Diagram that shows why the responder needs the pilot issuing CA's updated CRL rather than the root CA's CRL.":::

A revocation configuration tells the responder which revocation data and signing credential to use for one CA. Here, the payroll server certificate is the **leaf**. Select the pilot CA that issued it, not Contoso's root CA.

:::image type="content" source="../media/3-issuer-revocation-configuration.svg" alt-text="Diagram that shows how the revocation configuration pairs the issuer's CRL with the responder's signing certificate.":::

On the responder, configure the pilot issuer:

1. Open `ocsp.msc`. Under **Revocation Configuration**, select **Add Revocation Configuration**. Name it for the issuer, for example `Payroll Pilot Issuing CA`.
1. Choose an **existing enterprise CA**. Browse the CA certificates published in Active Directory and select the pilot issuing CA certificate.
1. Choose **Automatically select a signing certificate** and **Auto-Enroll for an OCSP signing certificate**.
1. Set **Certification authority** to the pilot issuing CA. For **Certificate Template**, choose the internal name of the ML-DSA OCSP Response Signing template published on that CA, such as `PQCOCSPResponseSigning`. Finish the wizard.
1. Open **Array Configuration**, even for a single responder. On the pilot responder, look for **Signing Certificate: OK**. Also confirm that **Revocation Provider Status** shows success. Record where the provider retrieves the pilot CA's CRLs so you can check those locations after revocation.

If the wizard doesn't list the template, check its internal name, AD DS replication, publication on the selected CA and the permissions of the CA and responder computer accounts. Don't substitute another template.

Select **View Signing Certificate > Details**. Check the certificate the responder selected, not just the settings on the template:

| Field | What to check or record |
| --- | --- |
| **Issuer** | The pilot issuing CA issued the signing certificate directly. |
| **Enhanced Key Usage** | Look for **OCSP Signing** (`1.3.6.1.5.5.7.3.9`). |
| **Valid from** and **Valid to** | The current time falls within the certificate's validity period. |
| **Public key** | Expect ML-DSA-65 (15,616 bits) for this template. The responder signs OCSP answers with the matching private key. |
| **Signature algorithm** | This shows how the issuing CA signed the responder's certificate with the CA's own private key. |
| **Thumbprint** | Record the thumbprint and inspection time before the first client check. |

Both algorithm fields might show `65`. That number identifies the ML-DSA parameter set, not a particular key or certificate. The thumbprint identifies the selected certificate.

:::image type="content" source="../media/3-responder-certificate-fields.svg" alt-text="Diagram that shows how the responder's public key differs from the CA signature on its certificate.":::
