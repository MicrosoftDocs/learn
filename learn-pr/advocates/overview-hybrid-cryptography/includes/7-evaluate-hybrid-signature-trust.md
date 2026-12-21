The gateway accepted Lynette's connection. The intake service now receives a report that claims to be revision 3. It needs evidence about the report's author, not another copy of the gateway certificate.

## Identify who signed what

A **digital signature** lets the service check whether the matching private key signed these exact bytes. The service still needs to answer two questions. Does that key belong to Lynette? Is she authorized to approve report S-104?

The following signatures answer different questions:

| Signature | Signer | What the verifier learns |
| --- | --- | --- |
| Certificate signature | Certificate issuer | The issuer links a public key to a named subject. The certificate limits how the key can be used. |
| TLS `CertificateVerify` | Gateway | The gateway controls the signing key for this handshake. |
| Report signature | Lynette, through her signing app | The signature covers the report and its stated purpose. The service must still check Lynette's identity and authority. |

:::image type="content" source="../media/7-signature-roles.svg" alt-text="Diagram that shows the issuer signing a certificate, the gateway signing the TLS handshake and Lynette signing S-104.":::

The RSA key in the gateway certificate doesn't determine the issuer's signature algorithm. Inspect the issuing chain separately. Selecting a hybrid TLS group changes none of these signatures.

How does the intake service know which public key belongs to Lynette? A **certificate authority (CA)** signs a certificate that links her identity to her key.

In this example, Contoso already trusts a root CA. That root certifies an intermediate CA, which in turn issues Lynette's certificate. Here's the path for one of her two report signatures:

:::image type="content" source="../media/7-certificate-path.svg" alt-text="Diagram that shows a trusted root certifying the issuing CA, which certifies the public key Contoso uses to verify S-104.":::

To review report S-104, check the report signature with Lynette's public key. Then verify the **trust path** to Contoso's trusted root. The issuing CA's public key verifies Lynette's certificate. The root's public key verifies the issuing CA's certificate.

The service also checks that each certificate permits its intended use. A valid path links the key to Lynette. Contoso's own policy determines whether she can approve this report.

## Compare parallel and composite signatures

RSA-PSS is a traditional RSA signature scheme. The **Module-Lattice-Based Digital Signature Algorithm (ML-DSA)** is a post-quantum signature algorithm. Despite the similar name, ML-KEM establishes secrets and can't sign a report.

Contoso can express a requirement for both signature types in two ways:

| Approach | What the application receives | Where the two checks happen |
| --- | --- | --- |
| Parallel signatures | Two signature values with their respective key references | The application or document profile enforces the requirement to verify both. |
| Composite ML-DSA | One composite signature and one composite public key containing the components | The specified verification algorithm requires both component checks to succeed. |

One composite X.509 certificate can link both component public keys to Lynette. The service must still validate the issuer's signature and the rest of the trust path.

The CA can also use a composite signature to issue a certificate. Suppose Contoso's CA signs Lynette's certificate with two private keys. The intake service uses the CA's composite public key to verify both parts of that one signature.

:::image type="content" source="../media/7-composite-signature.svg" alt-text="Diagram that shows a single certificate signature that passes only if both the ML-DSA and ECDSA checks succeed.":::

An ECDSA-only verifier can't validate the composite signature. Even when both checks pass, they verify the CA's signature on Lynette's certificate, not Lynette's signatures on report S-104.

With parallel signatures, each key can have its own certificate chain. Seeing "Lynette" on both certificates isn't enough. Contoso checks its trusted records to confirm that both keys belong to the same signer ID.

Suppose one issuer uses only RSA and can replace both of Lynette's certified keys. If that issuer's signature can be forged, the service could trust two replacement keys that aren't hers. Both report signatures could then pass verification.

Review who can issue, replace, or revoke each certificate. **Revocation** means the issuer withdraws a certificate before its scheduled expiry. For example, the issuer might revoke Lynette's certificate if she loses control of her signing key.

Generate fresh component keys for each Composite ML-DSA key pair. Don't import existing standalone signing keys into a new composite, use either component separately or share one across composites. The composite format and verification rules apply to the pair. A standalone signature wouldn't enforce those rules.

Support for parallel or composite signatures on reports doesn't mean the TLS software supports them.

## Bind both signatures to the same decision

Contoso uses parallel signatures for report S-104. The *signing context* states what Lynette agreed to. Acknowledging a draft isn't the same as approving revision 3 for release.

:::image type="content" source="../media/7-signature-policy.svg" alt-text="Diagram that shows RSA-PSS and ML-DSA signatures verifying Lynette's final approval of the same revision of S-104.":::

Apply Contoso's rule in the following order:

1. Load the required signature policy from the service's trusted configuration. Don't infer it from the signatures present in the upload.
1. Use the report format to identify the signed bytes. They must cover the contents, report ID S-104, revision 3, and the purpose: final approval.
1. Check both certificate chains, their status, and the permitted key uses. Confirm that both keys belong to Lynette and that she can approve report S-104.
1. Verify both signatures over the same content and context. Accept the report only if all checks pass.

Suppose the gateway changes the line endings in a signed text file. The report might look identical on screen, but the bytes can differ. Verify the bytes the format specifies, not text copied from a viewer.

Use these examples to decide how to handle the result:

| Evidence at intake | Decision | Reason |
| --- | --- | --- |
| Both signatures verify for Lynette on the intended revision and purpose. | Accept | Both checks support the same approval. |
| RSA-PSS verifies but ML-DSA is invalid. | Reject | One valid result can't replace the required pair. |
| The ML-DSA signature is absent. | Reject | An omission can't change the policy. |
| The verifier doesn't support one required algorithm. | Withhold acceptance | The service lacks evidence. This doesn't prove a forgery. |
| Both signatures verify, but one key belongs to another surveyor. | Reject | Two signers don't satisfy a same-signer rule. |
| Both are Lynette's signatures, but one covers revision 2. | Reject | The signatures don't authorize the same report. |

Suppose someone can forge Lynette's RSA-PSS signature but not her ML-DSA signature. If Contoso requires **both**, a forged revision still fails the ML-DSA check. If Contoso accepts **either**, the forged RSA-PSS signature is enough.
