Lynette's app supports four cryptographic algorithms. X25519 and ML-KEM establish shared secrets. RSA-PSS and ML-DSA create digital signatures. Supporting all four algorithms doesn't necessarily mean that report S-104 receives hybrid protection. You need to determine which algorithms the application uses together and for what purpose.

## Distinguish the two meanings of hybrid

The two meanings of *hybrid* differ in how the algorithms share the work. In a **post-quantum/traditional (PQ/T) hybrid**, both algorithms contribute to one task, such as establishing a shared secret. In **conventional hybrid encryption**, one algorithm protects the key and another encrypts the report.

:::image type="content" source="../media/2-hybrid-meanings.svg" alt-text="Diagram that shows ML-KEM and X25519 sharing one task, while RSA and AES perform separate tasks.":::

### Traditional asymmetric cryptography

RSA and elliptic-curve algorithms use a public key and a matching private key. For example, Lynette's app uses her private RSA key to sign report S-104. Contoso uses her public key to verify that signature.

:::image type="content" source="../media/2-asymmetric-key-roles.svg" alt-text="Diagram that shows which keys encrypt and recover an AES key, sign and verify S-104, and establish a shared secret.":::

**RSA** supports encryption and digital signatures. In this two-prime RSA example, multiplying two large secret primes gives the **modulus**. The public key contains the modulus and a public exponent. Forming the modulus is only one step in generating the key pair.

Multiplication is fast. Finding the original primes from the product is called **factoring**. At real RSA key sizes, factoring is hard for conventional computers.

:::image type="content" source="../media/2-public-key-modulus.svg" alt-text="Diagram that shows 17 rows of 23 dots representing the RSA modulus 391, the product of two sample primes.":::

An **elliptic curve** is a set of points defined by an equation. Rules for adding these points make it easy to compute a public key from a private value. Working backward is much harder.

:::image type="content" source="../media/2-elliptic-curve.svg" alt-text="Diagram that shows how adding 11 copies of the base point G gives the public point Q on an example elliptic curve.":::

### Post-quantum cryptography

ML-KEM and ML-DSA run on conventional computers. Like other post-quantum cryptography (PQC) algorithms, they're designed to resist both conventional and quantum attacks.

ML-KEM and ML-DSA are **lattice-based**. ML-KEM relies on the difficulty of recovering secret information from many noisy equations. This is a different problem from the elliptic-curve problem behind X25519. No efficient quantum solution is known for the ML-KEM parameters used here.

### Compare PQ/T hybrid cryptography and conventional hybrid encryption

Lynette's app and the gateway combine the results of X25519 and ML-KEM to establish one shared secret. It's a **PQ/T hybrid** because both algorithms contribute to the same operation.

:::image type="content" source="../media/2-hybrid-key-establishment.svg" alt-text="Diagram that shows both peers combining ML-KEM and X25519 secrets locally without transmitting the result.":::

In conventional **hybrid encryption**, the algorithms do different jobs. A public-key algorithm protects a symmetric key. A symmetric algorithm uses that key to encrypt report S-104. To tell whether the design also uses PQ/T protection, check how it establishes the key.

:::image type="content" source="../media/2-conventional-hybrid-encryption.svg" alt-text="Diagram that shows RSA encrypting an AES key and AES encrypting S-104 with that key.":::

### Classify cryptographic designs

Classify each design by identifying the operation and the algorithms that contribute to it:

| What the system does | Classification | Deciding fact |
| --- | --- | --- |
| RSA protects a key for the Advanced Encryption Standard (AES). AES encrypts report S-104. | Conventional hybrid encryption | Key protection and bulk encryption are different operations. |
| A vendor specifies Hybrid Public Key Encryption (HPKE). | Insufficient information | HPKE combines public-key and symmetric techniques. You still need to identify the key encapsulation mechanism. |
| The peers select either X25519 or ML-KEM. | Algorithm negotiation | Only the selected algorithm contributes. |
| ML-KEM establishes a secret. RSA authenticates the gateway. | Mixed use | Neither operation has both a traditional and a post-quantum component. |
| X25519 and ML-KEM both contribute to the connection secret. | PQ/T hybrid key establishment | Both results protect the same secret. |
| The service requires valid RSA-PSS and ML-DSA signatures from Lynette on the same report. | PQ/T hybrid data authentication | Both signatures contribute to one acceptance decision. Neither encrypts the report. |

