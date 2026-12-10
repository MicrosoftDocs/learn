You manage certificates for Contoso Bakeries, where the first shift starts at 3 a.m. Each Thursday, shop managers use an in-house payroll app to approve hours for Friday's pay run. When the overnight rate changes, every shop needs a signed update to calculate the bakers' pay correctly.

![Diagram that shows Contoso Bakeries keeping its RSA payroll signing hierarchy and adding a separate ML-DSA hierarchy for pilot laptops.](../media/contoso-payroll-signature-hierarchies.svg)

Managers can test an ML-DSA-signed update on spare laptops. The laptops they use to approve hours still need RSA-signed releases. Renewing the production CA's certificate won't change its RSA key to ML-DSA. Give the pilot its own hierarchy instead.

In this example, the offline root uses ML-DSA-87 to sign the issuing CA's certificate. The issuing CA uses ML-DSA-65 to sign the payroll publisher's certificate. The publisher signs the app update with its own key.

The parameter sets are examples, not requirements for either tier. The `87` in ML-DSA-87 names the parameter set, not the key length. An ML-DSA-87 public key is 20,736 bits long.

![Diagram that shows two CAs signing certificates and the payroll publisher signing the app update with its own key.](../media/payroll-pilot-signatures.svg)
