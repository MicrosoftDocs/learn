[Microsoft Entra ID](/azure/active-directory/fundamentals/active-directory-whatis) is the Azure solution for identity and access management. Microsoft Entra ID is a multitenant, cloud-based directory, and identity management service. It combines core directory services, application access management, and identity protection into a single solution. Microsoft Entra ID can be used in cloud or hybrid environments. 

:::image type="content" source="../media/on-premises-identities.png" alt-text="Diagram that shows how Microsoft Entra Connect syncs Active Directory Domain Services and Microsoft Entra ID." border="false":::

<a name='things-to-know-about-azure-ad-identity-management'></a>

### Things to know about Microsoft Entra identity management

As you plan the identity and access management strategy for Tailwind Traders, consider these characteristics of Microsoft Entra ID:

- You can implement Microsoft Entra ID as a **cloud-only identity solution** for all your Tailwind Traders employee user accounts.

- The cloud-only identity solution provides both identity management and protection for your accounts, including role-based access control (RBAC), Conditional Access, and access reviews. Conditional Access and access reviews require appropriate licenses. You explore these features later in this module.

- Microsoft Entra ID also offers a **hybrid identity solution** for identity management in Tailwind Traders hybrid environments.

- In hybrid environments, Microsoft Entra ID [extends on-premises Active Directory](/azure/active-directory/hybrid/whatis-hybrid-identity) to the cloud.

- With Microsoft Entra Connect or Microsoft Entra Connect cloud sync, you can bring on-premises identities into Microsoft Entra ID. After the on-premises accounts are in Microsoft Entra ID, they'll get the benefits of easy management and identity protection. 

<a name='things-to-consider-when-using-azure-ad-identity-management'></a>

### Things to consider when using Microsoft Entra identity management

Tailwind Traders plans to use Microsoft Entra ID in its identity management solution. There are several considerations to review as you work on the configuration.

- **Consider benefits of centralized identity management**. (Microsoft recommended) Integrate your on-premises and cloud directories when you're working in a hybrid identity scenario. Integration enables your Tailwind Traders IT team to manage accounts from one location, whenever an account is created. Centralized integration also helps your users be more productive by providing a common identity for accessing both cloud and on-premises resources.

- **Consider using a single Microsoft Entra instance**. Use a single authoritative source and consistency to increase clarity and reduce security risks from human errors and configuration complexity. Designate a single Microsoft Entra directory as the authoritative source for Tailwind Traders corporate and organizational accounts.

- **Consider limiting account synchronization**. Explicitly exclude on-premises privileged administrative accounts from synchronization to Microsoft Entra ID. By default, Microsoft Entra Connect Sync filters out Active Directory objects with `isCriticalSystemObject=True`, but other users in privileged groups can still synchronize. Don't assume that privileged group membership automatically excludes an account. For more information, see [Configure filtering in Microsoft Entra Connect Sync](/entra/identity/hybrid/connect/how-to-connect-sync-configure-filtering).

- **Consider phishing-resistant authentication methods**. Microsoft recommends designing passwordless phishing-resistant credentials, like security keys and passkeys. These methods use origin-bound public-key cryptography and satisfy MFA in a single step.

- **Consider single sign-on (SSO)**. Enable SSO to reduce the need for multiple passwords. Multiple passwords increase the likelihood of users reusing passwords or using weak passwords. With SSO, users provide their primary work or school account for their domain-joined devices and company resources. Their application access can be automatically provisioned (or deprovisioned) based on their Tailwind Traders organization group memberships and their status as an employee. 

- **Consider overhead of managing separate identities**. Calculate the overhead of not integrating the Tailwind Traders on-premises identity with their cloud identity. Separate identities can result in extra account management. This overhead increases the likelihood of mistakes and security breaches.

