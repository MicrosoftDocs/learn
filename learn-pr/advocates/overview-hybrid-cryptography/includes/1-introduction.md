A well-designed post-quantum/traditional (PQ/T) hybrid scheme can preserve protection if one component breaks. To assess that protection, identify which traditional and post-quantum asymmetric algorithms contribute to the same operation and how the system uses their results.

## Contoso's trial implementation of hybrid cryptography

Contoso Surveying uses a hybrid cryptographic approach in two ways. To protect a connection, both algorithms contribute to one shared secret. To verify a report, Contoso checks two signatures and requires both to be valid.

Lynette's ready to submit revision 3 of report S-104 to Contoso. The report describes deposits of terbium, a rare earth element, in Western Australia. Contoso chose hybrid cryptography to meet its 20-year confidentiality requirement without relying on a single algorithm.

Someone could intercept and record Lynette's encrypted upload today. A future quantum computer could break a traditional key exchange before those 20 years are up. Contoso uses post-quantum key establishment to address that risk. It keeps a traditional component in the same exchange so the report can stay private even if researchers break the newer algorithm.

In 20 years, Contoso still needs to verify that Lynette approved revision 3. Requiring both traditional and post-quantum signatures helps a reviewer distinguish the revision she signed from a later forgery.

Contoso plans to enable report submissions only after both Transport Layer Security (TLS) connections can meet its policy. Lynette's app verifies the gateway. The gateway terminates that connection and acts as a separate TLS client to the intake service. It verifies the service and the protection on that connection before it forwards the report. The service checks both report signatures before archiving the report.

:::image type="content" source="../media/1-report-route.svg" alt-text="Diagram that shows S-104 passing through the gateway to intake over two TLS connections, with both signatures intact.":::

## Contoso's challenge

Some field computers at Contoso support hybrid key establishment. Others support only traditional algorithms. Contoso's gateway currently uses an RSA certificate to establish its identity. Contoso wants to determine whether it needs to replace that certificate before implementing hybrid key establishment.

However, establishing a secure connection is only part of Contoso's challenge. To keep report S-104 confidential and verifiable for 20 years, Contoso must address four separate cryptographic requirements:

- **Confidentiality in transit:** Can someone who records either connection recover the report later?
- **Server authentication:** Did the application connect to the intended gateway? Did the gateway reach the intended service?
- **Data authentication:** Did Lynette sign these exact bytes for this purpose?
- **Protection at rest:** Who can recover the stored report, and what evidence does a reviewer need to verify it?

:::image type="content" source="../media/1-report-protection.svg" alt-text="Diagram that shows four requirements for S-104: private transport, trusted servers, signed approval and secure storage.":::

During the TLS handshake, Lynette's app verifies the gateway's identity. That check doesn't tell the intake service who signed report S-104. Contoso requires two digital signatures from Lynette: one traditional and one post-quantum. The service uses Lynette's trusted public keys to verify both signatures. This confirms that it received the exact revision Lynette signed.
