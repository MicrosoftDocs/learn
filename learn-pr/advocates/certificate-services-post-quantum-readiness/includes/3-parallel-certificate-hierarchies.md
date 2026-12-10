AD CS doesn't support converting an existing RSA or ECDSA CA to ML-DSA in place. Patching the server enables the new algorithm; it doesn't change the CA's key, certificates it already issued, or signatures on software already in the field. Keep the existing hierarchy available while you introduce the new one.

An RSA or ECDSA private key can't produce an ML-DSA signature. Windows Server 2025 requires a newly installed ML-DSA CA with its own key pair and a CA certificate containing its public key. Pilot clients must explicitly trust the new ML-DSA root; they can keep trusting the existing root so they can still validate certificates from the original hierarchy.

X.509 allows an RSA root CA to sign a subordinate CA certificate that contains an ML-DSA public key. On that certificate, **Signature algorithm** identifies the root's RSA signature, while **Public key** identifies the subordinate's ML-DSA key. The subordinate signs the certificates it issues with its ML-DSA private key, but trust in the subordinate still depends on RSA. Microsoft's Windows Server 2025 AD CS guidance documents an ML-DSA root and subordinate; it doesn't explicitly confirm support for this mixed hierarchy. The pilot model in this module uses a separate ML-DSA root so the entire chain uses post-quantum signatures.

In the mixed hierarchy, an attacker with a quantum computer powerful enough to break the RSA root key could forge a subordinate CA certificate without breaking ML-DSA. Using ML-DSA throughout the pilot chain removes that route to forgery, but any RSA-signed releases the payroll app's update software still accepts rely on a separate, classical trust path.

:::image type="content" source="../media/3-certificate-chain-comparison.svg" alt-text="Diagram that shows a mixed chain that still depends on an RSA root beside a pilot chain that uses ML-DSA throughout.":::

## Build a parallel chain and protect its keys

In a parallel CA infrastructure, two independent certificate hierarchies run side by side. Each has its own root and issuing CA, and each manages revocation for the certificates it issues. The payroll publisher keeps its RSA certificate and key for production releases and obtains a separate ML-DSA certificate and key for pilot releases. Trusting the RSA root doesn't automatically make an updater trust the ML-DSA root. Add the new root to the pilot updaters' trust stores alongside the existing root; other updaters can keep receiving RSA-signed releases without switching.

:::image type="content" source="../media/3-parallel-certificate-hierarchies.svg" alt-text="Diagram that shows pilot updaters trusting both the RSA production root and the independent ML-DSA pilot root.":::

Install a new ML-DSA root and issuing CA on Windows Server 2025 with the May 2026 security update (KB5087539) or later. A typical production design uses an offline standalone root to sign a domain-joined enterprise issuing CA. Use distinct CA names and publication paths so the new hierarchy can't overwrite certificates or revocation lists from the old one. Distribute the new root to the pilot verifiers through a channel they already trust.

:::image type="content" source="../media/3-pilot-certificate-authority-deployment.svg" alt-text="Diagram that shows an offline pilot root, its issuing CA, separate publication paths, and root delivery to pilot clients.":::

Check **both** algorithms on an issued certificate. **Signature algorithm** identifies how the issuer signed the certificate; **Public key** identifies the key the holder uses. For the payroll pilot, the publisher signs the update with its ML-DSA key. The laptop updater must verify that package signature and validate the publisher's chain to a trusted ML-DSA root. An ML-DSA publisher key under an RSA issuing CA still depends on that CA's RSA signature.

:::image type="content" source="../media/3-publisher-certificate-signature-checks.svg" alt-text="Diagram that shows the updater checking the certificate chain, package signature, and publisher's authority to update the payroll app.":::

Choose ML-DSA-44, -65, or -87 according to security policy and the limits of the verifier. A single ML-DSA-44 signature is 2,420 bytes; an ML-DSA-87 signature is 4,627 bytes, before the public key or the rest of the chain. Test the signed package against the updater's signature and certificate-chain size limits. If policy requires a hardware security module (HSM), confirm that its firmware and Windows key storage provider support the chosen parameter set, and rehearse CA key recovery. A successful test with a software provider doesn't establish HSM support.

Start with the NIST security category your policy requires for each signing key. NIST defines five categories using reference attacks. For ML-DSA, forging a signature should take at least as much work as the reference attack for its category. The category isn't a key length or a guarantee about how many years a signature will remain secure.

ML-DSA uses three of the five categories. A higher category offers a larger security margin against forgery, but also produces larger public keys and signatures:

| Parameter set | NIST category and reference attack | Public key | Signature | When to choose it |
| --- | --- | ---: | ---: | --- |
| ML-DSA-44 | **2:** Find two different inputs with the same SHA-256 hash (a collision). | 1,312 bytes | 2,420 bytes | Smallest keys and signatures. Useful for size-constrained updaters when category 2 is sufficient; it doesn't meet a category 3 requirement. |
| ML-DSA-65 | **3:** Find an AES-192 key by exhaustive search. | 1,952 bytes | 3,309 bytes | Smallest set that meets category 3. It offers more margin than ML-DSA-44 without the full size cost of ML-DSA-87. |
| ML-DSA-87 | **5:** Find an AES-256 key by exhaustive search. | 2,592 bytes | 4,627 bytes | Highest margin of the three. Choose it where policy calls for category 5 and verifiers can handle the larger signatures. |

### Why not use ML-DSA-87 everywhere?

Suppose the payroll app's updater allows 4,096 bytes for the package signature and policy requires at least category 3. ML-DSA-65 meets both requirements; ML-DSA-87 exceeds the size limit. The CA and publisher don't have to use the same set: a root can use ML-DSA-87 while the publisher uses ML-DSA-65. The updater must still handle the root's larger signature on the issuing CA certificate when it validates the chain.
