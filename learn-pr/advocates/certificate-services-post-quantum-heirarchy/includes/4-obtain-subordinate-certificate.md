Before the payroll publisher can enroll, Contoso's domain-joined issuing CA needs a certificate from the offline pilot root. Take the issuing CA's request file to the root administrator on approved media. The root CA signs the issuing CA's certificate. Bring the signed certificate back to the issuing server and install it. Each CA keeps its own private key.

Contoso chooses ML-DSA-65 (NIST category 3) for the online issuing CA. It offers a higher security margin than ML-DSA-44 and produces smaller signatures than ML-DSA-87. When a shop laptop downloads the issuing CA's CRL, the signature is 3,309 bytes instead of 4,627. The same saving applies to each payroll publisher certificate the issuing CA signs. The issuing CA's own certificate still carries the root's ML-DSA-87 signature.

On the issuing server, open the AD CS configuration wizard. Choose **Enterprise** as the setup type, **Subordinate CA** as the CA type, and **Create a new private key**. On the **Cryptography for CA** page, select `ML-DSA:65#Microsoft Software Key Storage Provider`. Confirm that the wizard shows **15,616 bits** for the issuing CA's public key. Leave the hash algorithm at `NoHash`.

The issuing CA creates a request containing its public key. The root CA uses that request to issue and sign the issuing CA's certificate. Choose the route that matches the root's connectivity:

- **Reachable parent:** Select **Send a certificate request to a parent CA** and identify the pilot root. Don't select the production RSA parent.
- **Offline parent:** Select **Save a certificate request to a file**. Take the request to the offline root for approval and issuance. Back on the issuing server, select **All Tasks > Install CA Certificate** in the CA console. Install the certificate returned by the root, then start the service. The issuing CA's private key stays on that server.

![Diagram that shows the issuing CA sending a request to the offline root and receiving its signed certificate.](../media/offline-issuance.svg)

Use Contoso's trusted distribution channel to install the pilot root certificate in the payroll updater's trust store. Keep the RSA root there too. A spare laptop still needs to accept supported RSA-signed releases.

Check the CDP in the new issuing CA certificate. Publish the root's current CRL at that location and replace it before it expires. Laptops must be able to retrieve the CRL while the root is offline.

## Sign payroll updates before distribution

When the overnight pay rate changes, the payroll team doesn't send the update to either CA. The issuing CA signs the payroll publisher's certificate. The publisher uses its own private key to sign each approved update:

1. **Enroll the publisher.** Duplicate the **Code Signing** template as `Payroll Pilot Code Signing`. Keep the **Code Signing** extended key usage (EKU). It tells the updater what the certificate is for. Set the purpose to **Signature**. Choose a CNG key storage provider and an ML-DSA parameter set for the publisher's key.

   Publish the template only on the pilot issuing CA. The template's **Enroll** permission controls who can obtain the certificate. Grant it only to the payroll release-signing identity. On the protected signing host, use that identity to generate a key pair. Make the private key nonexportable and request a certificate for the public key.

1. **Sign the approved package.** Payroll first tests the overnight rate change and approves the build. The release pipeline sends the finished package to the protected signing host. There, select the pilot publisher certificate and sign with its matching private key. Use a tool that supports ML-DSA for the package format. Neither the build server nor the distribution site receives the private key.

1. **Test with the payroll updater.** Stage the signed package on a spare laptop. The updater must verify the expected publisher's signature, build the chain to the pilot root, and check revocation. Test a modified copy too. The updater must reject it.

   **Stop the pilot release** if any check fails or the updater doesn't support ML-DSA. If all checks pass, publish the original signed package to the pilot channel. Don't rebuild or repackage it. Regular shop laptops keep receiving the RSA-signed release.

![Diagram that shows publisher enrollment, ML-DSA signing, and a pilot laptop test that determines whether a payroll update is released.](../media/payroll-pilot-release.svg)
