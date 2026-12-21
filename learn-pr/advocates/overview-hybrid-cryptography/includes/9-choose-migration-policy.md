Lynette uses the same field computer to check the intake service's public status and submit report S-104. Requiring a hybrid key exchange for status checks would block older clients that support only traditional exchanges. For report submissions, Contoso requires a hybrid key exchange because S-104 must remain confidential for 20 years.

## Inventory the operations

A **cryptographic inventory** records what needs protection, which systems provide it, and how you know they did. Trace report S-104 from Lynette's computer to the archive. Include the tools that must read it later.

The following example records Contoso's findings before it approves the new submission path:

| Operation and lifetime | Current protection | Dependency | Evidence to obtain |
| --- | --- | --- | --- |
| Client to gateway. Contents remain private for 20 years. | Hybrid or X25519, with RSA gateway authentication | Field client, TLS provider, gateway listener | Selected group, verified identity, handshake completion, and send time |
| Gateway to service. Same report lifetime. | X25519 only | Gateway's outbound client and service listener | A separate connection result for the service name |
| Report approval. Verifiable for 20 years. | RSA-PSS with ML-DSA on updated clients | Signing application, issuers, verifier, and evidence store | Both results for the same signer, revision, and purpose |
| Archive and backups. Confidential and recoverable for 20 years. | A managed symmetric KEK wraps the DEK. | Key versions, access policy, backup reader | Confirm the actual encryption and wrap algorithms and key versions. Demonstrate a successful restore and signature review. |

For each TLS connection, record whether it resumed. If it did, record when the last full authentication occurred and whether that authentication still meets policy. Record whether any report bytes were sent as early data. Don't log tickets or secrets.

:::image type="content" source="../media/9-cryptographic-inventory.svg" alt-text="Diagram that shows the X25519-only connection to intake blocking submissions even when the first connection is hybrid.":::

Lynette can't submit S-104 even if her app completes a verified hybrid handshake with the gateway. The gateway still uses X25519 alone to reach the intake service. Enabling hybrid exchanges for incoming connections doesn't change outgoing connections.

## Set a minimum for each use

Prioritize information that must remain secret for years and signing systems that are hard to replace. Allow for the time needed to update devices, providers, issuers, and recovery tools.

Contoso adopts these rules for the migration:

- **Report submission:** Keep submissions disabled until Contoso has approved the whole route. Once enabled, the app must verify a fresh hybrid exchange with the gateway before sending. The gateway must independently verify a fresh hybrid exchange with the intended intake service on the connection it uses to forward the report. If a required result is absent or fails, stop at that step. Never send report data as early data on either connection.
- **Public status:** Permit a time-limited traditional exchange for older clients on a separate status endpoint. Continue to require server authentication. Don't accept report bodies or sensitive credentials on that endpoint.
- **Report approval:** Require both signatures and preserve historical validation evidence. Route unsupported formats for review without marking the report approved.
- **Archive:** Retain the managed symmetric wrap if it meets policy. Review every recovery route before introducing a public-key alternative.

For each exception, record who owns it, what it permits, and when it ends.

For example, the field support lead ends the status exception when Contoso replaces the last legacy client. If the exception expires first, the lead must reassess it.

Contoso might later choose PQC alone. First, confirm that it meets Contoso's security requirements and that every endpoint and recovery tool supports it. Approve the change in policy. Don't switch automatically when a hybrid operation fails.

## Distinguish availability from use

An algorithm can appear in a standard long before a particular connection uses it. Use different evidence for each claim:

| Claim | Evidence | What it doesn't establish |
| --- | --- | --- |
| A standard defines the design. | Published algorithm and protocol specifications | A particular product implements them. |
| An implementation has been validated. | Applicable validation record, version, environment, and approved mode | Every configuration or protocol using the library is covered. |
| A provider supports the operation. | Provider documentation and a capability result such as `MLKem.IsSupported` | The TLS stack offers a hybrid group. |
| A configuration enables the group. | Effective policy on both endpoints of the connection | The peers selected it. |
| A connection used the group. | Completed, authenticated connection result with the selected group | A second connection, report signature, or archive wrap has the same protection. |

## Measure the cost

With X25519 alone, each peer sends a 32-byte share. With `X25519MLKEM768`, Lynette's app sends 1,184 extra bytes and the gateway sends 1,088 extra bytes. That's 2,272 extra bytes for the shares alone, assuming one share per peer.

If the client also sends a separate X25519 share, the first message grows again. If it defers the hybrid share, a retry can cost a round trip. Larger messages can span more packets or expose size limits in network intermediaries.

Measure signature and certificate growth separately. A new gateway certificate chain affects the TLS handshake. A second signature on report S-104 adds application bytes. Changing only the key exchange doesn't add a second certificate.

Compare representative clients on the same networks with the same workload. Track message sizes, negotiated groups, retries, completion times, and failures by client type. Record whether a session resumed. Don't log private keys, traffic secrets, or report contents.

**Interpret a result:** One client group completes 97 of 100 attempts. All 97 successful connections are hybrid. What should Contoso report?

**Answer:** Hybrid selection was 100% among completed connections. The completion rate was 97%. Investigate the three failures before expanding the rollout. Reporting only the first percentage would hide a compatibility problem.

## Retire a dependency without losing records

**Cryptographic agility** is the ability to change algorithms and keys without redesigning the application. For example, Contoso can require a new format for today's reports while still reading older backups. Each file's version tells the reader which format to use.

Use a retirement sequence that preserves access:

1. Identify new writes, existing reports, backups, and verification tools that depend on the old key or algorithm.
1. Move new submissions to the approved profile. Confirm the selected protection on both connections and the signature results at intake.
1. Rewrap stored keys or renew evidence where required. Preserve the original signed representation and historical validation material.
1. Restore an older backup in an approved environment. Confirm the reader can reproduce the required decryption inputs. Demonstrate authenticated decryption and historical verification of both signatures on the recovered bytes.
1. Stop using the old key or algorithm for new operations. Before disabling or destroying a recovery key, confirm that no retained report or backup depends on that version and that policy permits its removal. Include symmetric KEKs and any private keys needed to recover archived data.

Suppose new reports use KEK version 2. An older backup still needs version 1 to unwrap its DEK. Restoring that backup with version 1 proves the old key still works, not that Contoso can remove it. Keep version 1 available for authorized recovery while any retained copy needs it. When a backup expires, check the remaining copies before removing the key.

To verify Lynette's signature, the reviewer needs her original public key and the evidence that Contoso trusted it. The reviewer doesn't need her private signing key.

Decryption is different. If Contoso destroys the only key that can unwrap the DEK, nobody can read report S-104.