:::image type="content" source="../media/2-hybrid-classification.svg" alt-text="Diagram that shows which designs qualify as PQ/T hybrids and why the HPKE name alone doesn't settle the question.":::

## Understand why quantum threats matter today

Lynette's upload might take only seconds, but Contoso must keep report S-104 private for 20 years. To decide where to use hybrid cryptography today, Contoso needs to identify which algorithms a future quantum computer could break and how long replacing them would take.

### How quantum computing threatens traditional cryptography

RSA relies on the difficulty of factoring large integers. X25519 relies on a different problem. Picture a known point on an elliptic curve. Lynette's app uses a private number to calculate a multiple of that point.

:::image type="content" source="../media/2-traditional-key-calculations.svg" alt-text="Diagram that shows the product of two primes in RSA and a multiple of a base point in elliptic-curve cryptography.":::

Recovering the private number from the starting point and the result is the **elliptic-curve discrete logarithm problem**. A sufficiently powerful quantum computer could use **Shor's algorithm** to solve both this problem and the factoring problem efficiently.

:::image type="content" source="../media/2-shors-algorithm.svg" alt-text="Diagram that shows the two problems Shor's algorithm can solve: integer factorization and elliptic-curve discrete logarithms.":::

Shor's algorithm doesn't offer the same shortcut for finding an AES key or reversing a hash. Other quantum techniques can speed up some searches. Assess symmetric key sizes and hash functions separately.

:::image type="content" source="../media/2-quantum-search.svg" alt-text="Diagram that shows why AES key searches and searches for a matching hash input require separate assessments.":::

### Why organizations need to prepare now

Someone can save encrypted traffic today and wait for a way to recover the keys. That's **harvest now, decrypt later**. Once a copy leaves Contoso's control, a later gateway upgrade can't change how that copy was protected.

:::image type="content" source="../media/2-harvest-now-decrypt-later.svg" alt-text="Diagram that shows a gateway upgrade protecting new uploads but leaving an earlier recording under its original encryption.":::

Suppose Contoso allowed traditional-only report submissions during a three-year migration. Someone could record a report just before the changeover. That report would need another 20 years of confidentiality. The planning horizon for that exposure would be nearly 23 years from today. This isn't a prediction about when a quantum computer will be available.

Contoso instead blocks reports on traditional-only connections. Keeping older clients for public status checks doesn't extend the period when someone could collect new reports from those connections.

Forging an RSA signature wouldn't reveal report S-104's contents. It could make a new revision look like one Lynette approved years ago. A reviewer in a future with ready access to quantum computers will need independent evidence of when the original signature existed.

## Choose between traditional-only, PQ/T hybrid, and PQC-only designs

Compare these choices for one operation at a time:

| Design | Why choose it? | What do you give up? |
| --- | --- | --- |
| Traditional only | A legacy client needs temporary access to low-risk information. | The operation lacks post-quantum protection. |
| PQ/T hybrid | You need quantum resistance and want to retain protection if the newer algorithm proves weaker than expected. | Both peers must support the combination. Messages grow, and new failure cases need handling. |
| PQC only | An approved post-quantum scheme meets the requirement and all participants support it. | You no longer have an independent traditional component if that scheme breaks. |

:::image type="content" source="../media/2-key-establishment-designs.svg" alt-text="Diagram that shows the compatibility and security trade-offs of traditional, hybrid and post-quantum key establishment.":::

For report S-104, Contoso requires both connections to use hybrid key establishment, not just support it. Contoso decides separately how long to accept RSA for gateway authentication.
