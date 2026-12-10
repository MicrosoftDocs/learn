Contoso's desktop team needs a root certificate to distribute to the spare laptops. Create a new root with its own ML-DSA-87 key and a distinct name, `PQC Pilot Root CA`. The laptops need only its public certificate. The root's private key stays on the offline server, and the production RSA root stays in service.

Contoso expects to trust the root key for years. Replacing it would mean distributing a new trusted root certificate to the issuing server and every pilot laptop. ML-DSA-87 offers the largest security margin of the three ML-DSA parameter sets (NIST category 5). The trade-off is larger public keys and signatures. Contoso accepts that cost because the root signs the issuing CA's certificate and periodic CRLs, not every payroll update.

## Prepare the offline root and its publication site

The root needs neither a domain account nor a network connection. The issuing server and shop laptops need two things: a trusted root certificate and access to the root's CRL. The CRL tells them whether the root has revoked the issuing CA's certificate. Prepare both before the root signs that certificate:

1. **Prepare the root host.** Give the patched workgroup server its final name. Check its clock against a trusted time source. Keep it disconnected and use a local CA administrator account. Plan both CAs' certificate lifetimes and renewal dates. The issuing CA's certificate can't outlast the root certificate.
1. **Prepare an online publication site.** Reserve a stable DNS alias such as `pki.contoso.example`. Use a separate `/pilot/` path to protect production files. Let clients read `.crt` and `.crl` files over HTTP without signing in. Give write access only to the publishing team.

   From the issuing server and a spare laptop on the shop network, resolve the alias and read a file from the site. A successful download at headquarters doesn't prove that a shop can reach it.
1. **Set the root certificate policy before setup.** Create `%windir%\CAPolicy.inf` on the root before running the wizard or PowerShell. Leave the `[CRLDistributionPoint]` and `[AuthorityInformationAccess]` sections empty. The **self-signed root certificate** has no parent certificate or parent CRL to locate. Clients still check revocation for certificates the root signs.

```ini
[Version]
Signature="$Windows NT$"

[CRLDistributionPoint]

[AuthorityInformationAccess]

[Certsrv_Server]
CRLPeriod=Weeks
CRLPeriodUnits=4
CRLDeltaPeriodUnits=0
```

Contoso's offline root publishes a full **base CRL** every four weeks. It doesn't publish delta CRLs. Choose a schedule the team can maintain. Consider how long a shop can safely rely on a cached list after a revocation. The online issuing CA can use a different schedule.

![Diagram that shows the offline root CA, its CRL policy, and the HTTP publication site used by the issuing CA and shop laptops.](../media/offline-root-preparation.svg)

## Install the root CA

On the **new, unconfigured root**, use the AD CS configuration wizard under your CA setup account:

1. In Server Manager, select **Configure Active Directory Certificate Services**. Configure the **Certification Authority** role service.
1. Select **Standalone**, **Root CA**, and **Create a new private key**.
1. On **Cryptography for CA**, select `ML-DSA:87#Microsoft Software Key Storage Provider`. Confirm that the wizard shows a public key length of **20,736 bits** and **NoHash** for the hash algorithm. ML-DSA performs its own hashing.
1. Set the root common name, review the remaining CA settings against your policy, and select **Configure**.

To configure the new, unconfigured root with PowerShell instead of the wizard, run `Install-AdcsCertificationAuthority` in an elevated session. ML-DSA-87 has a fixed public key of 2,592 bytes, so `KeyLength` is 20,736 bits.

For the enterprise-root alternative, use a new, connected, domain-joined root host in a prepared, isolated test forest and set `CAType` to `EnterpriseRootCA`. Enterprise-root setup normally publishes the root certificate to the forest's trusted-root container, so domain members can receive it independently of the pilot GPO. For a pilot whose issuing CA and laptops share the production forest, keep an offline, workgroup root with `CAType` set to `StandaloneRootCA`. A GPO scoped to the issuing server and pilot laptops installs the standalone root's public certificate in those computers' trusted root stores; it doesn't constrain enterprise-root trust distribution.

```powershell
$root = @{
    CAType             = 'StandaloneRootCA'
    CACommonName       = 'PQC Pilot Root CA'
    CryptoProviderName = 'ML-DSA:87#Microsoft Software Key Storage Provider'
    KeyLength          = 20736
    HashAlgorithm      = 'NoHash'
}
Install-AdcsCertificationAuthority @root
```

## Set the locations the issuing CA certificate will advertise

On the offline root, open `certsrv.msc` and select the CA's **Properties > Extensions**. Configure these entries **before the root issues the subordinate certificate**. Changing a URL later doesn't change a certificate already issued.

| Extension | What to set on the root | What a pilot laptop retrieves |
| --- | --- | --- |
| CRL Distribution Point (CDP) | Add `http://pki.contoso.example/pilot/<CaName><CRLNameSuffix>.crl`. Select **Include in the CDP extension of issued certificates**. | The root's signed base CRL, to check the issuing CA certificate for revocation. |
| Authority Information Access (AIA) | Add `http://pki.contoso.example/pilot/<ServerDNSName>_<CaName><CertificateName>.crt`. Select **Include in the AIA extension of issued certificates**. | The root's public certificate, to build the chain. Downloading it doesn't make it trusted. |

**Where the root writes:** Keep `%windir%\System32\CertSrv\CertEnroll` as the local output folder. For that path, select **Publish CRLs to this location**.

**Where laptops read:** Replace `pki.contoso.example` with your publication alias. In the console, use the filename pattern `<CaName><CRLNameSuffix>.crl` for the CRL and `<ServerDNSName>_<CaName><CertificateName>.crt` for the root certificate, inserting the tokens as console variables. The variables keep the URLs usable after CA renewal. Advertise the HTTP URLs for retrieval only. Leave local paths, the offline host's address, and unused LDAP URLs out of issued certificates.

