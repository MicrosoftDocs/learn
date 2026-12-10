Before payroll sends the overtime fix to the depots, dispatch asks whether the signed update will fit the oldest laptop's updater. You can't shorten an ML-DSA signature by entering a smaller key length. The National Institute of Standards and Technology (NIST) defines three **parameter sets** in FIPS 204. AD CS supports all three. Each fixes the security level and the sizes of the keys and signature. All three are for signing, not for encrypting the update or establishing a shared key.

A **NIST security level** compares the estimated work needed to break a scheme with a reference task. For level 3, forging a signature should take at least as much work as searching for the key used by AES-192 encryption. Contoso sets that minimum for the issuing CA, which signs the payroll publisher's certificate. Compare each parameter set's security level and fixed sizes against Contoso's level 3 minimum:

| Parameter set | NIST security level | Public key (bytes) | Private key (bytes) | Signature (bytes) |
| --- | ---: | ---: | ---: | ---: |
| ML-DSA-44 | 2 | 1,312 | 2,560 | 2,420 |
| ML-DSA-65 | 3 | 1,952 | 4,032 | 3,309 |
| ML-DSA-87 | 5 | 2,592 | 4,896 | 4,627 |

![Diagram that shows ML-DSA key and signature sizes, with ML-DSA-65 as the smallest set that meets NIST level 3.](../media/2-signature-parameter-sizes.svg)

ML-DSA-65 meets Contoso's requirement with a 3,309-byte signature. Choosing ML-DSA-87 instead adds 1,318 bytes to the CA's signature on each publisher certificate, not to the publisher's signature on the overtime fix. To answer dispatch's question, measure the signed package and the encoded chain the updater must read. The certificates carry public keys, names, algorithm identifiers, and extensions, but no private keys. Try the largest supported package on the oldest supported updater before counting on it for payday.

![Diagram that shows an issuer signature growing by 1,318 bytes when ML-DSA-65 is replaced with ML-DSA-87.](../media/2-issuer-signature-size-difference.svg)

When you inspect the pilot issuing CA's certificate, Windows displays a **public** key length of 15,616 bits. An ML-DSA-65 public key contains 1,952 bytes, and 1,952 x 8 equals 15,616 bits. This isn't a 15,616-byte addition to the payroll update.

Windows also shows `NoHash` for the request hash. A **hash** provides a short fingerprint of the data but doesn't identify who produced it. AD CS uses ML-DSA in **pure mode**: it passes the message to ML-DSA rather than asking the caller to hash it first. ML-DSA still hashes internally.
