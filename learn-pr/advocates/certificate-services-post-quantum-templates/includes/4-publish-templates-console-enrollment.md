On the privileged access workstation, the **Certificate Templates** MMC snap-in (`certtmpl.msc`) shows both template definitions in AD DS, even before you publish them on the pilot CA. On the release workstation, the publisher sees neither template in the enrollment wizard yet. After you publish both and set their permissions, the publisher should see only **PQC Code Signing**. The payroll server enrolls for **PQC Payroll TLS** using its computer account.

Publishing controls which templates the pilot CA offers. Permissions control who can enroll. Publish both copies without granting either account enrollment rights on the other template:

1. On the privileged access workstation, confirm the two copies are saved. The publisher has **Read** and **Enroll** on **PQC Code Signing**. The payroll server's computer account has those rights on **PQC Payroll TLS**. Neither account needs **Enroll** on the other's template.
1. On the pilot issuing CA, open `certsrv.msc`. Under **Certificate Templates**, select **New > Certificate Template to Issue**. Select **PQC Code Signing** and **PQC Payroll TLS**, then confirm both appear in the CA's **Certificate Templates** list.

Open the console that matches the request:

| Certificate | Where to enroll | Account that needs template permissions |
| --- | --- | --- |
| PQC Code Signing | Open `certmgr.msc` as the publisher on the release workstation (**Current User**). | Publisher's user account |
| PQC Payroll TLS | Open `certlm.msc` as a local administrator on the payroll server (**Local Computer**). | Payroll server's computer account |

In each console, go to **Personal > Certificates** and select **All Tasks > Request New Certificate**. Choose the matching pilot template and select **Enroll**. With the TLS template configured to use AD DS, the wizard shouldn't ask you to type a DNS name. Check the enrollment result. If the CA issues the certificate immediately, open it in that same store and confirm that Windows reports a matching private key.

If the request is pending, record the issuing CA and request ID and keep the private key on this host. A certificate manager with **Issue and Manage Certificates** permission on the CA reviews the request in `certsrv.msc` under **Pending Requests** and selects **All Tasks > Issue** only after approval. Template enrollment permissions don't grant that role.

After issuance, retrieve and accept the certificate on the original host. Replace `CAHOST\CAName` with the configuration string of the CA that received the request and replace the example request ID with the actual ID. Run the publisher commands as the original publisher and the server commands from an elevated prompt:

| Request | Retrieve after issuance | Accept after successful retrieval |
| --- | --- | --- |
| Publisher, on the release workstation (example request ID `47`) | `certreq -retrieve -config "CAHOST\CAName" 47 signer.cer` | `certreq -accept -user signer.cer` |
| Computer, on the payroll server (example request ID `48`) | `certreq -retrieve -AdminForceMachine -config "CAHOST\CAName" 48 payroll-tls.cer` | `certreq -accept -machine payroll-tls.cer` |

Run acceptance only after retrieval reports issuance and creates the certificate file. If the request remains pending, wait for a disposition. If it's denied or fails, investigate rather than bypassing policy or creating another key to retrieve the result.

:::image type="content" source="../media/4-console-certificate-enrollment.svg" alt-text="Diagram that shows the MMC enrollment wizard and the private-key check after the CA issues the certificate.":::

After acceptance, open the publisher's certificate in **Current User > Personal** or the server's certificate in **Local Computer > Personal**. Confirm that Windows reports a matching private key.
