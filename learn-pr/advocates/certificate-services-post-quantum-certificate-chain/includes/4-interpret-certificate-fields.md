A depot technician reviewing Friday's overtime fix sees **ML-DSA-44** under **Public key** in `pilot-signer.cer`. Should Contoso hold the release and request a new certificate, or is the technician looking at the wrong field for the issuing CA's level 3 requirement? You don't need private keys or CA permissions to inspect these public certificates. For this inspection, use Windows 11 Pro, Enterprise, or Education version 25H2 with KB5067036 or later installed and current applicable updates. Open a command prompt in the folder containing the pilot's exported `root.cer`, `issuing-ca.cer`, and `pilot-signer.cer` files, then run:

```cmd
certutil -dump root.cer
certutil -dump issuing-ca.cer
certutil -dump pilot-signer.cer
```

In `pilot-signer.cer`, **Signature Algorithm** tells you how the issuing CA signed the certificate. **Subject Public Key Info**, shown as **Public key** in the certificate viewer, describes the publisher's own key. The ML-DSA-65 public key in `issuing-ca.cer` verifies the publisher certificate. The ML-DSA-87 public key in `root.cer` verifies the issuing CA certificate.

The pilot certificates have these issuer and subject algorithms:

| Certificate | Signature algorithm: issuer's key | Public key algorithm: subject's key |
| --- | --- | --- |
| Root | ML-DSA-87 (root) | ML-DSA-87 (root) |
| Issuing CA | ML-DSA-87 (root) | ML-DSA-65 (issuing CA) |
| Payroll app publisher | ML-DSA-65 (issuing CA) | ML-DSA-44 (publisher) |

![Diagram that shows issuer signatures and subject keys in the root, issuing CA, and publisher certificates.](../media/4-certificate-chain-fields.svg)

There's no need to replace the publisher's certificate just because the two fields differ. The CA's ML-DSA-65 signature is the one Contoso's level 3 rule covers. The publisher's ML-DSA-44 public key is for a different object: the overtime update. A **composite signature** combines signatures from different algorithms on the *same* data. That's not what the technician found here. Reading the fields doesn't clear the release for installation. The updater must validate the certificate chain and its permitted code-signing use, verify the signature over the package's signed contents, and confirm that the authenticated signer is authorized to publish this payroll update. A valid certificate from a trusted CA doesn't automatically authorize its holder to replace the payroll app.

![Diagram that shows a composite signature on one object versus separate signatures on a certificate and payroll update.](../media/4-composite-payroll-signatures.svg)

Now suppose the publisher still has an ML-DSA-44 key, but an RSA issuing CA signs its certificate. The publisher's update signature uses ML-DSA, while the certificate's issuer signature uses RSA. A verifier that supports both algorithms could validate that path, but it isn't an all-post-quantum certification path. The ML-DSA leaf key doesn't protect the RSA signature that authenticates its identity. Inspect the signatures on the leaf and issuing CA certificates up to the configured trust anchor, not just the leaf's public key. The root is trusted through its configured trust-anchor information, not because its self-signature establishes trust.
