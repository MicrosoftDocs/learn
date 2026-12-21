For Friday's handover, show the payroll lead three pieces of evidence:

- **Responder:** Show the pilot issuer's revocation configuration status, the signer's ML-DSA public key and the certificate thumbprint recorded at each inspection, with timestamps.
- **Certificate:** Show the disposable certificate's issuer and serial number. In its AIA, show the new **OCSP** address and the unchanged **CA Issuers** download locations.
- **Laptop:** Show both saved `certutil` results and their timestamps for the same issuer and serial number: `Verified "OCSP"` before revocation and `Revoked "OCSP"` afterward.

The two results show how the reported OCSP status changed for the disposable certificate. They don't tell you whether the payroll app relied on OCSP or a CRL during an earlier connection. To check how the app handles revocation, test it separately against an isolated endpoint.

## More information

These resources cover the pilot's platform requirements, certificate templates, and responder configuration:

- [ML-DSA platform requirements for AD CS servers and Windows clients](/windows-server/identity/ad-cs/ml-dsa-overview#platform-requirements)
- [Configure an ML-DSA root and subordinate CA](/windows-server/identity/ad-cs/configure-ml-dsa-certification-authority)
- [Configure an ML-DSA Web Server template and enroll for a certificate](/windows-server/identity/ad-cs/configure-ml-dsa-certificate-templates#configure-a-tls-certificate-template-with-ml-dsa)
- [Certificate template management tools and permissions](/windows-server/identity/ad-cs/manage-certificate-templates#prerequisites)
- [Create and pilot a certificate template](/windows-server/identity/ad-cs/manage-certificate-templates#create-and-pilot-a-template)
- [Why an issuing CA needs Read access to a template (KB 283218)](/troubleshoot/windows-server/certificates-and-public-key-infrastructure-pki/ca-cant-use-certificate-template)
- [Configure Online Responders to use ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-online-responder)
- [Online Responder administration and Server Core limitations](/windows-server/identity/ad-cs/secure-monitor-scale-online-responders#security-considerations)
- [Inspect and renew an OCSP response-signing certificate](/windows-server/identity/ad-cs/secure-monitor-scale-online-responders#renew-an-ocsp-response-signing-certificate)

These standards define how certificates advertise responder addresses and how to interpret signed responses and errors:

- [RFC 5280: Authority Information Access methods](https://www.rfc-editor.org/rfc/rfc5280.html#section-4.2.2.1)
- [RFC 6960: Certificate status values](https://www.rfc-editor.org/rfc/rfc6960.html#section-2.2)
- [RFC 6960: OCSP errors](https://www.rfc-editor.org/rfc/rfc6960.html#section-2.3)
- [RFC 6960: Authorized responders and delegated signing](https://www.rfc-editor.org/rfc/rfc6960.html#section-4.2.2.2)

Use these references to investigate client results, cached responses, and revocation data:

- [Test OCSP results from client networks](/windows-server/identity/ad-cs/secure-monitor-scale-online-responders#test-from-client-networks)
- [Monitor Online Responder revocation-data freshness](/windows-server/identity/ad-cs/secure-monitor-scale-online-responders#monitor-revocation-data-freshness)
- [certutil command reference](/windows-server/administration/windows-commands/certutil)
- [How Windows checks for cached OCSP responses and CRLs](/windows/win32/seccrypto/certificate-revocation-list-semantics)
- [Certificate path validation and application-specific behavior](/windows-server/identity/ad-cs/configure-certificate-path-validation-revocation-policy)
