Lynette's computer and the gateway each compute the keys that protect their traffic. Neither sends those keys over the network. To see how they get matching results, compare the two parts of the hybrid exchange.

## Establish a secret with X25519

**Diffie-Hellman key agreement** lets two peers compute the same secret from different private inputs. X25519 performs this operation on an elliptic curve. Each peer creates an *ephemeral* key pair for this exchange. It doesn't use that pair as a long-term identity.

Follow the two sides of an ephemeral X25519 exchange:

1. The client generates a private value and computes its public share. The gateway independently does the same.
1. Each peer sends its public share and keeps its private value.
1. The client combines its private value with the gateway's public share. The gateway combines its private value with the client's public share.
1. For valid inputs, the two calculations produce the same shared secret. The peers validate the result as their protocol requires.

An observer sees both public shares. With X25519, it's computationally difficult to recover the secret from those shares alone.

:::image type="content" source="../media/3-curve-key-agreement.svg" alt-text="Diagram that shows each peer combining its private value with the other peer's public share to compute the same X25519 secret.":::

## Establish a secret with ML-KEM

A **key encapsulation mechanism (KEM)** lets the gateway create a shared secret using the client's public key. The client recovers the secret with its private key.

The Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) puts the noisy equations in the public key. Lynette's app can share that key with the gateway while keeping the private values on her computer.

Both peers must use the same **parameter set**. It's a standard combination of settings that determines the sizes of the keys and ciphertext. For example, ML-KEM-768 uses a 1,184-byte public key and produces a 1,088-byte ciphertext.

Here's what each side needs and produces at each step:

| Operation | Who performs it? | Input | Output |
| --- | --- | --- | --- |
| Generate a key pair | Client | Chosen parameter set and fresh randomness | A public encapsulation key and a private decapsulation key |
| Encapsulate | Gateway | Client's encapsulation key and fresh randomness | A shared secret and a ciphertext |
| Decapsulate | Client | Client's decapsulation key and the received ciphertext | The matching shared secret for a valid encapsulation |

:::image type="content" source="../media/3-key-encapsulation-exchange.svg" alt-text="Diagram that shows the app sending a public key and the gateway returning a ciphertext. Both derive the same 32-byte secret.":::

The ML-KEM **ciphertext** lets the private key holder recover the secret. It isn't the secret itself or an encrypted survey report. Lynette hasn't sent report S-104 yet.

In X25519, both peers send public shares. In ML-KEM, the return message is a ciphertext. In both cases, each side ends up with a local secret. Neither operation alone tells Lynette who controls the other endpoint.

:::image type="content" source="../media/3-key-establishment-comparison.svg" alt-text="Diagram that shows two public shares for X25519 versus a public key and ciphertext for ML-KEM. Neither authenticates the gateway.":::

## Demonstration: Compare the ML-KEM secrets

Follow the keys through this example. To run it, use a .NET 10 console application and a provider that supports ML-KEM.

The code selects the ML-KEM-768 parameter set with `MLKemAlgorithm.MLKem768`. The shared secret is **32 bytes**. The parameter-set name isn't a secret length or a security strength.

Both roles run in one process so you can compare their results. The gateway's `publicKey` object gets only the exported encapsulation key. Only `client` holds the decapsulation key.

```csharp
using System;
using System.Security.Cryptography;

if (!MLKem.IsSupported)
{
    Console.WriteLine("ML-KEM is unavailable on this platform.");
    return;
}

var algorithm = MLKemAlgorithm.MLKem768;
using var client = MLKem.GenerateKey(algorithm);
using var publicKey = MLKem.ImportEncapsulationKey(
    algorithm, client.ExportEncapsulationKey());

publicKey.Encapsulate(out byte[] ciphertext, out byte[] serverSecret);
byte[] clientSecret = [];
try
{
    clientSecret = client.Decapsulate(ciphertext);
    Console.WriteLine(CryptographicOperations.FixedTimeEquals(
        serverSecret, clientSecret));
}
finally
{
    CryptographicOperations.ZeroMemory(serverSecret);
    CryptographicOperations.ZeroMemory(clientSecret);
}
```

The client decapsulates the ciphertext, compares the two secrets in fixed time and clears both secret buffers in the `finally` block.

:::image type="content" source="../media/3-key-encapsulation-example.svg" alt-text="Diagram that shows the C# support check, key generation, encapsulation, decapsulation, secret comparison and cleanup.":::

On a supported platform, expect `True`. The comparison reveals only whether the two results match. The `using` declarations dispose of the key objects.

If the platform reports that ML-KEM is unavailable, the demonstration stops before generating a key. A successful run proves neither peer identity nor hybrid TLS support. It exercises ML-KEM alone.

## Understand implicit rejection

A ciphertext of the wrong length fails an input check. A ciphertext of the right length can still be invalid.

Suppose the client receives the expected number of bytes, but the ciphertext is invalid. ML-KEM returns a substitute secret instead of a validity error. That's **implicit rejection**. It keeps the sender from learning the result of that internal check directly.

The client now has a result, but it differs from the gateway's secret. TLS detects the mismatch when the client can't authenticate a protected handshake message. Lynette's app stops before it sends report S-104.

:::image type="content" source="../media/3-implicit-rejection.svg" alt-text="Diagram that shows how a length error stops decapsulation, while implicit rejection produces mismatched handshake keys.":::