**Optional LDAP publication:** Skip this for Contoso's HTTP-only pilot. If your certificates advertise an LDAP CDP, read `(Get-ADRootDSE).configurationNamingContext` on a domain management host. Substitute that value in `certutil -setreg CA\DSConfigDN "<configuration-naming-context>"` and run the command on the offline root.

For the LDAP CDP, select **Include in the CDP extension of issued certificates**. This tells clients where to read the CRL. Also select the **Include in all CRLs** option for manual AD publication. This records the directory publication location in the CRL itself.

![Diagram that shows a pilot laptop using CDP to retrieve the root's signed CRL and AIA to retrieve the root certificate.](../media/subordinate-certificate-authority-retrieval-locations.svg)

## Publish the files and establish pilot trust

Follow these steps to publish the root certificate and CRL without extending trust beyond the issuing server and pilot laptops:

1. **Generate the first base CRL on the offline root.** For example, these commands set a two-day CRL overlap:

   ```cmd
   certutil -setreg CA\CRLOverlapPeriod Days
   certutil -setreg CA\CRLOverlapPeriodUnits 2
   ```

   > [!NOTE]
   > Overlap gives Contoso time to transfer and replicate a new CRL before the current one expires, with time to retry if publication fails. It doesn't force a shop laptop to refresh its cache. The laptop may still use the old list until its **Next Update** time.

   Set `CA\ValidityPeriod` and `CA\ValidityPeriodUnits` to the approved lifetime for certificates the root issues. Restart **Active Directory Certificate Services**. Run `certutil -crl` to generate the base CRL even if no certificates have been revoked.

1. **Transfer public files only.** Copy the root `.crt` and base `.crl` from `CertEnroll` to approved transfer media. On the root, record the certificate's hash with `certutil -hashfile "<root-certificate-file>" SHA256`. Send that value to the publishing team through a separate trusted channel.

   On the publishing host, run `certutil -hashfile "<root-certificate-file>" SHA256` for the transferred certificate. If the hashes match, publish the `.crt` at its AIA URL and the `.crl` at its CDP URL. Use the exact filenames in the URLs. Never put a PFX, private key, or CA backup on the publication site.

1. **Limit trust to the pilot.** On a domain management host, open a Group Policy Object (GPO) scoped to the issuing server and pilot laptops. Go to **Computer Configuration > Policies > Windows Settings > Security Settings > Public Key Policies**. Import the verified public certificate into **Trusted Root Certification Authorities**.

   Apply the GPO. Confirm the root certificate is in the local computer's trusted root store before starting the issuing CA service. If the payroll updater uses a separate trust store, install the same certificate there. Keep the production RSA root so managers can still install regular payroll releases.

1. **Publish to AD DS only if needed.** Contoso's HTTP-only pilot skips this step. If you advertise LDAP locations, use a domain-joined host with delegated write access to the relevant directory objects.

   For an LDAP CDP, run `certutil -f -dspublish "<root-crl-file>"`. After replication, retrieve the CRL from the advertised LDAP location. For LDAP AIA, publish the public CA certificate to the matching AIA object using the `SubCA` target.

   Use `certutil -f -dspublish "<root-certificate-file>" RootCA` only for approved **forest-wide trust**.

   > [!NOTE]
   > `SubCA` makes a CA certificate available for chain building. `RootCA` distributes a trusted root across the forest. `NTAuth` identifies CAs trusted for certificate-based domain authentication, such as smart card sign-in. The payroll pilot needs trust only on the issuing server and pilot laptops. It doesn't need forest-wide trust or a new `NTAuth` entry.

![Diagram that shows publication of the root certificate and CRL and trust limited to the issuing server and pilot laptops.](../media/pilot-root-publication.svg)

## Check from a shop network and plan for renewal

From the issuing server and a shop laptop, retrieve the published files. Run `certutil -verify "<root-crl-file>" "<root-certificate-file>"` to check the CRL signature against the verified root certificate. Use `certutil -dump "<root-crl-file>"` to inspect its issuer and **Next Update**.

![Diagram that shows the issuing server and a shop laptop downloading the root CRL and checking its signature, issuer, and next update.](../media/root-certificate-revocation-list-client-checks.svg)

Once the root issues the subordinate certificate, leave the root disconnected. On a pilot laptop, run `certutil -verify -urlfetch "<issuing-CA-certificate-file>"`. Confirm that the chain ends at the pilot root and revocation checking succeeds. A cached CRL can hide a broken shop URL. Use `certutil -URL "<issuing-CA-certificate-file>"` to test each location directly.

Before issuing publisher certificates, configure the issuing CA's own AIA and CDP. A laptop checks the **issuing CA's CRL** for the publisher certificate and the **root's CRL** for the issuing CA certificate. It needs both to check the full chain.

![Diagram that shows a laptop using the issuing CA's CRL for the publisher certificate and the root's CRL for the issuing CA certificate.](../media/payroll-chain-revocation.svg)

Assign a primary and a backup operator. Before **Next Update**, they must publish a fresh root CRL at **every advertised location**. Monitor the published copy from a shop network.

If the root revokes the issuing CA, publish a new base CRL immediately. A laptop that cached yesterday's list may still use it until it expires.

> [!NOTE]
> After a CA key renewal, keep the old CA certificates and their CRLs. Clients still need them to validate certificates signed with the old keys. Keep protected offline backups of the root key, CA database, and configuration. Rehearse recovery with the root disconnected.
