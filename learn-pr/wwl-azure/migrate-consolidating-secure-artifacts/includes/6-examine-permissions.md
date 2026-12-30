**Azure Artifacts** provides **granular permissions** that control what users can do with package feeds and their contents. Understanding these permissions is critical for implementing proper access control and security.

## Feed-level permissions

The feeds in Azure Artifacts require **permission** to the various features it offers. The list of **permissions** consists of increasing **privileged operations**.

### Permissions roles matrix

The list of privileges is as follows:

:::image type="content" source="../media/2-2-permissions-roles-matrix-a7c8db4f.png" alt-text="Screenshot of the permissions matrix showing which actions the Reader, Collaborator, Contributor, and Owner roles can perform.":::

**Permission categories:**

- **Read permissions:** List and restore packages.
- **Write permissions:** Push, unlist, and promote packages.
- **Administrative permissions:** Manage feed settings and permissions.
- **Upstream permissions:** Save packages from upstream sources.

### Assigning permissions

You can assign **users**, **teams**, and **groups** to a specific **role** for each permission, giving the permissions corresponding to that role.

**Requirements:**

You need to have the **Owner role** to do so.

**Best practices:**

- **Use teams:** Assign permissions to teams rather than individual users for easier management.
- **Microsoft Entra groups:** Leverage Microsoft Entra ID groups for organization-wide permission management.
- **Service principals:** Use service principals for automated systems and CI/CD pipelines.

### Feed users

Once an account has access to the feed from the permission to list and restore packages, it's considered a **Feed user**.

**Feed user definition:**

- **Minimum permission:** Any user with at least Reader role.
- **Access scope:** Can view and consume packages from the feed.
- **Visibility:** Shown in the feed permissions list.

The following example shows the **Permissions** tab in feed settings. The screenshot is from an older feed and shows customized or earlier role assignments, such as the Project Collection Build Service with the Contributor role. Current default role assignments differ, so check the **Permissions** tab of your own feed to see its actual assignments.

:::image type="content" source="../media/2-2-feed-permissions-d556816e.png" alt-text="Screenshot of the Permissions tab in feed settings listing users and groups together with their assigned roles.":::

## View-level permissions

Like permissions and roles for the feed itself, there are extra **permissions** for access to the individual **views**.

### Default views

**Feed users** can access the feed's views, whether the default views of **@Local**, **@Release**, **@Prerelease**, or newly created ones. You can also limit who can see a view.

**View types:**

- **@Local:** Contains all packages published directly to the feed and packages saved from upstream sources.
- **@Release:** Contains packages that have been promoted to the Release view, indicating they're production-ready.
- **@Prerelease:** Contains pre-release versions for testing and validation before promoting to Release.

**View access:**

- **Access:** Anyone with access to the feed can use its views.
- **View-specific visibility:** Set a view's visibility to **Specific people** in **Feed settings** > **Views** to control who can see it. Anyone who can access a view can download its packages, even without access to the feed. If you specify no people, the view uses the feed's permissions.
- **Promotion control:** Use roles to control who can promote packages between views.

### Custom views

**Creating custom views:**

- **Purpose-specific:** Create views for different stages (development, staging, production).
- **Naming conventions:** Use descriptive names like @Development, @QA, @Production.
- **Promotion workflow:** Define promotion paths between views.

## Feed visibility

When creating a feed, you can choose whether the feed is **visible** to people in your Azure DevOps organization or only specific people.

:::image type="content" source="../media/2-2-feed-visibility-653a1c98.png" alt-text="Screenshot of the feed visibility options: People in your organization, or Specific people.":::

### Visibility and scope options

**People in your organization:**

- **Description:** Members of your organization can view the packages in the feed.
- **Use case:** Internal shared libraries used across multiple projects.

**Specific people:**

- **Description:** Only people you give access to can view the feed.
- **Use case:** Sensitive or proprietary packages requiring strict access control.

**Scope:**

- **Description:** Independently of visibility, a feed is scoped to either a project or the organization.
- **Use case:** Choose project scope for project-specific packages, and organization scope for packages shared across projects.

## Granular permission operations

### List and restore packages

**Permission:** Reader role and above.

**Operations:**

- **List packages:** View available packages and their metadata.
- **Restore/install packages:** Download packages for use in projects.
- **View versions:** See all available versions of packages.
- **Read metadata:** Access package descriptions, dependencies, and release notes.

### Save packages from upstream

