Before the next pay run, the payroll lead asks, "How does revoking the test certificate change the OCSP result?" Use the same laptop and disposable certificate for both readings. Leave the live payroll certificate in place.

Use `ocsp-probe.cer`, the public copy of the disposable certificate issued after the pilot CA added the OCSP address. On a pilot laptop that trusts the pilot root CA and supports ML-DSA, run:

```cmd
certutil -dump ocsp-probe.cer
```

Compare **Issuer** and **Serial Number** in the output with the disposable certificate's record under **Issued Certificates** on the pilot CA. If either differs, stop and locate the correct file.

For this pilot, confirm that the same CA key signed both the disposable certificate and the responder's signing certificate. A CA can keep its name when it renews with a new key.

Open `ocsp-probe.cer` on the laptop. On the responder, open `ocsp.msc`, select the pilot issuer's revocation configuration, and choose **View Signing Certificate**. On each certificate's **Certification Path** tab, open its immediate issuer's certificate.

If both paths are valid and the **CA certificate thumbprints** match, both certificates use the same issuing key. If the thumbprints differ, compare the CA certificates' **Public key** values because a renewed CA certificate can reuse the same key. If you can't confirm a key match, stop and review the issuer selection.

In the `certutil -dump` output for `ocsp-probe.cer`, compare both AIA access methods:

- **OCSP:** Confirm that the URL uses HTTP, the pilot responder's fully qualified domain name and the `/ocsp` path.
- **CA Issuers:** Compare the download locations with those on a payroll certificate the same CA issued before the change. The locations should match, and the new responder URL shouldn't appear as a **CA Issuers** entry.

If either check fails, stop and review the pilot CA's AIA settings. A successful chain check alone can't establish that the download locations are intact. Windows might already have the issuing CA's certificate.

To see what OCSP result `certutil` reports for the test certificate, run:

```cmd
certutil -verify -urlfetch ocsp-probe.cer
```

Find **Certificate OCSP** for the disposable payroll certificate, not its issuing CA. Look for `Verified "OCSP"` in that section. A successful chain check or a verified CRL alone isn't an OCSP result.

If the chain check fails or the test certificate's `Verified "OCSP"` result is missing, **stop**. Resolve the problem and repeat the check. Save the full output of the successful check and record the time alongside the issuer and serial number before you revoke anything.

The response might have come from the laptop's cache. The result doesn't prove that Windows contacted the responder during this command or tell you how the payroll app validated an earlier connection.

:::image type="content" source="../media/5-client-status-evidence.svg" alt-text="Diagram that shows how certutil displays the OCSP address with -dump and the leaf's OCSP result with -verify -urlfetch.":::

If you don't get `Verified "OCSP"` before revocation or `Revoked "OCSP"` afterward, match the result to the likely cause:

| Observation | What to investigate |
| --- | --- |
| Signed `unknown` | Confirm that the responder's revocation configuration covers the CA and issuing key that signed the test certificate. |
| OCSP error such as `tryLater` | Check the responder's service and **Revocation Provider Status**. Retry when the responder can supply status information. |
| Timeout | Check that the laptop can resolve the responder's host name and reach the OCSP URL in the test certificate's AIA. |
| CRL result only | Check the leaf's OCSP entry. Run `certutil -URL ocsp-probe.cer` and select **Retrieve** for OCSP to investigate the endpoint. A CRL result or a URL test alone doesn't replace the required OCSP result. |

Once you've saved the successful result, check what the same laptop reports after revocation:

1. Confirm that the pilot issuing CA matches the recorded issuer. Under **Issued Certificates**, locate the entry with the recorded serial number. If you can't confirm it's the disposable payroll certificate, **stop**. Don't rely on the server name alone.
1. Revoke **only that entry** and publish a fresh CRL. Leave the responder signing certificate and all production certificates in place.
1. **Check publication.** Record the CRL number and publication time. Confirm that the published revocation data includes the test certificate's serial number. If the CA uses delta CRLs, check the current base CRL together with the applicable delta CRL.
1. **Check distribution.** From the responder's network, retrieve the CRLs from the distribution locations the pilot issuer's revocation provider uses. Compare each list's issuer, CRL number, and update times with the CA's published copy. For example, to inspect a list saved as `pilot.crl`, run `certutil -dump pilot.crl`. If you can't retrieve a current copy, resolve the distribution problem first.
1. **Check the responder.** Allow the provider to refresh, then recheck **Revocation Provider Status** in `ocsp.msc`. A healthy provider can still be using an earlier CRL that's valid.
1. **Repeat the client check.** On the same laptop under the same account, run `certutil -verify -urlfetch ocsp-probe.cer` against the original file. Save the full output and time separately from the first result. Look for `Revoked "OCSP"` in the test certificate's **Certificate OCSP** section. A failed chain check alone doesn't establish that OCSP reported the certificate as revoked.

> [!NOTE]
> If you still see `Verified "OCSP"`, the laptop might be reusing an earlier `good` response. Wait for that response to expire, then repeat the same command. If the result persists, share the CRL numbers, publication times and saved output with the CA and responder administrators. The test isn't complete until the test certificate's **Certificate OCSP** section shows `Revoked "OCSP"`.

After the second client check, reopen **View Signing Certificate > Details** in `ocsp.msc`. Record the thumbprint and time again. If the thumbprint changed, keep both records. Confirm that the replacement certificate is current, has the **OCSP Signing** purpose and an ML-DSA-65 public key, and was signed by the same CA key as the disposable certificate. The console shows which certificate the responder selected at each inspection, not necessarily which one signed a cached response.

To find out whether the payroll app refuses the connection, test the app against an isolated payroll endpoint. Use its normal TLS client and revocation policy. Never revoke the live server certificate as a test.
