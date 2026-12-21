In the previous unit, you explored how to structure GitHub Actions policies and templates at both the enterprise and organizational levels. In this unit, you'll dive deeper into how to manage and maintain reusable components—like workflows, custom actions, and automation scripts—across multiple repositories.

## Managing and leveraging reusable components in GitHub Actions

Reusable components in GitHub Actions refer to **workflows, actions, and scripts** that are used across multiple repositories to streamline development and automation. They help standardize CI/CD pipelines, improve maintainability, and reduce redundant configuration efforts.

### Types of reusable components

1. Reusable Workflows
    - Defined once and referenced in multiple repositories.
    - Example: A standard build-and-deploy workflow for all projects in an enterprise.
2. Custom GitHub Actions
    - Created for repeated tasks (e.g., setting up dependencies, running security checks).
    - Example: A company-wide action for enforcing code linting.
3. Shared Scripts
    - Bash, PowerShell, or Python scripts used in workflows to automate tasks.
    - Example: A script to generate compliance reports for code repositories.

### Creating centralized repositories for reusable components

A well-structured repository for reusable workflows and actions ensures easy access and standardization. Consider creating the following:

| **Repository type**      | **Purpose**                                        | **Example naming convention** |
| ------------------------ | -------------------------------------------------- | ----------------------------- |
| **Actions Repository**   | Stores custom GitHub Actions used across projects. | `org-actions-repo`            |
| **Workflows Repository** | Contains reusable workflows for CI/CD automation.  | `org-reusable-workflows`      |
| **Scripts Repository**   | Maintains reusable scripts for automation.         | `org-scripts-library`         |

**Example structure for an actions repository:**

```
org-actions-repo/
│── setup-node/         # Custom GitHub Action for Node.js setup
│   ├── action.yml
│   ├── Dockerfile
│   ├── README.md
│── security-scan/      # Custom GitHub Action for security scanning
│   ├── action.yml
│   ├── scan.py
│   ├── README.md
│── LICENSE
│── README.md
```

### Naming conventions for files and folders

To ensure maintainability and ease of use, follow **consistent naming conventions**.

#### Repository naming

- Use **descriptive and consistent** names for repositories:
    - `org-actions-repo`
    - `org-reusable-workflows`
    - `my-random-actions`
- Prefer **hyphenated names** for clarity:
    - `ci-pipeline`
    - `CIPipeline`

#### Workflow and action naming

- Follow a structured format:
    
    - `[scope]-[purpose]`
    - Examples:
        - `ci-test.yml` → For Continuous Integration testing
        - `deploy-app.yml` → Deployment workflow
        - `build-container.yml` → Builds Docker containers
- Use **versioned directories** for long-term maintainability:
    
    ```
    reusable-workflows/
    ├── v1/
    │   ├── ci-test.yml
    │   ├── deploy-app.yml
    ├── v2/
    │   ├── ci-test.yml
    │   ├── deploy-app.yml
    ```

#### Action naming

- **Use PascalCase or kebab-case** for action names:
    
    - `Run-Linter`
    - `run-linter`
    - `Runlinter`
- **Provide clear descriptions in `action.yml`:**
    
    ```yaml
    name: "Run Linter"
    description: "A reusable action to run lint checks on JavaScript projects."
    ```

### Plans for ongoing maintenance of reusable components

#### 1. Versioning and dependency management

- **Tag releases** using GitHub releases (`v1.0.0`, `v2.0.0`).
- **Avoid using `latest` tags** in workflows to prevent unexpected breaking changes.
- **Use semantic versioning**:
    - **Patch Updates:** `v1.0.1` → Fixes bugs, minor updates.
    - **Minor Updates:** `v1.1.0` → New features, backward-compatible.
    - **Major Updates:** `v2.0.0` → Breaking changes.

**Referencing versions in workflows**

Instead of:

```yaml
uses: org-actions-repo/setup-node@latest
```

