GitHub Copilot reviews don't have to wait until you open a pull request. In VS Code, Visual Studio, Xcode, or JetBrains IDEs, you can request Copilot to review changes before committing. This lets you address style violations, security gaps, or best-practice issues earlier—saving cycles in the review process. You can also configure Copilot to review all pull requests automatically, scaling this approach across repositories and teams.

### By the end of this unit, you'll be able to:

- Use Copilot reviews locally in VS Code, Visual Studio, Xcode, or JetBrains IDEs.
- Customize Copilot's review behavior with repository and path-specific instructions.
- Use Copilot reviews for early analysis in your IDE
- Configure automatic Copilot reviews for all pull requests.
- Combine Copilot with rulesets and status checks.
- Recognize the benefits of automation at scale.
 
### **Running Copilot reviews locally in your IDE**

To guide reviews, create a .github/copilot-instructions.md file with rules such as:

- "Focus on security and avoid unsafe string interpolation."
- "Ensure functions have docstrings explaining parameters and return types."

Copilot then applies these rules automatically to reviews to analyze larger diffs and provide context-rich insights that align with your repo's style.

**Use case:** A developer adds repetitive code in a TypeScript service. Copilot flags it and suggests extracting a helper function. Instead of waiting for peers to point it out, the developer fixes it before pushing the code-reducing review noise later.

## Creating path-specific custom instructions

You can use path-specific custom instructions to guide Copilot code review or Copilot in the cloud for specific files or folders. Here's how to set them up:

1. **Create the instructions directory**
   
   In the root of your repository, add a folder named `.github/instructions` if it doesn't already exist.

1. **Add instruction files**

   Inside that folder, create one or more files ending in `.instructions.md` (for example, `security.instructions.md`). The file name describes the purpose of the instructions.

1. **Define the paths to apply to**

   At the top of each file, add a frontmatter block with an applyTo keyword. Use glob syntax to target the files or directories where these instructions should apply.
   
    *Example - apply to Ruby models:*
    
    ```
    applyTo: "app/models/**/*.rb"
    ```

    *Example - apply to TypeScript files:*
    
    ```
    applyTo: "**/*.ts,**/*.tsx"
    ```
    
    To apply to all files in the repository, use:
    
    ```
    applyTo: "**"
    ```

1. **Write your custom guidance**

   Below the frontmatter, add your review guidance in plain language using Markdown. You can write it as a paragraph, on separate lines, or with blank lines for readability. Copilot will follow these instructions whenever it reviews or generates code for the matching paths.

## Use Copilot reviews for early analysis in your IDE

When you run Copilot reviews directly inside your IDE, such as Visual Studio Code, you get feedback on your changes before you commit them. In these local reviews, Copilot can apply your repository's custom instructions and surface suggestions before code ever reaches a pull request. This means you can spot style violations, security gaps, and best-practice issues earlier in the development cycle, saving time during formal reviews and reducing back-and-forth with teammates. Reviews in your IDE consume AI credits and give you analysis right where you write and test code, while still leaving final judgment and sign-off to the pull request review.

You've seen how Copilot helps locally. Now let's explore how to scale reviews across teams and repositories.

## Automating reviews and scaling with rulesets

Manual reviews don't scale well in fast-moving teams. GitHub allows you to configure rulesets so Copilot is automatically assigned to all PRs targeting protected branches. This ensures every change gets reviewed-even if human reviewers are delayed.

Pair Copilot reviews with status checks like tests or code scanning. This creates a pipeline where:

- Copilot reviews for style and readability.
- Code scanning flags vulnerabilities.
- Tests validate functionality.

Automatic reviews increase review volume. Organizations should budget AI credits and, for private repositories, GitHub Actions compute usage to match that volume. Track both types of usage to balance cost and coverage.

With automation, even small fixes or dependency updates are reviewed consistently, reducing the risk of unnoticed regressions.

Automation ensures reviews happen at scale. But what about implementing review comments? That's where Copilot shines as a coding partner.

## Automatic reviews for your account

