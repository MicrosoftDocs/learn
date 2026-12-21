Contoso's hybrid exchange requires both X25519 and ML-KEM because each contributes to the shared secret. An older field computer that supports only X25519 can't complete the exchange. Once both components run successfully, either can still protect the secret if the other breaks.

## Combine the results

A **combiner** defines how the protocol uses both results to produce one secret. Running two algorithms helps only if both results contribute to that secret.

The interface can hide or expose the separate exchanges. Compare these two designs:

| Design | What the protocol sees | What both peers must support |
| --- | --- | --- |
| Composite key establishment | One choice. For example, one TLS group carries both contributions in a single share. | The same group, share format, checks, and combination rule |
| Non-composite key establishment | Separate steps. For example, Internet Key Exchange version 2 (IKEv2) can run several exchanges in sequence. | The same exchanges, their order, and the rules for combining their results |

An IKEv2 exchange is PQ/T hybrid only if the selected components include both types. Likewise, a single TLS group name can represent either a traditional exchange or a hybrid one.

An X25519-only client can use a separate X25519 group if policy permits. It can't process half a hybrid group. The ability to connect to an older peer is **interoperability**. The protection achieved on that connection depends on what the peers actually used.

:::image type="content" source="../media/4-key-establishment-interfaces.svg" alt-text="Diagram that shows two contributions in a single TLS group versus two successive exchanges in IKEv2.":::

## Reason about a recorded connection

Lynette's app verified the gateway. Both peers completed the full handshake and combined the secrets correctly. They used the result to derive **traffic keys**, the symmetric keys that encrypt and decrypt messages.

An observer recorded the connection but obtained no keys from either peer.

Consider what the observer could learn later under three different assumptions:

| What becomes recoverable from the recording? | What still protects the exchange? | Consequence for report S-104 |
| --- | --- | --- |
| Only the X25519 secret | The ML-KEM secret | Even if a future quantum computer breaks X25519, the observer still can't read report S-104. |
| Only the ML-KEM secret | The X25519 secret | Traditional protection remains. Contoso can no longer count on quantum resistance. |
| Both component secrets | Neither component | This handshake used no other secret input. The observer can use both secrets and the recording to reconstruct the traffic keys. |

:::image type="content" source="../media/4-recorded-traffic.svg" alt-text="Diagram that shows what protects the recorded upload when an observer recovers only X25519, only ML-KEM or both secrets.":::

The goal is to preserve confidentiality even if one component breaks. The security strengths of the two components don't add.

> [!NOTE]
> **Key length** counts bits. **Security strength** estimates the work needed to break the protection. For example, 128 bits of security corresponds to the effort of guessing a random 128-bit key by trial and error. Contoso's two 32-byte secrets give it 512 bits of input, not necessarily 512 bits of security.

This protection depends on a reviewed design and correct implementations. Each component needs independent key material and reliable randomness. A faulty random number generator could make both private inputs predictable.

A leaked traffic key poses a separate risk. Someone with the key for Lynette's upload can read report S-104 without recovering either component secret.

## Distinguish a break from a failure

An **algorithm break** can expose a secret even when both peers follow the protocol. An **operation failure** means a peer can't complete a required step.

Suppose the gateway can't validate the client's ML-KEM key. That's an operation failure. The gateway must stop. Continuing with X25519 alone would change the exchange the peers agreed to use.

Now suppose researchers later break ML-KEM. Contoso must assess which past submissions might be at risk. For new connections, choose an approved replacement even if X25519 still protects earlier traffic.

:::image type="content" source="../media/4-algorithm-break-operation-failure.svg" alt-text="Diagram that shows why a failed check stops the exchange and a later algorithm break calls for a review of past traffic.":::

## Separate input encoding from key derivation

**Concatenation** places one byte sequence after another. In `X25519MLKEM768`, the 32-byte ML-KEM secret comes first, followed by the 32-byte X25519 secret. Both peers know the order and where each field ends.

:::image type="content" source="../media/4-secret-concatenation.svg" alt-text="Diagram that shows the ML-KEM secret in bytes 1 to 32 and the X25519 secret in bytes 33 to 64.":::

**Key extraction** turns the combined inputs into one **pseudorandom** secret. The same inputs always produce the same result. That's how Lynette's app and the gateway agree. To an observer who lacks the secret inputs, the result should look random.

:::image type="content" source="../media/4-key-extraction.svg" alt-text="Diagram that shows both peers using the same salt and 64-byte input to extract matching handshake secrets.":::

**Key expansion** uses that secret to derive different values for different jobs. For example, TLS uses distinct labels for traffic from Lynette's app and traffic from the gateway.

:::image type="content" source="../media/4-key-expansion.svg" alt-text="Diagram that shows how client and server labels produce distinct traffic secrets from one handshake secret and transcript hash.":::

The TLS **transcript** records the handshake messages in order. The **transcript hash** is a short fingerprint of those messages. TLS uses it to tie the keys to this exchange and check that both peers saw the same messages.

:::image type="content" source="../media/4-transcript-hash.svg" alt-text="Diagram that shows the transcript hash contributing to key derivation and the Finished check for changed or reordered messages.":::

The TLS combiner relies on those checks. Don't copy its concatenation rule into an archive format or use the combined bytes directly as an AES key.

For example, a traffic key taken from the first 32 bytes of this 64-byte input would depend on ML-KEM alone. Changing the X25519 secret wouldn't change the key.