Use a specific version:

```yaml
uses: org-actions-repo/setup-node@v1.2.0
```

A version tag can still move to another commit. Use the workflow dependency lockfile approach described below to pin action code, or use a full-length commit SHA where lockfiles aren't available.

#### 2. Automating updates and maintenance

- Implement a **GitHub Action to automatically test workflows and actions** before merging.
- Use **Dependabot** to detect outdated dependencies in reusable actions.

#### 3. Documenting and providing usage guidelines

- Each repository should include:
    - **README.md** explaining:
        - Purpose of the component.
        - How to use it.
        - Example workflows.
    - **CHANGELOG.md** to track updates.
    - **CONTRIBUTING.md** outlining best practices for modifications.

#### 4. Security and access control
- Restrict write access to action repositories.
- Require code reviews and **GitHub CODEOWNERS** for managing changes.
- Use **GitHub Secret Scanning** to prevent hardcoding secrets in workflows.

#### 5. Monitoring and deprecation strategy
- **Set up GitHub Issues and Discussions** for feedback.
- **Deprecation plan**:
  - Notify users before removing older versions.
  - Offer migration guides for major changes.

## Pin action dependencies with a workflow lockfile

An action reference such as `uses: org-actions-repo/setup-node@v1.2.0` resolves a tag at run time. If someone moves that tag, the code your workflow runs can change without a change to your workflow file.

A workflow dependency lockfile records the exact commits that actions resolve to, including transitive dependencies: actions that other actions use. This makes dependency changes reviewable and helps prevent unexpected changes to the action code that runs.

> [!NOTE]
> The workflow dependency lockfile feature described here is available on GitHub Enterprise Cloud. Don't assume that these commands and enforcement policies are available on GitHub Enterprise Server.

### Understand what the lockfile covers

The generated file lives at `.github/workflows/actions.lock`. Its `workflows` section records the dependencies of each onboarded workflow. Its `dependencies` section records each reference's resolved commit and the source repository's numeric `owner_id` and `repo_id`. GitHub Actions checks the locked commit and repository identity at run time.

Every action used by an onboarded workflow needs a lockfile entry. The locked commit must remain reachable from its recorded branch or tag in the source repository. GitHub Actions rejects dependencies that fail these checks.

Lockfiles cover action calls at the step level, such as `jobs.<job_id>.steps[*].uses`. They don't pin calls to reusable workflows at `jobs.<job_id>.uses`. Pin those calls to full-length commit SHAs. A reusable workflow's action dependencies are covered by the lockfile in its source repository, not the caller's lockfile. Onboard shared workflow repositories as well as their callers.

A workflow lockfile doesn't pin runner images, secrets, input values, or packages installed by `run` steps. Keep using the appropriate package lockfiles and other security controls for those dependencies.

### Generate and review the lockfile

Use a repository where you have write access and authenticate the GitHub CLI before starting.

1. Review the action versions in the repository's workflows. Choose supported versions whose code you trust before locking them.

1. Install the GitHub CLI, then install the lockfile extension:

    ```bash
    gh extension install github/gh-actions-lock
    ```

1. From the repository root, generate the lockfile for one workflow:

    ```bash
    gh actions-lock .github/workflows/ci.yml
    ```

    Replace the path with your workflow's path. Run `gh actions-lock` without arguments to onboard all workflows under `.github/workflows/`.

1. Review the full diff before committing. The extension generates `actions.lock` and can rewrite workflow references from a partial version such as `v3` to a specific version such as `v3.1.0`. Never edit the lockfile by hand.

    Inspect changed commits as dependency code changes. Investigate unexpected changes to `owner_id` or `repo_id` before merging: the repository behind the name might no longer be the one you originally reviewed.

1. Check your enterprise, organization, and repository action allowlists. For onboarded workflows, allowed-action policies check locked commit SHAs rather than tags. A tag-specific allowlist entry might no longer match. Update the allowlist to permit the reviewed full-length SHA, or an appropriately scoped wildcard if your policy permits it.