This option is available on the Copilot Pro, Copilot Pro+, and Copilot Max plans, and with a Copilot Business or Copilot Enterprise license. It isn't available for managed user accounts.

When you turn this feature on in your personal Copilot settings, every PR you open will automatically be reviewed. This helps individual developers catch issues early across all their work.

Steps:

- In the upper-right corner of any GitHub page, select your profile picture, and then select **Copilot settings**. In the sidebar, under **Copilot**, select **Code review**.

  :::image type="content" source="../media/pull-request-copilot-automatic-review.png" alt-text="Screenshot of the Copilot code review settings, with the Automatic Copilot code review option highlighted." lightbox="../media/pull-request-copilot-automatic-review.png":::

- Under **Review automations**, turn on **Automatic Copilot code review**.

- Optionally, turn on **Review new pushes** to review each new push to a pull request that Copilot is already reviewing, or **Review draft pull requests** to review pull requests while they're still drafts.

- Optionally, under **Review effort**, choose a **Review effort level**. The default is **Balanced**.

From now on, Copilot will always be added to your pull requests.

## Automatic reviews for a repository

Sometimes you'll only want automatic reviews in certain repositories—like production services that require stricter quality control. Repository admins can enforce this by creating a branch ruleset.

Steps:

- In the repository, click Settings.

  :::image type="content" source="../media/repository-settings-navigation.png" alt-text="Screenshot of a GitHub repository navigation bar highlighting the Settings tab." lightbox="../media/repository-settings-navigation.png":::

- In the left sidebar, under **Code, planning, and automation**, select **Rulesets**, and then select **Rulesets**.

  :::image type="content" source="../media/repository-settings-rulesets.png" alt-text="Screenshot of the repository settings sidebar, with Rulesets highlighted under Code, planning, and automation." lightbox="../media/repository-settings-rulesets.png":::

- Click New ruleset, then choose New branch ruleset.

- Enter a name, set Enforcement status to Active, and select target branches (e.g., *default branch*).
 
- Under Branch rules, select **Automatically request Copilot code review**. Optionally, expand the additional settings, and then select **Review new pushes** or **Review draft pull requests**.

  :::image type="content" source="../media/repository-settings-pull-request-requirements.png" alt-text="Screenshot of the branch rule Automatically request Copilot code review in a ruleset, with its options." lightbox="../media/repository-settings-pull-request-requirements.png":::

- At the bottom, click Create.

Now every PR targeting the chosen branches will automatically include Copilot's review. Optionally, you can also enable “Require conversation resolution before merging” to encourage developers to read the feedback from Copilot.

## Automatic reviews across an organization

For larger teams, you can scale this approach across multiple repositories at once. Organization owners can create rulesets that apply to selected repositories, based on name patterns or inclusion/exclusion rules.

1. In the upper-right corner of GitHub, select your profile picture, and then select **Organizations**.

1. Choose the organization, then go to Settings.

1. In the sidebar, select Repository → Rulesets.

  :::image type="content" source="../media/organization-settings-rulesets.png" alt-text="Screenshot of the GitHub organization settings menu highlighting the Rulesets option under Repository." lightbox="../media/organization-settings-rulesets.png":::

1. Click New ruleset → New branch ruleset.

1. Provide a ruleset name and set Enforcement status to Active.

1. Add target repositories by specifying inclusion or exclusion patterns (e.g., *service to match all service repos).

1. Define target branches.

1. Under Branch rules, select **Automatically request Copilot code review**.

1. Save by clicking Create.

This ensures consistent standards and reduces review times across the whole organization.

## Let Copilot approve pull requests

Copilot approvals are off by default. Admins can enable them at the enterprise, organization, or repository level. After an admin enables approvals, Copilot can approve a pull request, and that approval counts toward the repository's required approvals. Repository admins can choose which file paths Copilot can approve.

To set up approvals, see [Configuring code review by GitHub Copilot](https://docs.github.com/en/copilot/how-tos/copilot-on-github/set-up-copilot/configure-code-review).