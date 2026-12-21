In this unit, you'll learn how to monitor and manage billing for GitHub’s metered products, including GitHub Actions compute usage, storage, licenses, and advanced features like Copilot and GitHub Advanced Security (GHAS).

GitHub provides detailed billing and consumption reports to track the usage of **metered products**. These reports help administrators monitor costs, allocate resources efficiently, and ensure compliance with organizational policies.

## GitHub Actions compute usage

GitHub Actions is a CI/CD automation tool where workflows run on virtual machines. Runner time is measured in minutes, but each plan's included allowance is a dollar-based amount of GitHub Actions compute usage. Charges depend on the repository type and runner type.

### Tracking consumption
- Navigate to **Settings → Billing** in your GitHub organization or account.
- Under the **GitHub Actions** section, you can see the number of minutes used.
- Usage is broken down by repository, runner type (Linux, macOS, Windows), and remaining quota.

### Billing details
- **Public repositories:** Standard GitHub-hosted runners are free.
- **Monthly included compute:** GitHub Free and Free for organizations: **12 USD**; GitHub Pro and Team: **18 USD**; GitHub Enterprise Cloud: **300 USD**. Eligible private and internal repository usage draws from this dollar-based allowance.
- **Baseline runner rates:** Linux 2-core: **0.006 USD per minute**; Windows 2-core: **0.010 USD per minute**; macOS 3- or 4-core: **0.062 USD per minute**.

> [!NOTE]
> For details and rates for other runner types, see [GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions).

### Optimization strategies
- Use **self-hosted runners** for high-volume workflows to reduce costs.
- Optimize workflow scripts by caching dependencies and reducing redundant jobs.
- Limit workflows to **only trigger when necessary** (e.g., push to `main` branch only).

## Storage for GitHub Packages
GitHub Packages allows storing artifacts, container images, and dependencies. Storage is metered based on the volume of stored data and data transfer usage.

### Tracking consumption

- Navigate to **Settings → Billing → GitHub Packages** to view storage usage.
- Breakdown includes **storage (GB) and data transfer (GB)** used per repository.

### Billing details

- **Free Allocation:**
  - **Public repositories:** Free storage and bandwidth.  
  - **Private repositories:**
    - Storage up to 2GB  
    - Data transfer up to 1GB per month  

For details on storage limits and usage beyond the free allocation, see [GitHub’s pricing page](https://github.com/pricing).

### Optimization strategies
- Regularly **delete unused packages** or enable retention policies.
- Store frequently accessed images in a **centralized registry** to reduce duplication.
- Use **compressed formats** to reduce storage consumption.

## GitHub Enterprise (GHE) licenses
GitHub Enterprise provides advanced features for organizations, and the number of **active users** determines license consumption.

### Tracking consumption
- Go to **Enterprise Settings → Billing** to view **license usage reports**.
- Monitor active users vs. allocated licenses.

### Billing details
- **Pricing Model:**
    - Each user with access to private repositories consumes **one license**.
    - Organizations pay per user annually or monthly.
- **Inactive Users:**
    - If an admin **removes** a user, the license remains **assigned** for the billing period but can be reallocated.

### Optimization strategies
- Audit **inactive users** and revoke access to free up licenses.
- Use **SSO and SCIM provisioning** to automate user management.

## GitHub Advanced Security (GHAS) licenses
GitHub Advanced Security (GHAS) offers **code scanning, secret scanning, and dependency review** for enhanced security.

### Tracking consumption
- To view GitHub Advanced Security (GHAS) usage, on GitHub.com, select Enterprises from the side navigation, select your enterprise from the list, then navigate to Billing → Advanced Security.
- An active committer is anyone who has pushed at least one commit to a repository with GitHub Advanced Security (GHAS) enabled within the **last 90 days**, regardless of when the commit was originally authored.
- GHAS billing is based on the number of **unique active committers** per billing period.

### Billing details
- **Pricing Model:**
    - Charged per **unique committer** per month.
    - If a committer contributes to multiple repositories, they **only count once**.
- **Free Tier:** Not available (only for public repositories).

### Optimization strategies
- **Restrict GHAS** to repositories that **truly need advanced security**.
- Use **branch protections** to limit unnecessary scans on feature branches.

---

## GitHub Copilot
GitHub Copilot provides **AI-driven code completion** and suggestions, billed per user.

### Tracking consumption
- Admins can track **Copilot usage** under **Billing → Copilot** in organization settings.
- The report shows **active users** and monthly billing estimates.

### Billing details

- **Access Model:**
  - Available for individuals and businesses with different subscription options.
- **Free Access:**
  - Free for students and verified open-source maintainers.
  - Free for **select enterprise customers** (trial-based).

For current Copilot plans and subscription details, see [GitHub Copilot pricing](https://github.com/features/copilot#pricing).

### Optimization strategies

- Regularly **review and deactivate Copilot** for users who don’t need it.
- Encourage developers to **disable Copilot** in projects where AI-generated code is unnecessary.

## Large File Storage (LFS)

GitHub LFS is used for storing large binary files separately from Git repositories.

### Tracking consumption

- View LFS usage in **Billing → LFS Usage**.
- Report includes **storage (GB) and bandwidth usage (GB)**.

### Billing details

- **Free Tier:**
  - 1GB of storage per account per month
  - 1GB of bandwidth usage per month

For more information on Git Large File Storage (LFS) usage and limits, see [GitHub's LFS documentation](https://docs.github.com/en/github/managing-large-files/about-git-large-file-storage#about-storage-and-bandwidth-usage).

### Optimization strategies

- **Use external storage services** (e.g., AWS S3, Azure Blob Storage) for large files.
- **Delete unused large files** to optimize storage.
- **Enable Git LFS file pruning** to remove unreferenced objects.
