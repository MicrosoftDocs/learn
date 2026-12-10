You manage certificates for Contoso Freight, a regional trucking company. After a run, drivers use shared Windows laptops at the depots to check their hours and download payslips from the payroll server. This week's app update fixes how the app displays overtime for shifts that cross midnight. Contoso requires its issuing certification authority to use **at least NIST security level 3** when it signs the payroll publisher's certificate. How the publisher signs the update is a separate decision: even the oldest dispatch laptop needs to verify that signature before Friday's payday.

The payroll publisher keeps its **private key** secret and uses it to sign the update. A laptop can use the matching **public key** to verify that signature to determine the update is genuine. If the signed contents change after signing, signature verification fails. But how does the laptop know the public key belongs to the payroll publisher?

![Diagram that shows a publisher signing an update and a laptop using the matching public key to verify its signed contents.](../media/1-payroll-update-signature.svg)

A certificate binds a public key to a named **subject**, in this case the publisher. A certification authority (CA) vouches for that binding by signing the certificate. The CA is the **issuer**. On the publisher's certificate, the two algorithm fields describe different checks:

![Diagram that shows the CA key verifying the publisher certificate and the publisher key verifying the update.](../media/1-publisher-certificate-checks.svg)

Contoso's depot laptops may still be checking payroll updates years from now. An attacker with a sufficiently powerful quantum computer could forge an RSA signature on an update or on the certificate that identifies its publisher. Either forgery could make a fake overtime fix look genuine. ML-DSA is designed to resist that threat. Piloting it now gives Contoso time to make sure even its oldest supported laptops can verify both signatures:

- **Signature algorithm: ML-DSA-65.** The laptop uses the issuing CA's public key to verify the CA's signature on the certificate.
- **Public key: ML-DSA-44.** This is the publisher's public key. The laptop uses it to verify the publisher's signature on the update, not the CA's signature on the certificate.

> [!NOTE]
> Read any certificate with two questions in mind: *Who signed this certificate? Whose key does it contain?*
