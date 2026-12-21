Here, we discuss security features that repository administrators can use to identify vulnerabilities, protect sensitive information, and automate security updates. These features help you detect risks in your dependencies and source code before they become larger problems.

## Detect and fix vulnerable dependencies

Most software projects rely on external packages and libraries. These dependencies improve productivity, but they can also introduce security vulnerabilities. A project might depend on dozens or hundreds of packages, including transitive dependencies that are brought in by other packages. Keeping track of their security status can therefore be challenging.

GitHub provides several features to help you understand your dependency network, identify known vulnerabilities, and automate updates.

### Repository dependency graphs

The dependency graph provides a view of the packages and libraries a repository depends on. GitHub builds this graph by analyzing supported dependency manifest and lock files. You can also submit dependency information using the dependency submission API.

The graph can include direct and transitive dependencies when the available manifest, lock file, or submitted dependency data provides that information. GitHub updates the graph when relevant changes are pushed to the repository.

For public repositories, the dependency graph is enabled by default. For private repositories, a repository administrator or organization owner can enable it, subject to the repository's plan and settings.

:::image type="content" source="../media/2-dependency-graph.png" alt-text="Screenshot of a GitHub dependency graph.":::

For supported ecosystems and more information about how GitHub identifies dependencies, see [About the dependency graph](https://docs.github.com/en/code-security/concepts/supply-chain-security/dependency-graph) and [How the dependency graph recognizes dependencies](https://docs.github.com/en/code-security/concepts/supply-chain-security/dependency-graph-data).

### Dependabot alerts

A dependency graph helps you understand which packages a project uses, but it doesn't by itself tell you whether those packages have known vulnerabilities. **Dependabot alerts** address this by notifying repository maintainers when GitHub identifies a dependency with a known security vulnerability.

Dependabot checks the repository's default branch and compares its dependencies with vulnerability information in the GitHub Advisory Database. It generates alerts when a new vulnerability is added to the database or when changes to the dependency graph introduce an affected dependency.

An alert includes information such as the affected dependency, the file where it was identified, the vulnerability's severity, and a fixed version when one is available. You can review and manage alerts from the repository's **Security and quality** tab.

:::image type="content" source="../media/2-dependency-alert.png" alt-text="Screenshot of Dependabot alerts for vulnerable dependencies.":::

Dependabot alerts identify known vulnerabilities; they don't guarantee that every vulnerable dependency or security issue will be detected. GitHub's database may not yet contain information about a newly discovered vulnerability, and alerts are limited to advisories reviewed by GitHub.

For more information, see [About Dependabot alerts](https://docs.github.com/en/code-security/concepts/supply-chain-security/dependabot-alerts) and [The GitHub Advisory Database](https://docs.github.com/en/code-security/concepts/vulnerability-reporting-and-management/github-advisory-database).

### Automated dependency updates with Dependabot

After Dependabot identifies a vulnerable dependency, a contributor can manually update the package and create a pull request for testing. GitHub can automate much of this process with **Dependabot security updates**.

When security updates are enabled, Dependabot creates pull requests to update dependencies affected by known vulnerabilities to a secure version, when an update is available. Contributors can review, test, and merge these pull requests through the normal repository workflow.

It is important to distinguish security updates from **Dependabot version updates**:

- **Dependabot security updates** respond to known vulnerabilities by opening pull requests for available security fixes.
- **Dependabot version updates** check for newer dependency versions according to a schedule configured in the repository's `.github/dependabot.yml` file. These updates help keep dependencies current, even when no security vulnerability has been reported.

You can configure both features to help maintain dependencies and reduce the effort required to keep them secure.

To learn more, see [Configuring Dependabot security updates](https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/secure-your-dependencies/configure-security-updates) and [Configuring Dependabot version updates](https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/secure-your-dependencies/configure-version-updates).

## Automated code scanning

Dependencies are only one source of security risk. Vulnerabilities can also originate in the application code itself. GitHub **code scanning** analyzes source code to identify potential security vulnerabilities and coding errors. It helps developers find, review, and remediate problems before they reach production.

GitHub supports code scanning through **CodeQL** and compatible third-party analysis tools. CodeQL treats code as data, allowing it to analyze program behavior and identify patterns associated with vulnerabilities. You can use GitHub's maintained query suites or customize analysis with your own CodeQL queries.

GitHub provides two ways to configure code scanning:

- **Default setup** automatically creates and maintains a CodeQL configuration based on the repository's code. It is the recommended starting point for eligible repositories and requires less configuration.
- **Advanced setup** gives you greater control over the analysis. You can configure your own GitHub Actions workflow, customize the queries and build process, and control when scans run. You can also use an external CI/CD system and upload compatible results to GitHub.

Code scanning is available for public repositories on GitHub.com and for eligible organization-owned repositories with GitHub Code Security enabled. GitHub Actions must also be enabled for the repository when using the documented setup workflows.

Repository owners, organization owners, security managers, and users with the appropriate administrative permissions can configure code scanning. To get started, open the repository's **Settings**, select **Advanced Security** under **Security and quality**, and configure **CodeQL analysis** using default or advanced setup.

:::image type="content" source="../media/security-overview.png" alt-text="Screenshot of the repository security and quality overview showing security features and alerts.":::

After code scanning runs, you can review detected issues in the repository's **Security and quality** tab. Depending on the finding and your repository's configuration, GitHub can also provide suggested fixes through **Copilot Autofix**.

For more information, see [About code scanning](https://docs.github.com/en/code-security/concepts/code-scanning/about-code-scanning), [About setup types for code scanning](https://docs.github.com/en/code-security/concepts/code-scanning/setup-types), and [Configuring default setup for code scanning](https://docs.github.com/en/code-security/how-tos/find-and-fix-code-vulnerabilities/configure-code-scanning/configure-code-scanning).

## Secret scanning

Source code and configuration files sometimes contain sensitive information, such as API keys, passwords, access tokens, and private keys. If these credentials are committed to a repository, someone who obtains them might use them to access systems or data without authorization.

GitHub **secret scanning** searches repositories for supported secret types and generates alerts when it detects exposed credentials. It scans the repository's Git history across branches, and GitHub periodically rescans repositories as support for additional secret types becomes available.

Secret scanning is available by default for public repositories at no cost. For organization-owned private and internal repositories, it is available with **GitHub Secret Protection** on GitHub Team and GitHub Enterprise Cloud. Availability for user-owned private repositories has separate plan and enterprise requirements.

When secret scanning detects a credential leak, GitHub can generate an alert in the repository's **Security and quality** tab. Repository maintainers should investigate the alert and rotate or revoke the exposed credential immediately. Removing the credential from the source code alone does not make it safe to continue using.

GitHub also participates in a secret scanning partner program. When it detects a supported partner secret, GitHub reports it directly to the relevant service provider so the provider can take action, such as revoking the credential. These partner reports are handled separately from the repository's secret scanning alerts.

### Prevent secret leaks with push protection

In addition to detecting secrets after they have been committed, GitHub provides **push protection** to help prevent supported secrets from reaching a repository.

When push protection is enabled for a repository, GitHub checks for supported secrets during a push. If it detects a potential secret, it blocks the push and explains what was detected. The contributor must remove the secret or follow the repository's configured bypass process before proceeding.

Repository-level push protection requires GitHub Secret Protection and must be enabled by an administrator or another authorized user. GitHub also provides user-level push protection for public repositories, which can block supported secrets from being pushed even when repository-level push protection is not enabled.

For more information, see [About secret scanning](https://docs.github.com/en/code-security/concepts/secret-security/secret-scanning), [Enabling secret scanning](https://docs.github.com/en/code-security/how-tos/secure-your-secrets/detect-secret-leaks/enable-secret-scanning), and [About push protection](https://docs.github.com/en/code-security/concepts/secret-security/push-protection).