Before a manager tests the overnight pay update, the desktop team checks the hierarchy in two places. At headquarters, confirm that the pilot root signed the issuing CA's certificate. At the shop, use a spare laptop to build the chain and retrieve both current CRLs. The root stays offline for the shop test.

On each CA, open `certsrv.msc`. Select the CA's **Properties > General > View Certificate** and open **Details**. On the issuing CA, also open **Certification Path**.

Read two fields separately. **Signature algorithm** shows how the issuer signed the certificate. **Public key** describes the key of the CA named in **Subject**. Here's what you should find in the payroll pilot:

| Artifact | Expected signature | What else to check |
| --- | --- | --- |
| Root certificate | ML-DSA-87 | The public key is also ML-DSA-87. The root signed its own certificate. |
| Issuing CA certificate | ML-DSA-87 | Its public key is ML-DSA-65. The certification path ends at the pilot root. |
| Issuing CA CRL | ML-DSA-65 | The CRL names the issuing CA as its issuer, not the root. |

The CA service publishes CRLs automatically at startup using the CA signing key. With a public copy of the issuing CA's CRL, inspect the issuer, signature algorithm, and next update time:

```cmd
certutil -dump issuing-ca.crl
```

A current CRL on the CA doesn't prove a shop laptop can retrieve it. From a pilot laptop on its usual network, build the issuing CA's chain to the pilot root. Retrieve both published CRLs. These checks establish certificate trust. Only a test with the payroll updater shows whether it accepts an ML-DSA-signed package.
