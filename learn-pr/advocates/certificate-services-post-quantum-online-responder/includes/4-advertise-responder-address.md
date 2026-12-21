Last week's payroll certificate tells the pilot laptop where to download the issuer's certificate. It doesn't tell the laptop where to ask for status. The next payroll test certificate needs both addresses.

In the Authority Information Access (AIA) extension, each address has a purpose called an *access method*. Windows can use **CA Issuers** to download the issuing CA's certificate and **OCSP** to ask about the payroll certificate's status.

Contoso's OCSP address uses HTTP. There's no TLS certificate at that endpoint. The laptop verifies the responder's ML-DSA signature on the answer itself.

For comparison, suppose Contoso puts an HTTPS endpoint in front of a responder array. Its TLS certificate authenticates the endpoint. The responder still signs OCSP answers with a separate key.

If the CA signs that TLS certificate with ML-DSA, the laptop must support ML-DSA to verify the signature. Adding another responder won't change what the laptop can verify.

Before changing the CA, open a recent payroll certificate issued by the pilot CA. On the **Details** tab, select **Authority Information Access** and record every **CA Issuers** download location.

On the pilot issuing CA, open `certsrv.msc`. Go to **Properties > Extensions > Authority Information Access (AIA)**. Confirm that the existing issuer entries correspond to the locations you recorded. This change affects new certificates from this CA, not just payroll certificates.

Add an HTTP address with the responder's fully qualified domain name and the path `/ocsp`. For example, if the responder's name is `ocsp.contoso.example`, enter `http://ocsp.contoso.example/ocsp`. Set these flags **only for the new entry**:

| Flag | Setting | Reason |
| --- | --- | --- |
| Include in the online certificate status protocol (OCSP) extension | Select | Tells Windows to send status requests to this address. |
| Include in the AIA extension of issued certificates | Clear | Keeps Windows from using this address to download the issuer's certificate. |

Keep the existing issuer download entries. Restart Certificate Services on the issuing CA when prompted. Last week's payroll certificate still has its original AIA. A restart can't change a certificate the CA has already signed.

**After the restart**, request the disposable certificate on the designated test computer:

1. Open `certlm.msc` to use the **Local Computer** certificate store. Under **Personal**, right-click **Certificates** and select **All Tasks > Request New Certificate**.
1. Choose the pilot CA's ML-DSA copy of **Web Server**, not the built-in template. The copy must use **Signature** as its purpose and **Server Authentication** as its only application policy. Supply the approved test name if prompted, then select **Enroll**.
1. Open the issued certificate's **Details** tab. Confirm that **Issuer** identifies the pilot issuing CA, **Public key** shows the template's ML-DSA parameter set, and **Enhanced Key Usage** shows **Server Authentication**. The CA's **Signature algorithm** alone doesn't tell you which public key the test computer uses.
1. Record the issuer and serial number. Export only the public certificate as `ocsp-probe.cer` and copy it to the pilot laptop. Leave the private key on the test computer. Don't bind the certificate to the live payroll service.

:::image type="content" source="../media/4-certificate-status-exchange.svg" alt-text="Diagram that shows how the CA publishes a CRL and the responder uses it to answer the client's status request.":::
