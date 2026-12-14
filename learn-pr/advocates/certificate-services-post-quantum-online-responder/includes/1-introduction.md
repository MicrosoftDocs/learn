Contoso Bakeries runs a central bakery and several neighborhood shops. Every Friday, bakers open the payroll app to check their night shift allowance. You've borrowed a managed laptop from payroll so you can test without interrupting access to payslips.

The app gets the payslip from the payroll server over HTTPS. The server presents its Transport Layer Security (TLS) certificate and proves it holds the matching private key. If the laptop asks the responder about that certificate, it sends a separate request. The responder never needs the payslip.

## Understanding AD CS online responders

An **Online Responder** is an Active Directory Certificate Services (AD CS) role service. The payroll laptop can use the Online Certificate Status Protocol (OCSP) to ask it, "Has the pilot certificate authority (CA) revoked this certificate?" In a successful OCSP response, the responder signs one of three answers: `good`, `revoked`, or `unknown`.

`good` means the responder has no record of revocation. Even an expired payroll certificate could get that answer. The app still needs to check the certificate dates, server name, and chain of trust.

`revoked` tells the client to reject the certificate. A signed `unknown` means the responder can't determine the certificate's status. Depending on its revocation policy, the client might consult another source.

An OCSP error such as `tryLater` is unsigned and supplies no certificate status. A timeout means the client didn't receive a response in time. Neither outcome means the certificate was revoked.

:::image type="content" source="../media/1-payroll-certificate-status.svg" alt-text="Diagram that shows the responder returning a signed status of good, revoked, or unknown to the payroll laptop.":::

The issuing CA decides which certificates to revoke. It lists their serial numbers in a signed **certificate revocation list (CRL)**. A **CRL distribution point (CDP)** is where the CA publishes that list.

The payroll certificate tells Windows where to look. Its *CRL Distribution Points* extension gives the download location for the list. A separate extension, *Authority Information Access* (AIA), can give the address for OCSP requests.

:::image type="content" source="../media/1-certificate-status-locations.svg" alt-text="Diagram that shows separate addresses in the payroll certificate for CRL downloads and OCSP requests.":::

Contoso's responder reads the issuing CA's CRL. The laptop can either check that list itself or ask the responder to look up one certificate:

| How the laptop checks | Benefit | Drawback |
| --- | --- | --- |
| Download the CRL from a CDP | One list covers many certificates from the same issuer. A shop can use its cached list offline until it expires. | Even one lookup can require a large download. To refresh an expired list, the laptop must reach the CDP. |
| Ask the Online Responder | The laptop gets a signed answer for one certificate without downloading the list. | A fresh answer requires a reachable responder with a valid signing credential. The responder sees which certificate the laptop checks. |

:::image type="content" source="../media/1-revocation-methods.svg" alt-text="Diagram that shows how one cached CRL covers many certificates while an OCSP request checks one certificate.":::

> [!IMPORTANT]
> Revocation isn't instant. Suppose IT revokes the test certificate on Friday morning. The CA must publish a new CRL, and the responder must read it. Meanwhile, the laptop can still use an earlier CRL or OCSP answer until it expires.

## Payroll pilot components

One Online Responder is enough for the pilot. ML-DSA doesn't require a second one. In production, another responder can handle extra requests or keep the service available during maintenance. Here's how the pilot components work together:

| Component | Role in the pilot |
| --- | --- |
| Managed Windows laptop | Trusts Contoso's root CA. Windows can check a copy of the payroll test certificate without connecting to the live payroll server. |
| Root CA | Signs the pilot issuing CA's certificate. This links the issuing CA to the root the laptop trusts. The root doesn't issue the payroll test certificate. |
| Pilot issuing CA | Signs the payroll server certificate and the responder's OCSP signing certificate with ML-DSA. Records revocations and publishes a signed CRL. |
| Active Directory Domain Services | Stores the certificate templates. The responder enrolls using its domain computer account, not your administrator account. |
| Online Responder | Reads the pilot CA's CRL. Signs status responses with its own ML-DSA private key. It doesn't need the payroll server's key or either CA's private key. |

