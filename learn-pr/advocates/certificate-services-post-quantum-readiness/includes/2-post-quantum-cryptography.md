Post-quantum cryptography (PQC) uses public-key algorithms designed to resist attacks from both conventional and quantum computers. A sufficiently powerful quantum computer could recover an RSA or elliptic-curve private key from its public key. Post-quantum algorithms rely on different mathematical problems and run on today's hardware. Some create digital signatures; others let two parties establish a shared secret.

:::image type="content" source="../media/2-post-quantum-cryptography-overview.svg" alt-text="Diagram that shows how quantum computers threaten classical keys and how post-quantum algorithms sign data or establish shared secrets.":::

Starting with the May 2026 security update, AD CS on Windows Server 2025 can issue certificates signed with the Module-Lattice-Based Digital Signature Algorithm (ML-DSA). To pilot ML-DSA, deploy a new certification authority (CA) alongside your existing hierarchy. Each device or application that validates the new certificate chain must be able to verify its signatures. Signing a TLS certificate with ML-DSA doesn't change how the endpoints establish their encryption keys.

## Understanding ML-DSA

If you've used RSA for code signing, the roles stay the same with ML-DSA. The payroll publisher signs an update with its private key. The laptop updater uses the public key in the publisher's trusted certificate to verify the signature on the package it received. What changes is the math: factoring the public modulus would break RSA, while ML-DSA relies on lattice problems for which no efficient quantum attack is known.

Three differences matter when you configure AD CS:

- **Purpose:** RSA has separate schemes for signing and encryption. ML-DSA is for signatures only. It can replace an RSA signing key, but it can't decrypt a file or establish a TLS session key. Generate a new ML-DSA key pair; an existing RSA key can't be converted.
- **Key size:** Instead of choosing an RSA modulus length such as 2,048 bits, choose a fixed parameter set: ML-DSA-44, ML-DSA-65, or ML-DSA-87. The suffix isn't a bit count. For scale, an RSA-2048 signature is 256 bytes, while an ML-DSA-44 signature is 2,420 bytes. Test whether the updater can read the larger signature.
- **Hashing:** With RSA, you might select SHA-256 when configuring a CA. For pure ML-DSA, the Windows CA configuration shows `NoHash` because ML-DSA hashes the message internally, not because it skips hashing.

If the package format uses a separate content digest, confirm that it also meets the workload's security policy; this is separate from the CA's `NoHash` setting and ML-DSA's internal hashing.

:::image type="content" source="../media/2-digital-signature-comparison.svg" alt-text="Diagram that shows how RSA and ML-DSA sign payroll updates and how their keys, signature sizes, and hashing differ.":::
