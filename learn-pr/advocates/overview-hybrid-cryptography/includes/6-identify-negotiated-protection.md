The gateway dashboard says "hybrid enabled." That setting shows what the gateway supports, not what it negotiated for this connection. Before sending report S-104, Lynette's app must confirm that the gateway selected a hybrid group. It must also verify the gateway's identity and complete the TLS handshake.

## Evaluate three full handshakes

Contoso requires a fresh hybrid exchange on each connection that carries report S-104. It still accepts a trusted RSA certificate to authenticate the gateway.

A **hybrid-preferred** policy can allow a traditional group. Contoso's **hybrid-required** policy rules out that choice for confidential reports.

In all three attempts, the client offers `X25519MLKEM768` and `X25519`. The gateway uses RSA-PSS for `CertificateVerify` and selects the same TLS 1.3 **cipher suite**, `TLS_AES_128_GCM_SHA256`.

Contoso can keep its RSA certificate here because the credential is suitable for TLS 1.3 server authentication. If the certificate has a Key Usage extension, it must permit digital signatures. The gateway must be able to sign with its private key using an RSA-PSS scheme the client supports. A certificate restricted to key encipherment won't work for `CertificateVerify`.

The cipher suite tells you how TLS protects records and which hash it uses:

| Part of the name | Meaning |
| --- | --- |
| `AES_128_GCM` | AES uses a 128-bit key in Galois/Counter Mode (GCM). It encrypts each record and detects changes. |
| `SHA256` | TLS uses the SHA-256 hash function for key derivation and the handshake transcript. |

> [!TIP]
> Both `X25519MLKEM768` and `X25519` can use the same cipher suite. Check the selected group in the final `ServerHello` to distinguish a hybrid exchange from a traditional one.

Passing the first connection check doesn't authorize the whole route. Compare the results of three attempts to connect Lynette's app to the gateway:

| Attempt | Final `ServerHello.key_share.group` | Gateway identity and handshake verified | First connection meets policy |
| --- | --- | --- | --- |
| A | `X25519MLKEM768` | Yes | Yes. Hybrid key establishment with traditional authentication. |
| B | `X25519` | Yes | No. Only the traditional exchange ran. |
| C | `X25519MLKEM768` | No | No. Reject the connection. |

Use this procedure to interpret a full handshake without a live endpoint:

1. Identify the connection and its intended service name. Don't combine the offer from one attempt with the result of another.
1. Compare the selected group with Contoso's list of approved hybrid groups. The cipher suite doesn't identify the group or certificate type.
1. Check that the client trusted the certificate chain and matched the service name. Did it also verify the handshake signature and complete the handshake?
1. Compare the verified result with the policy for the data you're about to send. If the evidence is missing, classify the result as unknown and withhold the report.

:::image type="content" source="../media/6-full-handshake-decision.svg" alt-text="Diagram that shows the first connection passing only with an approved group, a verified gateway and a completed handshake.":::

If Lynette's app offers both groups, the gateway can select X25519 alone and still complete the handshake. TLS verifies that both peers agree on the negotiated parameters, but it doesn't require the gateway to choose the hybrid group.

If someone changed the offer in transit, the peers would have different transcripts. The handshake checks would fail. Neither policy accepts a failed check, even if the gateway selected the hybrid group.

Don't automatically retry a failed handshake with weaker requirements. A successful retry tells you nothing about why the first attempt failed.

## Evaluate a resumed connection

TLS **resumption** lets Lynette's app reconnect using a pre-shared key (PSK) derived from an earlier session. The client offers a ticket and a **binder**, a value computed over part of the handshake transcript using a key derived from the PSK. The client doesn't send the PSK itself. Offering a ticket doesn't mean the server accepted it.

Use the client's connection result to determine what the gateway accepted:

1. **Identify the selected PSK.** In the final `ServerHello`, `pre_shared_key.selected_identity` identifies which offered PSK the server selected. Use the client's state to confirm it was a resumption ticket for the intended service. An external PSK isn't evidence of a previous session. If the server didn't select a PSK, check the full handshake for an approved hybrid group, a trusted certificate chain, a matching service name, a valid handshake signature and successful completion.
1. **Check the original authentication.** On resumption, the gateway authenticates with the PSK, not a new certificate signature. Check that the original certificate covered the server name the app is using now. Apply Contoso's rules for how long it can rely on that identity check and what changes invalidate it. If the evidence is missing or no longer acceptable, withhold the report and require a new full handshake.
1. **Check the fresh contribution.** With a PSK selected, no server `key_share` means PSK alone. A share identifies the selected group. Require successful handshake verification and completion before counting the connection as eligible.

Suppose the gateway issued a new ticket this morning during resumption. The last full handshake was a month ago. The new ticket doesn't change when the gateway last signed a `CertificateVerify` message. If Contoso's policy requires more recent certificate authentication, even a successful hybrid exchange isn't enough.

The following results assume valid resumption authentication:

| Resumption result | Fresh contribution | First connection meets policy after completion |
| --- | --- | --- |
| PSK alone, no server key share | None | No. A previous hybrid exchange doesn't count as a new one. |
| PSK plus X25519 | Traditional only | No. Freshness alone isn't enough. |
| PSK plus `X25519MLKEM768` | Both required components | Yes, if resumption authentication is still acceptable and the new handshake completes successfully. |

:::image type="content" source="../media/6-resumption-key-shares.svg" alt-text="Diagram that shows why a PSK alone or with X25519 falls short, while a verified PSK plus X25519MLKEM768 meets policy.":::

## Decide when to send

**Early data**, also called zero round-trip time (0-RTT) data, lets the app send bytes before the gateway replies with `ServerHello`. For ticket-based resumption, the ticket and application policy must permit early data. The app must respect the advertised size limit. The gateway can reject early data even if it resumes the session. The early traffic key depends on the first offered PSK and the current `ClientHello`, not on a fresh server share.

:::image type="content" source="../media/6-resumption-timeline.svg" alt-text="Diagram that shows early data leaving before the new server share arrives and S-104 waiting for handshake verification.":::

A replay could cause the service to process an approval twice. For example, the service can use the signed report ID and revision to identify a unique approval within the surveyor's account. It can record the approval and apply its effect in one atomic operation shared across service instances. It must flag conflicting content rather than treating it as an identical retry.

Duplicate handling doesn't change the encryption of bytes already sent. Contoso never permits S-104 in early data.

**Try it:** The client sends report S-104 as early data. The final connection result shows a verified hybrid group. Does that cover the report?

**Answer:** No. The group protects later application traffic. It can't retroactively change the key that protected report S-104. Hold confidential submissions until the required handshake completes.
