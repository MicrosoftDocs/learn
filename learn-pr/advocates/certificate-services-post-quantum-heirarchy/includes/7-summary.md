On Thursday, shop managers can approve the week's hours on their regular laptops using the RSA-signed release. The spare laptops are ready for a separate updater test when:

- The production RSA CA is unchanged.
- Each spare laptop trusts the pilot root and can build the issuing CA's chain to that root.
- The CA certificates and the issuing CA's CRL carry the expected signatures. The laptops can retrieve both CAs' current CRLs with the root offline.

Then test the next ML-DSA-signed payroll update on a spare laptop. A valid certificate chain alone doesn't tell you whether the updater will accept it.

## More info

Use these references for CA configuration and parameter selection:

- [Configure a certification authority to use ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-certification-authority)
- [Configure a code signing certificate template for ML-DSA](/windows-server/identity/ad-cs/configure-ml-dsa-certificate-templates#configure-a-code-signing-template-with-ml-dsa)
- [ML-DSA support in AD CS](/windows-server/identity/ad-cs/ml-dsa-overview)
- [Prepare the CAPolicy.inf file](/windows-server/networking/core-network-guide/cncg/server-certs/prepare-the-capolicy-inf-file)
- [Configure CDP and AIA extensions](/windows-server/networking/core-network-guide/cncg/server-certs/configure-the-cdp-and-aia-extensions-on-ca1)
- [Distribute certificates to Windows devices using Group Policy](/windows-server/identity/ad-cs/distribute-certificates-group-policy)
- [Certutil command reference](/windows-server/administration/windows-commands/certutil)
