The CA has issued both certificates. At the bakehouse, you need to know which one to inspect if a pilot test fails. A rejected update points you to the publisher's certificate. A server identity warning when you open a payslip points you to the server's TLS certificate.

On the release workstation, open the publisher's certificate in **Current User > Personal**. On the payroll server, open the TLS certificate in **Local Computer > Personal**. In each, confirm that Windows reports a matching private key.

Confirm that the publisher's issued subject identifies its AD DS account according to the template settings. Don't expect the sample `CN=Pilot Code Signer` to replace that directory identity.

Compare the two issued certificates. **Signature algorithm** identifies how the CA signed each certificate, while **Public key** identifies the enrolled account's key. These are the expected values for the payroll pilot:

| Field | PQC Code Signing | PQC Payroll TLS |
| --- | --- | --- |
| **Signature algorithm** | ML-DSA-65 (pilot issuing CA) | ML-DSA-65 (same issuing CA) |
| **Public key** | ML-DSA-44 | ML-DSA-65 |
| **Key Usage** | Digital Signature | Digital Signature, without Key Encipherment or Key Agreement |
| **Enhanced Key Usage** | Code Signing only | Server Authentication only |
| **Subject Alternative Name** | No TLS host name is required for code signing. | DNS name matches the host in the payroll app's URL. |
| **Certification Path** | Publisher to pilot issuing CA to trusted root CA | Payroll server to pilot issuing CA to trusted root CA |

:::image type="content" source="../media/6-issued-payroll-certificate-fields.svg" alt-text="Diagram that shows different key usages on the publisher and server certificates and a shared path to the trusted root.":::

For scripted enrollment, you can also inspect the public `.cer` file. Run the command that matches the host. Neither command needs the private key:

| Host | Command |
| --- | --- |
| Release workstation | `certutil -dump signer.cer` |
| Payroll server | `certutil -dump payroll-tls.cer` |

Successful enrollment proves that the intended requester can obtain a certificate. Also confirm that an unintended requester can't enroll. Review effective template permissions, including group membership, rather than only direct permission entries.

Use two separately scoped pilot identities for the negative checks:

| Template | Negative check | Expected result |
| --- | --- | --- |
| **PQC Code Signing** | Use an ordinary user other than the publisher, with no effective Enroll grant, on a compatible pilot workstation in **Current User** context. | Enrollment isn't available to that user, or an attempted request is rejected because the user lacks enrollment authorization. |
| **PQC Payroll TLS** | Use a different prepared domain-joined computer with no effective Enroll grant, in **Local Computer** context. For a scripted request, submit using that computer's identity. | Enrollment isn't available to that computer, or an attempted request is rejected because it lacks enrollment authorization. |

Confirm the reason for exclusion. A wrong store, missing algorithm, or unreachable CA doesn't establish that the permissions are correct. If an unauthorized request is accepted for issuance or held pending rather than rejected, stop and investigate effective permissions and policy before expanding the pilot. Don't approve it to complete the exercise. If an unexpected certificate has already been issued, follow the organization's certificate incident and revocation procedures. Unpublishing the template doesn't revoke that certificate.

:::image type="content" source="../media/6-unauthorized-enrollment-outcomes.svg" alt-text="Diagram that shows how to distinguish denied enrollment from a setup failure and handle an unexpected issuance.":::

Before testing a signed payroll update, confirm that the publisher's signing tool, the package or signature format, and the updater's verifier all support ML-DSA-44 in the versions you deploy. If support is missing or unconfirmed, record the dependency and keep that workload on its classical configuration. Successful enrollment doesn't prove the updater can verify the package.

Before testing TLS, confirm that the payroll service and the app's TLS software support ML-DSA-65 authentication and the algorithms in the certificate chain. If support is missing or unconfirmed on either end, keep the service on its classical certificate.

Before binding the server certificate, identify the component that terminates TLS and the identity that performs its private-key operations. Confirm that it can use the enrolled key through the configured provider. A private-key association in **Local Computer > Personal** doesn't prove that the TLS component has access. If access needs to change, follow the provider and service's documented procedure and grant only the required access. Don't make the key exportable or grant broad access to make the test pass.

:::image type="content" source="../media/6-workload-test-readiness.svg" alt-text="Diagram that shows when to test signing or TLS, check private-key access, or keep the classical certificate.":::

Once support and key access are established, bind the new server certificate to the pilot payroll service's TLS endpoint. Enrollment alone doesn't change the certificate the endpoint presents. Use the break-room laptop for these checks:

1. **Code signing:** Sign a test release with the publisher's enrolled certificate. Confirm that the actual updater accepts the valid release. Change content covered by the signature in a separate copy and confirm that the updater rejects it. Rejection of both copies isn't a successful result.
1. **Server authentication:** Open a test payslip using the DNS name in the SAN. Confirm that the endpoint presents the new certificate by comparing thumbprints, that the TLS handshake succeeds, and that the app accepts the connection with certificate validation enabled. Retain the trust, name, validity, and revocation checks required by the application's policy.

If something fails, start where you first see the problem:

| Symptom | First checks |
| --- | --- |
| ML-DSA is missing in the template editor. | Does the privileged access workstation support ML-DSA? Do the compatibility settings allow CNG? Check for **Signature** and **Key Storage Provider** on the template. |
| The template doesn't appear in the enrollment wizard. | Is the template published on the pilot CA? Is the right store open? Does the requesting account have **Read** and **Enroll**? |
| The issued certificate has an unexpected usage. | Compare its EKU and Key Usage with the published template. The INF only tells you what was requested. |
| The signing tool or updater can't use the publisher's certificate. | Check ML-DSA-44 support in the actual tool, package or signature format, and verifier versions. Check the selected certificate, Code Signing EKU, expected publisher, chain policy, and access to the publisher's user key. Don't infer package support from successful enrollment. |
| The server certificate is present, but the TLS component can't use its private key. | Identify the TLS-terminating component and its key-using identity. Check provider support and access to the associated machine key. Don't confuse template Read/Enroll permissions with runtime key access, and don't broaden access indiscriminately. |
| The app rejects the payroll server's certificate. | Compare the certificate the endpoint presents with the one in **Local Computer > Personal**. Check the DNS SAN against the app's URL, the Server Authentication EKU, the chain trusted by the laptop, and ML-DSA support on both ends. Don't bypass certificate validation. |

:::image type="content" source="../media/6-pilot-certificate-failures.svg" alt-text="Diagram that shows checks for a missing algorithm or template, unexpected key usage, and a rejected server certificate.":::
