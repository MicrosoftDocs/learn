To script enrollment, put the published template's internal name and key settings in an INF file. Use `certreq` to create the request, submit it to the pilot CA, and install the issued certificate. Grant the publisher's user account **Read** and **Enroll** on **PQC Code Signing** and the payroll server's computer account those rights on **PQC Payroll TLS**. The publisher enrolls on the release workstation, and the server enrolls on its own host.

## Request the code-signing certificate on the release workstation

Contoso is replacing the release workstation before the shops get the update. The publisher needs a new key, not a new template. An INF file lets IT review and reuse the request settings. The new private key stays on the replacement release workstation.

On the patched replacement release workstation, sign in as the publisher and create `request.inf`. The `Subject` line supplies a name in the request. Because **PQC Code Signing** builds the issued subject from AD DS, that line doesn't override the publisher identity selected by the template's directory-based subject settings. For `CertificateTemplate`, enter the internal template name, `PQCCodeSigning`, not its display name:

```ini
[Version]
Signature="$Windows NT$"

[NewRequest]
Subject = "CN=Pilot Code Signer"
RequestType = PKCS10
ProviderName = "Microsoft Software Key Storage Provider"
ProviderType = 0
KeyAlgorithm = "ML-DSA:44"
KeySpec = AT_SIGNATURE
KeyUsage = 0x80
HashAlgorithm = NoHash
Exportable = FALSE

[EnhancedKeyUsageExtension]
OID = 1.3.6.1.5.5.7.3.3

[RequestAttributes]
CertificateTemplate = PQCCodeSigning
```

`0x80` requests Digital Signature. The EKU requests Code Signing. The CA's template policy still applies. Run these commands on the release workstation as the publisher and select the pilot issuing CA when prompted:

```cmd
certreq -new request.inf signer.req
certreq -submit signer.req signer.cer
```

`-new` creates the private key and writes a PKCS #10 request to `signer.req`. `-submit` sends only that request to the CA. If the CA issues `signer.cer` immediately, the certificate is ready to accept on this workstation. Retrieval is only necessary for deferred issuance.

If submission returns a pending disposition, keep the request and its private key and record the issuing CA and request ID. A certificate manager with **Issue and Manage Certificates** permission on the CA reviews the request in `certsrv.msc` under **Pending Requests** and selects **All Tasks > Issue** only after approval. Template enrollment permissions don't grant that role.

After issuance, retrieve the certificate as the original publisher on the same workstation. Replace `CAHOST\CAName` with the configuration string of the CA that received the request, and replace `47` with that request's ID:

```cmd
certreq -retrieve -config "CAHOST\CAName" 47 signer.cer
```

Continue only when the CA has issued the certificate and the matching `signer.cer` is available, either from immediate issuance or successful retrieval. If the request remains pending or is denied, don't run acceptance against a missing or unrelated file. Don't rerun `-new` merely to retrieve the result.

Accept the issued certificate as the original publisher on the same release workstation:

```cmd
certreq -accept -user signer.cer
```

`-accept` links the issued certificate to the publisher's existing private key. The key stays on the release workstation.

:::image type="content" source="../media/5-publisher-request-round-trip.svg" alt-text="Diagram that shows the request going to the CA and the certificate returning while the private key stays on the workstation.":::

## Request the TLS certificate on the payroll server

On the payroll server, create `payroll-tls.inf` with the settings for a machine key. Replace `payroll.contoso.example` with the server's DNS name. The template takes the issued certificate's subject and DNS SAN from AD DS, not from requester-supplied names.

```ini
[Version]
Signature="$Windows NT$"

[NewRequest]
Subject = "CN=payroll.contoso.example"
RequestType = PKCS10
MachineKeySet = TRUE
ProviderName = "Microsoft Software Key Storage Provider"
ProviderType = 0
KeyAlgorithm = "ML-DSA:65"
KeySpec = AT_SIGNATURE
KeyUsage = 0x80
HashAlgorithm = NoHash
Exportable = FALSE

[EnhancedKeyUsageExtension]
OID = 1.3.6.1.5.5.7.3.1

[RequestAttributes]
CertificateTemplate = PQCPayrollTLS
```

Run these commands from an elevated prompt on the payroll server. `-AdminForceMachine` submits from Local System context, using the domain-joined server's computer identity, which holds **Enroll**. This is separate from selecting a machine key and certificate store. Select the pilot issuing CA when prompted:

```cmd
certreq -new -machine payroll-tls.inf payroll-tls.req
certreq -submit -AdminForceMachine payroll-tls.req payroll-tls.cer
```

If the CA issues `payroll-tls.cer` immediately, the certificate is ready to accept in the payroll server's machine context. Retrieval is only necessary for deferred issuance.

If CA policy holds the request pending, record the issuing CA and request ID and retain the original machine key. A certificate manager with **Issue and Manage Certificates** permission reviews the request in `certsrv.msc` under **Pending Requests** and selects **All Tasks > Issue** only after approval.

After issuance, retrieve the certificate from an elevated prompt on this server. Replace `CAHOST\CAName` and the example request ID `48` with the actual values:

```cmd
certreq -retrieve -AdminForceMachine -config "CAHOST\CAName" 48 payroll-tls.cer
```

Accept the certificate only after immediate issuance or successful retrieval has produced the matching `payroll-tls.cer`. A pending, denied, or failed request isn't an issued certificate. Don't create a new key or bypass approval to complete the request. On the same payroll server, run:

```cmd
certreq -accept -machine payroll-tls.cer
```

The issued certificate is associated with the original machine key on this server.
