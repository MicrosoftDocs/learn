Consider what happens when Lynette's application establishes a secure connection to Contoso's gateway to submit report S-104. In this example, the gateway selects `X25519MLKEM768`, a hybrid TLS 1.3 **named group**. This group specifies which key establishment algorithms both peers use and how they format the information they exchange.

## Read the handshake in order

The client's `supported_groups` extension lists groups it can use. Its `key_share` extension carries public values for groups it's prepared. The two lists don't need to contain the same number of entries.

In a full handshake with server authentication, the gateway presents an **X.509 certificate**. X.509 defines how a certificate records an identity, a public key, and an issuer's signature.

Lynette's app checks the **certificate chain**. It follows the gateway's certificate through its issuers to a root the app already trusts. The app doesn't present a client certificate in this example. Lynette's report signatures travel later, with report S-104.

:::image type="content" source="../media/5-hybrid-handshake.svg" alt-text="Diagram that shows the hybrid shares in ClientHello and ServerHello, the gateway's proof of identity and both Finished messages.":::

In this example, the app generates fresh, independent ML-KEM and X25519 key pairs for the connection. The gateway generates its own ephemeral X25519 pair and uses fresh randomness for encapsulation. The negotiated group tells you which exchange ran. It can't prove how either endpoint generated its keys.

Trace what crosses the network and what stays on each peer:

1. **ClientHello:** The client advertises its groups. For the hybrid group, it sends an ML-KEM encapsulation key followed by an ephemeral X25519 public share. It keeps both private values.
1. **Gateway calculation:** The gateway checks the client's encapsulation key. It uses that key to generate the ML-KEM secret and ciphertext. For X25519, it combines its private value with the client's public share. It keeps both secrets.
1. **ServerHello:** The gateway identifies the selected group and returns the ML-KEM ciphertext followed by its X25519 public share.
1. **Client calculation:** The client checks the ciphertext length and decapsulates the ciphertext. It combines its private X25519 value with the gateway's public share. Both peers reject an all-zero X25519 result. Otherwise, each derives its own copy of the handshake keys.
1. **Gateway authentication:** The gateway sends encrypted extensions, its certificate chain, `CertificateVerify`, and `Finished`. The client validates the gateway's identity and checks the protected messages.
1. **Client confirmation:** The client sends its own `Finished`. The gateway verifies it. These checks establish whether the first connection meets Contoso's policy. They tell the app nothing about the gateway's connection to the intake service.

An explicit input error ends the handshake. Implicit rejection can leave the peers with different keys. The client may then reject the first protected message before it checks `Finished`.

:::image type="content" source="../media/5-hybrid-handshake-checks.svg" alt-text="Diagram that shows what each peer sends and checks before the client-to-gateway connection passes Contoso's policy.":::

## Understand how TLS handles a missing hybrid key share

Lynette's application supports both traditional and hybrid key establishment. However, hybrid key shares are considerably larger than traditional key shares. To reduce the size of its initial connection request, the application can advertise support for both methods while supplying only the traditional key share.

Contoso's gateway requires hybrid key establishment for confidential survey reports. It handles the missing hybrid key share as follows:

1. Lynette's application sends a `ClientHello` advertising support for both `X25519` and `X25519MLKEM768`. It includes only the X25519 public share.
1. The gateway sends a `HelloRetryRequest` asking the application to provide the `X25519MLKEM768` key share.
1. The app checks that it advertised `X25519MLKEM768` but didn't already send a share for that group. In the second `ClientHello`, it replaces the entire `key_share` list with one new entry for `X25519MLKEM768`. That entry contains the ML-KEM encapsulation key followed by the X25519 public share. There's no separate X25519 entry.
1. The gateway selects the hybrid group in its `ServerHello`, and the handshake continues.

This process adds an extra network round trip. It doesn't establish a new connection or weaken Contoso's security requirements.

TLS still binds the first `ClientHello` to the exchange. For the transcript calculation, each peer replaces the first `ClientHello` with a special `message_hash` message containing its hash. Neither peer sends that extra message on the network. If the client receives a second `HelloRetryRequest`, it aborts the handshake.

A `HelloRetryRequest` alone doesn't prove that hybrid key establishment succeeded. Lynette's application must confirm the selected hybrid group, verify the gateway's identity, and complete the handshake before sending report S-104.

:::image type="content" source="../media/5-hybrid-key-share-retry.svg" alt-text="Diagram that shows a HelloRetryRequest prompting the client to replace its X25519 entry with one X25519MLKEM768 entry.":::

## Follow the bytes

The name `X25519MLKEM768` starts with X25519, but the group's specification puts ML-KEM first. Compare the two public shares with the local input to key extraction. The sizes exclude TLS framing, the extra fields that identify each message and its length:

| Value | ML-KEM-768 first | X25519 second | Total |
| --- | --- | --- | --- |
| Client share on the network | 1,184-byte encapsulation key | 32-byte public share | 1,216 bytes |
| Gateway share on the network | 1,088-byte ciphertext | 32-byte public share | 1,120 bytes |
| Local input to key extraction | 32-byte secret | 32-byte secret | 64 bytes |

A network observer can read the gateway's 1,120-byte share. It contains the ML-KEM ciphertext and the X25519 public share, not the 64 bytes of secret material each peer supplies to key extraction.

:::image type="content" source="../media/5-hybrid-share-bytes.svg" alt-text="Diagram that shows 1,216 bytes sent by the client, 1,120 bytes sent by the gateway and 64 secret bytes kept on each device.":::

