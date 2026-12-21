:::image type="complex" source="../media/git-hub-copilots-contractual-protections.png" alt-text="Screenshot of a futuristic, neon-colored depiction of GitHub Copilot represented as a stylized robotic helmet.":::
"Screenshot of a futuristic, neon-colored depiction of GitHub Copilot represented as a stylized robotic helmet. Copilot is portrayed alongside abstract graphics of orbs and atomic-like structures. The text of GitHub Copilot's contractual protections is in bold white at the bottom."
:::image-end:::

To help ensure that your organization remains compliant with legal requirements, you should understand how contractual protections and GitHub Copilot features can help safeguard your code and data.

## Contractual protections

To help ensure that your organization remains compliant with legal requirements, GitHub Copilot offers:

- **IP indemnity**: The GitHub Copilot Business and Enterprise plans include IP indemnity, which provides legal protection against intellectual property claims related to the use of Copilot suggestions. IP indemnity terms depend on your agreement. As of April 3, 2026, blocking suggestions that match public code is no longer required for coverage under the Microsoft Customer Copyright Commitment. For details, see [Customer Copyright Commitment required mitigations for GitHub Offerings](/azure/foundry/responsible-ai/openai/customer-copyright-commitment#required-mitigations-for-github-offerings) and [GitHub Generative AI Services Terms](https://github.com/customer-terms/github-generative-ai-services-terms).
- **Data Protection Agreement (DPA)**: GitHub offers a DPA that outlines the measures taken to protect your data and ensure compliance with data privacy regulations. These agreements provide transparency and assurance that your data is handled securely and responsibly.
- **GitHub Copilot Trust Center**: The GitHub Copilot Trust Center provides detailed information about how GitHub Copilot works, including security, privacy, compliance, and intellectual property safeguards. This resource helps organizations feel confident using GitHub Copilot while adhering to best practices and legal requirements.

## Filtering out matching public code

GitHub Copilot can help minimize potential code overlap by identifying and filtering out code suggestions that match publicly available code. This feature is essential for maintaining the originality and security of your codebase. It can reduce the risk of incorporating nonsecure or noncompliant code into your projects.

### Key distinctions

| Scope | Who can manage | What it controls | Notes |
|-------|----------------|----------------|-------|
| **Organization (Business/Enterprise plans)** | Admins | Public code filter for all members | Organization admins can block suggestions matching public code for all members. This policy is optional. |
| **Personal account on an individual plan (Free, Student, Pro, Pro+, or Max)** | Individual user | Toggle to Allow or Block suggestions matching public code | Users on an individual plan can manage this setting in their personal account under **Copilot → Features → Privacy**. |
| **Seat that an organization assigns (Copilot Business or Copilot Enterprise)** | Organization or enterprise administrators | Policy that allows or blocks suggestions matching public code | You inherit the organization or enterprise policy and can't override it in your personal settings. |

### Managing the organizational public code filter

For organizations on **Business or Enterprise plans**, admins can control whether Copilot blocks suggestions that match public code. This optional policy can help with compliance and code originality.

**Steps for organization admins:**

1. In the upper-right corner of GitHub, select your **profile picture**, and then select **Organizations**.
2. Next to the organization, select **Settings**.
3. In the sidebar, under **Code, planning, and automation**, select **Copilot**, and then select **Policies**.
4. Under **Duplicate Detection Filter**, find **Suggestions matching public code**.
5. Select **Allowed** or **Blocked**.


### Managing public code suggestions for personal users

If you have an individual Copilot plan (Free, Student, Pro, Pro+, or Max), you can control suggestions matching public code directly in your account.

**Steps for personal license holders:**

1. In the upper-right corner of GitHub, click your **profile picture**, then select **Settings**.
2. In the left sidebar, click **Copilot** under **Code, planning, and automation**.
3. Click **Features**, then scroll to the **Privacy** section.
4. Locate **Suggestions matching public code**, select the dropdown menu, and then select **Allow** or **Block**.
5. Your choice will immediately affect the suggestions Copilot provides in your personal environment.

Now let's explore managing content exclusion from an internal lens.