**Permission:** Collaborator role and above.

**Operations:**

- **Cache upstream packages:** Save packages from public registries to your feed.
- **Ensure availability:** Make packages available even if upstream source is unavailable.
- **Version pinning:** Lock specific versions from upstream sources.

### Push and unlist packages

**Permission:** Contributor role and above.

**Operations:**

- **Push packages:** Publish new packages or versions to the feed.
- **Unlist packages:** Hide specific versions from search results without deleting.
- **Promote packages:** Move packages between views (@Prerelease → @Release).
- **Deprecate packages:** Mark packages as deprecated.

### Delete packages

**Permission:** Owner role only.

**Operations:**

- **Delete versions:** Move package versions to the recycle bin, where they stay for 30 days before they're permanently removed.

**Best practice:**

**Unlisting** is preferred over deletion to maintain version history and prevent breaking builds that reference specific versions. Contributors can unlist or deprecate packages.

### Edit feed

**Permission:** Owner role only.

**Operations:**

- **Change feed settings:** Modify retention policies, upstream sources, and views.
- **Rename feed:** Change the feed name (affects package URLs).
- **Delete feed:** Delete the feed and its packages. A deleted feed can be restored for 30 days before it's permanently removed.
- **Configure retention:** Set how long to keep old package versions.

### Administer permissions

**Permission:** Owner role only.

**Operations:**

- **Add users/teams/groups:** Grant access to the feed.
- **Assign roles:** Set Reader, Collaborator, Contributor, or Owner roles.
- **Remove access:** Revoke permissions from users or groups.

## Permission best practices

### Principle of least privilege

**Start restrictive:**

- **Default to Reader:** Grant read-only access by default.
- **Elevate as needed:** Promote to higher roles only when justified.
- **Regular reviews:** Periodically audit and reduce unnecessary permissions.

### Separation of concerns

**Different feeds for different purposes:**

- **Development feed:** Contributors can push frequently.
- **Production feed:** Only automated pipelines can push after approvals.
- **Shared libraries feed:** Tightly controlled with limited contributors.

### Automated systems

**Service principals for CI/CD:**

- **Build pipelines:** Grant the Contributor role to the build service identity, or use a service principal with the Contributor role, to publish packages.
- **Deployment pipelines:** Use service principal with Reader role to consume packages.
- **Token management:** Prefer Microsoft Entra application identities, and rotate secrets, certificates, and Personal Access Tokens regularly.

### Groups and default assignments

**Leverage Azure DevOps groups:**

- **Groups:** Assign feed roles to Azure DevOps groups or Microsoft Entra groups rather than to individuals.
- **Administrators:** Project Collection Administrators and Azure Artifacts Administrators are automatically Owners.
- **Override when needed:** Review and adjust default role assignments for more restrictive access.

## Managing permissions

### In Azure DevOps portal

1.  **Navigate to feed:** Go to Artifacts and select your feed.
2.  **Feed settings:** Click the gear icon to access settings.
3.  **Permissions tab:** Select the Permissions section.
4.  **Add permissions:** Click "Add users/groups" and search for users, teams, or groups.
5.  **Select role:** Choose the appropriate role from the dropdown.
6.  **Save changes:** Confirm the permission assignment.

### Using REST API

**Programmatic management:**

Use the [Feed Management - Set Feed Permissions](/rest/api/azure/devops/artifacts/feed-management/set-feed-permissions) REST API for automated permission management in large organizations. Omit `{project}` for organization-scoped feeds.

```http
PATCH https://feeds.dev.azure.com/{organization}/{project}/_apis/packaging/Feeds/{feedId}/permissions?api-version=7.1
```

The `az artifacts` commands cover Universal Packages only. Manage feed permissions in the web portal or by using the REST API.

## Monitoring and auditing

### Permission changes

**Track modifications:**

- **Audit logs:** When auditing is enabled for your Microsoft Entra-backed organization, Azure DevOps logs feed permission changes, such as `Artifacts.Feed.Project.Modify.Permissions`.
- **Change notifications:** Configure alerts for permission modifications.
- **Compliance reports:** Generate reports for security audits.

### Access patterns

**Monitor usage:**

- **Package downloads:** Track which users download which packages.
- **Publish operations:** Monitor who publishes packages and when.
- **Failed access attempts:** Alert on unauthorized access attempts.

See also: [Secure and share packages using feed permissions](/azure/devops/artifacts/feeds/feed-permissions).