## Derive keys for different purposes

TLS uses the **HMAC-based key derivation function (HKDF)** to extract and expand secrets. HMAC is a message authentication code that uses a key and a hash function. HKDF uses the same calculation to turn the peers' shared inputs into matching secrets.

HKDF extraction takes two inputs. One is the combined ML-KEM and X25519 secret. The other is a **salt**, a value that links this calculation to the previous stage of the TLS handshake.

TLS calls the first secret it calculates the **early secret**. Both peers derive the salt from it. In this TLS-specific pseudocode, `||` means concatenation:

```text
shared_secret = ML_KEM_768_secret || X25519_secret
handshake_secret = HKDF_Extract(derived_salt, shared_secret)
```

> [!NOTE]
> The salt isn't a third key share. Both peers calculate it locally. In this full handshake, TLS uses zeros in place of a pre-shared key to calculate the early secret. When the peers reconnect, they can use a key from the earlier session instead.

The **handshake secret** is the result of extraction. Neither peer uses it directly to encrypt report S-104. Both peers derive separate keys for each direction of handshake and application traffic.

:::image type="content" source="../media/5-traffic-secrets.svg" alt-text="Diagram that shows HKDF combining two secrets and deriving separate keys and IVs for each direction and stage.":::

A **traffic secret** is an intermediate value for one stage and one direction. For example, Lynette's upload and the gateway's reply use different traffic secrets. Each peer derives the same four initial traffic secrets:

- **Handshake:** TLS derives separate client and server handshake traffic secrets from the handshake secret. The transcript hash includes messages through `ServerHello`.
- **Application:** TLS derives the **main secret**. It uses that secret and the transcript hash through the server's `Finished` to derive the first client and server application traffic secrets.

:::image type="content" source="../media/5-traffic-directions.svg" alt-text="Diagram that shows which traffic secrets protect the two Finished messages, the S-104 upload and the gateway's reply.":::

TLS splits application data into protected units called **records**. For Lynette's upload after the handshake, the app and the gateway use the client application traffic secret to derive the following two values:

| Value | Role in Lynette's upload |
| --- | --- |
| Traffic key | The app encrypts the report with this key. The gateway uses its copy of the key to decrypt it. |
| Initialization vector (IV) | TLS combines this starting value with each record's sequence number. The result is a unique value, called a *nonce*, for each record encrypted under that key. |

:::image type="content" source="../media/5-transport-record-protection.svg" alt-text="Diagram that shows how one IV and three sequence numbers produce three distinct nonces under the same traffic key.":::

Suppose report S-104 spans three TLS records. The app can use the same traffic key and IV for all three. The different sequence numbers give each record a different nonce.

The following checks explain why matching component secrets alone aren't enough:

| Mechanism | What it establishes |
| --- | --- |
| Certificate chain and service name checks | A trusted issuer binds the accepted public key to the intended gateway identity. |
| `CertificateVerify` | The gateway signs data that includes the transcript hash. This proves it holds the private key for its certificate. |
| `Finished` | Each peer confirms that the handshake keys and transcript agree so far. The client's message doesn't identify Lynette. |
| Authenticated encryption | A symmetric cipher protects TLS record contents and detects changes. Its protection ends at the TLS endpoint. |

## Demonstration: Change one input at a time

Use this separate .NET 10 console example to see how each input affects the result. The two 32-byte arrays and the fixed salt are public test data. You don't need a KEM provider or network connection.

The .NET `HKDF.Extract` overload takes the hash name, input keying material and salt, in that order. TLS notation puts the salt first: `HKDF-Extract(salt, input_keying_material)`.

```csharp
using System;
using System.Security.Cryptography;

byte[] first = new byte[32];
byte[] second = new byte[32];
Array.Fill(first, (byte)0x11);
Array.Fill(second, (byte)0x22);
byte[] salt = "public example salt"u8.ToArray();

byte[] Extract()
{
    byte[] input = [.. first, .. second];
    return HKDF.Extract(HashAlgorithmName.SHA256, input, salt);
}

byte[] baseline = Extract();
bool Matches() => CryptographicOperations.FixedTimeEquals(baseline, Extract());

Console.WriteLine($"Same inputs: {Matches()}");
first[0] ^= 1;
Console.WriteLine($"First changed: {Matches()}");
first[0] ^= 1;
second[0] ^= 1;
Console.WriteLine($"Second changed: {Matches()}");
```

Expect `True`, `False`, and `False`. The second change to `first[0]` restores the original value before the last comparison. Each changed run therefore differs from the baseline in only one input.

This demonstrates repeatability and input dependence. It doesn't prove that the combiner is secure. It doesn't implement TLS. Never print real component secrets or derived keys.

## Separate later disclosure from impersonation

**Forward secrecy** protects earlier sessions against later disclosure of a long-term authentication key. The gateway used its RSA key to sign the handshake, not to encrypt the two ephemeral secrets.

Suppose both peers erase their temporary secrets after Lynette uploads report S-104. The gateway's RSA signing key leaks next year. That key alone won't let anyone decrypt the recorded upload.

Now consider an X25519-only connection. A future quantum computer could recover the secret from the recorded public shares. Erasing the private values doesn't remove those shares from the recording.

Impersonation **during** the handshake poses a different risk. Lynette's app could encrypt report S-104 for the wrong recipient. Even a hybrid exchange can't replace the gateway identity check.