1. Commit the workflow changes and lockfile together, then run the workflow to validate the result.

If a local action referenced with `uses: ./...` calls other actions, the extension can't inspect and lock those dependencies automatically. Review whether `gh actions-lock --migrate-local-actions` fits your workflow. It changes references to `$/...`, which runs the repository's action at the workflow's commit rather than from the checked-out workspace. Review that behavior change before accepting it.

### Keep lockfiles current and enforce adoption

- Regenerate the lockfile when you add workflows or change action dependencies.
- Enable Dependabot updates for the `github-actions` ecosystem. For onboarded workflows, Dependabot updates the matching lockfile entries in the same pull request as the action version change. It doesn't onboard new workflows automatically.
- Verify the lockfile before merging:

    ```bash
    gh actions-lock --verify
    ```

    Use verification as a required check. If it fails, fix the workflow references and regenerate the lockfile rather than editing it manually.

- Investigate moved-reference warnings and errors. After reviewing upstream changes, use `gh actions-lock --relock` when appropriate. Don't automatically accept rewritten upstream history or use `--accept-moved` in automation.
- Add the lockfile to `CODEOWNERS` and require code owner approval for dependency changes.
- Pilot the **Require lockfile** policy in **Evaluate** mode and review **Policy insights** before switching to **Active**. Active enforcement blocks targeted workflows that aren't onboarded, including workflows without action dependencies. Called reusable workflows also need coverage in their own repositories.

A lockfile satisfies the separate **Require actions to be pinned to a full-length commit SHA** policy for onboarded workflows. Full-SHA references alone don't satisfy **Require lockfile**. Roll out enforcement only after the targeted workflows and shared workflow repositories are ready.

Locking dependencies preserves the chosen action code; it doesn't prove that the code is safe. Continue reviewing dependency updates and testing workflows before merging.

## How to distribute actions for an enterprise

GitHub Actions enable **automation of workflows**, such as testing, deployment, and security scanning. In an enterprise, distributing actions efficiently allows multiple teams to **reuse common automation tasks** instead of reinventing the same workflows.

There are three main methods for distributing GitHub Actions within an enterprise:

1. **Publishing Actions in GitHub Marketplace** (for public distribution).
2. **Hosting Actions in Organization-Owned Repositories** (for internal enterprise distribution).
3. **Using GitHub Packages to Distribute Containerized Actions** (for more controlled distribution).

### Best practices for distributing actions in an enterprise

| **Best Practice**    | **Recommendation**                                                                  |
| -------------------- | ----------------------------------------------------------------------------------- |
| **Standardization**  | Maintain a **single repository** for reusable actions with **clear documentation**. |
| **Versioning**       | Use **semantic versioning** (`v1.0.0`, `v2.0.0`) and avoid `latest` for stability.  |
| **Security Reviews** | Require **code reviews and automated security scans** before publishing actions.    |
| **Access Control**   | Restrict **who can modify and use** internal actions via repository settings.       |
| **Regular Updates**  | Maintain **a changelog** and notify users of updates to prevent breaking changes.   |


### Comparison of distribution methods

| **Method**                                  | **Use Case**            | **Access Control**         | **Security Considerations**                |
| ------------------------------------------- | ----------------------- | -------------------------- | ------------------------------------------ |
| **GitHub Marketplace**                      | Public distribution     | No restrictions            | Publicly accessible, must be secure        |
| **Organization-Owned Repositories**         | Internal enterprise use | Teams and repository roles | Requires strict permission control         |
| **GitHub Packages (Containerized Actions)** | Secure internal use     | Authentication required    | Images must be protected against tampering |

Choosing the right method depends on **business requirements, security needs, and scalability considerations**. Enterprises should implement a **structured approach** to distributing GitHub Actions, ensuring **efficiency, security, and compliance** across their DevOps workflows.
