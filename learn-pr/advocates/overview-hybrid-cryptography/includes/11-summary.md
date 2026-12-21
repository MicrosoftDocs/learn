The gateway's existing RSA signing credential meets Contoso's TLS 1.3 authentication requirements. Contoso can introduce hybrid key establishment without replacing it. Server authentication remains traditional. Contoso decides separately when to upgrade it.

Only the connection that combines a verified gateway identity with a successful `X25519MLKEM768` handshake meets Contoso's first-hop requirements in this example. A traditional X25519 exchange alone doesn't qualify, and neither does a hybrid exchange that fails verification. The gateway still uses X25519 alone to reach the intake service, so Contoso can't enable report submissions yet. Older clients can check the service's public status but can't submit reports.

Once Contoso approves the route, Lynette's app sends report S-104 only after the handshake, never as early data. The gateway must independently verify the intake service and complete a fresh hybrid exchange before forwarding the report. The service checks that Lynette's RSA-PSS and ML-DSA signatures cover the same bytes of revision 3 for final approval. It also confirms that both keys belong to Lynette and that she's authorized to approve the report.

The archive protects the data key and every recovery route. It keeps the original signed bytes and renews the evidence reviewers need to verify both signatures. Recovering the report and establishing who approved it remain separate tasks.

For any hybrid design, ask three questions. Which operation needs both contributions? How do you know it succeeded? Can another path bypass that requirement?

## More information

Use these specifications to compare hybrid designs and follow the TLS exchange:

- [RFC 9794: Terminology for post-quantum traditional hybrid schemes](https://www.rfc-editor.org/rfc/rfc9794.html)
- [RFC 9180: Hybrid Public Key Encryption](https://www.rfc-editor.org/rfc/rfc9180.html)
- [RFC 9370: Multiple key exchanges in IKEv2](https://www.rfc-editor.org/rfc/rfc9370.html)
- [RFC 9846: TLS 1.3 handshake, resumption, and key schedule](https://www.rfc-editor.org/rfc/rfc9846.html)
- [RFC 9954: Hybrid key exchange in TLS 1.3](https://www.rfc-editor.org/rfc/rfc9954.html)
- [RFC 10024: Hybrid TLS group encodings and shared secrets](https://www.rfc-editor.org/rfc/rfc10024.html#section-4)

Use these references for algorithms, signatures, long-term evidence, and migration:

- [NIST SP 800-227: Recommendations for key encapsulation mechanisms](https://csrc.nist.gov/pubs/sp/800/227/final)
- [FIPS 203: ML-KEM](https://csrc.nist.gov/pubs/fips/203/final)
- [FIPS 204: ML-DSA](https://csrc.nist.gov/pubs/fips/204/final)
- [RFC 10073: Composite ML-DSA for X.509 public key infrastructure](https://www.rfc-editor.org/rfc/rfc10073.html)
- [RFC 3161: Time-Stamp Protocol](https://www.rfc-editor.org/rfc/rfc3161.html)
- [RFC 4998: Evidence Record Syntax and archive renewal](https://www.rfc-editor.org/rfc/rfc4998.html)
- [RFC 5280: X.509 certificates and certificate revocation lists](https://www.rfc-editor.org/rfc/rfc5280.html)
- [RFC 6960: Online Certificate Status Protocol responses](https://www.rfc-editor.org/rfc/rfc6960.html#section-2.2)
- [RFC 5116: Authenticated encryption and decryption inputs](https://www.rfc-editor.org/rfc/rfc5116.html#section-2)
- [NIST SP 800-38F: Methods for key wrapping](https://csrc.nist.gov/pubs/sp/800/38/f/final)
- [NIST CSWP 39 Update 1: Considerations for Achieving Crypto Agility: Strategies and Practices](https://csrc.nist.gov/pubs/cswp/39/upd1/considerations-for-achieving-crypto-agility/final)

These Microsoft Learn articles cover the .NET examples and storage concepts:

- [MLKem class in .NET 10](/dotnet/api/system.security.cryptography.mlkem?view=net-10.0&preserve-view=true)
- [MLKem.Decapsulate and implicit rejection](/dotnet/api/system.security.cryptography.mlkem.decapsulate?view=net-10.0&preserve-view=true)
- [HKDF.Extract overloads and argument order](/dotnet/api/system.security.cryptography.hkdf.extract?view=net-10.0&preserve-view=true)
- [Cross-platform cryptography in .NET](/dotnet/standard/security/cross-platform-cryptography)
- [Azure data encryption at rest and key roles](/azure/security/fundamentals/encryption-atrest)