:::image type="content" source="../media/1-contoso-payroll-pilot.svg" alt-text="Diagram that shows the pilot CA issuing certificates to the payroll server and responder, which answers the laptop's OCSP request.":::

## System requirements for the pilot

You don't need the payroll app or live payroll server for the `certutil` test. Before you configure the responder, check each system's software and access requirements:

| System | Windows version and update | What the pilot needs |
| --- | --- | --- |
| Pilot laptop | Windows 11, version 24H2 or 25H2, with KB5067036 (October 2025) or a later cumulative update. | The laptop must trust Contoso's pilot root CA and support ML-DSA signatures on certificates and OCSP responses. It must be able to reach the responder for a fresh lookup. |
| Pilot root and issuing CAs | Windows Server 2025 with KB5087539 (May 2026) or a later cumulative update on each CA. | The module assumes an ML-DSA pilot hierarchy is already in place. The domain-joined enterprise issuing CA must be able to issue the payroll test certificate and the responder's signing certificate. |
| Online Responder | Windows Server 2025 with KB5087539 or a later cumulative update. | Use a domain-joined member server with the AD CS **Online Responder** role service. It must be able to retrieve the issuing CA's current CRL. |

These steps use the AD CS management tools. Choose a pilot responder with the **Online Responder Management** console (`ocsp.msc`) installed locally. Server Core supports the Online Responder role service but doesn't include this console. You'll also need access to **Certificate Templates** (`certtmpl.msc`) and **Certification Authority** (`certsrv.msc`).

Permission to manage the responder doesn't grant permission to administer the issuing CA. To change certificate templates, you need **Domain Admins** membership or equivalent delegated rights. Arrange for authorized operators to publish the template, change the pilot CA's extensions, restart Certificate Services, revoke the disposable certificate and publish CRLs.

For the disposable payroll certificate, confirm that the pilot issuing CA already offers an ML-DSA copy of the **Web Server** template. This template is separate from the responder's signing template. Check these settings before you begin:

| Setting | Pilot Web Server template |
| --- | --- |
| Request Handling: Purpose | **Signature**, not the built-in template's **Signature and encryption** |
| Cryptography | **Key Storage Provider** (CNG) with an ML-DSA parameter set, such as `ML-DSA:65` |
| Application Policies | **Server Authentication** only |
| Key Usage | Digital signature, without key encipherment or key agreement |
| Security | **Read** and **Enroll** for the designated domain-joined test computer's account |

The test computer must support ML-DSA enrollment. The pilot laptop needs only the public certificate for the `certutil` check.

## When Windows checks OCSP

During a TLS handshake, the server can supply a signed OCSP response. Checking an exported certificate with `certutil` doesn't involve that handshake. Windows can also use a current cached OCSP response or CRL before going to the network. Here's how Windows checks the test certificate with OCSP:

1. **Find the responder.** Windows reads the OCSP address from the test certificate's AIA. A different entry gives the download location for the issuing CA's certificate.
1. **Ask about the test certificate.** When Windows needs a fresh answer, it sends the issuer ID and the certificate's serial number. The responder checks that issuer's revocation data and signs the result.
1. **Verify the answer.** Windows checks the signature, the signer's authority, and the response's freshness. If a cached answer passes these checks, Windows doesn't need to send a new request.

:::image type="content" source="../media/1-responder-request-flow.svg" alt-text="Diagram that shows Windows checking an OCSP response from its cache or requesting a fresh one from the responder.":::

In Contoso's first test, the responder console showed a healthy signing certificate and the laptop reported a verified CRL. Neither result showed an OCSP status for the payroll certificate. Look for that certificate's own OCSP result in the `certutil` output.

You'll check the same disposable certificate before and after revocation. The live payroll certificate stays in place. This test shows what Windows reports, not whether the payroll app blocks a connection.
