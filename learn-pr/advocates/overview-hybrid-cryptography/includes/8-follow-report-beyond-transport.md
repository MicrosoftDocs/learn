A reviewer asks for report S-104 after Lynette has left Contoso. Her original certificate has expired. The archive can decrypt the file. Does that establish that Lynette approved it?

## Locate the end of each protection

The first TLS connection ends at the gateway. The gateway can read the request. Its separate connection to the intake service uses different keys and can negotiate a different group.

The second connection ends at the service. The service verifies Lynette's signatures before archiving the signed report. Neither TLS connection protects a plaintext copy in a queue, a diagnostic log, or a backup. Limit where the gateway and service can write report contents.

If the gateway must never see the contents, two TLS connections don't meet that requirement. The sender would need an approved form of content encryption for the final recipient.

## Protect the stored data key

**Envelope encryption** uses one key to encrypt the data and another to protect that key. **Key wrapping** protects a key's confidentiality and integrity with another key.

Follow report S-104 into the archive and back out again:

1. **Encrypt the signed report.** Generate a data encryption key (DEK). Use the archive's approved authenticated-encryption format. If you use AES-GCM, never reuse a nonce with the same DEK.
1. **Wrap the DEK.** Use an approved key-wrapping method that protects the DEK's confidentiality and integrity under a key encryption key (KEK).
1. **Preserve the recovery inputs.** Keep the ciphertext and authentication tag, wrapped DEK, format and algorithm identifiers, and the KEK identifier and version. Store or reliably reconstruct the nonce and any associated data the format authenticates but doesn't encrypt. Never log or archive the unprotected DEK.
1. **Read the report.** For an authorized request, unwrap the DEK and perform authenticated decryption using the same inputs. If unwrapping or authentication fails, stop. Use the recovered bytes only after successful authentication. Check Lynette's signatures separately.

A key management service can already hold a symmetric KEK. That design doesn't need a public-key exchange for every report. Review how the service protects and recovers that key.

Alternatively, the service can use an approved hybrid scheme for the archive recipient. First confirm from a trusted source that the whole public key set belongs to that recipient and is authorized for this use. Follow the scheme's checks and its rule for deriving one wrapping key from both contributions. Stop if either required key is missing or any required check fails or can't be completed.

Keep the scheme and key identifiers and all public inputs the scheme needs for recovery, such as a KEM ciphertext and an ephemeral public share where applicable. For this two-key design, the recipient needs access to both corresponding private keys. Test that recovery path from a backup.

## Count independent recovery paths

Contoso considers keeping a traditional wrap for an older recovery tool. Both proposed designs use two algorithms, but they expose different ways to recover the same DEK.

:::image type="content" source="../media/8-key-recovery.svg" alt-text="Diagram that shows how a combined wrap needs both inputs, while either independent wrap releases the entire data key.":::

With **one combined wrap**, the recipient needs both contributions to recover the DEK. Losing either private key could make report S-104 unreadable. Test that Contoso can recover both keys.

With **two independent wraps**, either path releases the whole DEK. The traditional recovery tool has the same access to report S-104 as the newer tool. Anyone who can defeat the weaker wrap can bypass the stronger one.

Rewrapping replaces the protection around a DEK. If the report format authenticates wrapping metadata that changes, follow the format's update procedure. Don't assume the original tag will still verify.

Rewrapping doesn't change a copy someone collected with the old wrap. If the DEK itself was exposed, wrapping that same key again can't restore its secrecy.

Unlike ephemeral TLS keys, a recipient's archive key might remain usable for years. Don't assume forward secrecy for old archived objects. Include backup copies and recovery keys in the review.

## Preserve evidence for a future reviewer

Decryption recovers bytes. It doesn't tell the reviewer when Lynette signed them or which keys Contoso trusted then. Preserve that evidence while it's available.

A **trusted timestamp** links a hash of data to a time. A trusted time service signs that link.

At intake, the service requests a trusted timestamp for each signature on revision 3. It checks the response status and verifies the timestamp authority's signature on each token. It checks that the hash algorithm and hash in the token match the ones it submitted for that signature. It verifies the authority's certificate and status, the response's timeliness and the applicable policy. It preserves the tokens and the evidence needed to validate them.

Suppose the verified times are 11:55 AM for RSA-PSS and noon for ML-DSA. Within the time service's accuracy, the evidence shows that both signatures existed by noon. The first token alone says nothing about the second signature. Neither token identifies Lynette or proves the exact time she approved the report.

Contoso could instead use an approved evidence record that covers the signed report and both signatures as a group. A timestamp on the report alone wouldn't establish when either signature existed.

:::image type="content" source="../media/8-archive-evidence.svg" alt-text="Diagram that shows the evidence kept at intake, renewed before it weakens and checked against the signed report in year 20.":::

**Historical validation** asks whether the evidence supports trust in each signature at the relevant time. A signed Online Certificate Status Protocol (OCSP) response can contain results for several certificates. Match the right entry to each certificate you need to check. Verify the responder's authority, the signature and the times the status applies to. A status of `good` alone doesn't prove identity or authority to approve S-104.

A certificate revocation list (CRL) reports revocations within its scope. Check its issuer, signature, coverage and dates. Keep the relevant historical evidence for both signing paths. A current list might no longer include an expired certificate.

> [!NOTE]
> Suppose Lynette signed report S-104 in May and the issuer revoked her certificate in June. The reviewer needs to know why. If her key was already compromised in April, the June revocation date alone can't establish that the May signature was trustworthy.

Keep the following evidence with the protected record or in a reliably linked evidence store:

- **What Lynette signed:** The exact bytes, both signatures, the report format, and the purpose of signing.
- **Which keys Contoso trusted:** The signing and intermediate certificates, the record linking both public keys to Lynette's signer ID, and the policy and trust anchors Contoso authorized at the time. Storing a root certificate doesn't make it trusted.
- **Who could approve report S-104:** Records showing Lynette's authority to approve revision 3 for release.
- **Whether her certificates were valid:** Historical status evidence, such as signed OCSP responses or applicable CRLs.
- **When the signatures existed:** Trusted timestamps, the records needed to validate them, and any later renewals.

Renew evidence before the current timestamp credentials expire or the protection becomes unreliable. If the archive uses Evidence Record Syntax, choose the renewal according to what's at risk:

- **Timestamp renewal:** If the timestamp signing key or certificate is nearing the end of its useful life and the archive hash is still sound, obtain a new archive timestamp covering the previous timestamp. Keep the chain.
- **Hash-tree renewal:** If the hash that links archived objects to their evidence is nearing the end of its useful life, use a stronger approved hash over all covered objects and the prior archive timestamp chains, as the format specifies. Obtain a new timestamp and start a linked chain. Hashing only today's copy of S-104 omits the old evidence.

Renewing evidence preserves a history. Rewrapping changes how the DEK is protected. Neither recreates missing proof of signing time.

In year 20, recover the exact signed bytes. Check what each timestamp covers and confirm that each renewal took place while the previous protection was still reliable. Validate the latest timestamp at review time. Use that evidence and the historical policy to determine which time period the evidence supports. Verify both signatures on the same revision and purpose. Check both certificate paths, their historical status, the signer ID and Lynette's authority for that period.

Lynette's certificate might have expired years ago. That doesn't mean it was invalid when she signed. A timestamp obtained today can't fill a 20-year gap in the evidence.

After rotating the KEK, Contoso restores report S-104 from a backup and records a successful recovery for that copy.

The reviewer records the outcome of the approval check separately. If the evidence doesn't support the required conclusion, Lynette's approval remains unverified.
