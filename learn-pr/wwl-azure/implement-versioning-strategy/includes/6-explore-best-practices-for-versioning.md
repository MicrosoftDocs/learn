There are several **best practices** to effectively use versions, views, and promotion flow for your **versioning strategy**.

## Core versioning best practices

Here are a few suggestions:

### 1. Have a documented versioning strategy

**Have a documented versioning strategy.**

**Why this matters:**

- **Consistency:** Everyone follows the same versioning rules.
- **Predictability:** Consumers know what to expect from version changes.
- **Onboarding:** New team members understand the versioning approach.
- **Quality:** Reduces confusion and versioning mistakes.

**What to document:**

- **Versioning scheme:** Which scheme you use (SemVer, date-based, etc.).
- **Increment rules:** When to increment the major, minor, and patch versions.
- **Prerelease labels:** What the labels mean (alpha, beta, rc).
- **Promotion criteria:** What qualifies a package for each view.
- **Special cases:** How to handle hotfixes, backports, and deprecated features.

**Example documentation:**

```markdown
# Versioning Strategy

## Version Format

We use Semantic Versioning 2.0 (Major.Minor.Patch-label)

## Increment Rules

- Major: Breaking changes, removed APIs
- Minor: New features, backward compatible
- Patch: Bug fixes only

## Prerelease Labels

- alpha: Early development, unstable
- beta: Feature complete, testing in progress
- rc: Release candidate, final testing

## Promotion Workflow

1. All packages start in @Local
2. Promote to @Prerelease after unit tests pass
3. Promote to @Release after QA approval and security scan
```

### 2. Adopt SemVer 2.0 for your versioning scheme

**Adopt SemVer 2.0 for your versioning scheme.**

**Benefits of Semantic Versioning:**

- **Industry standard:** Widely understood and adopted.
- **Clear communication:** Version numbers communicate intent.
- **Tool support:** Package managers understand SemVer.
- **Dependency management:** Enables automated dependency resolution.

**SemVer format:**

```
Major.Minor.Patch-prerelease+buildmetadata

Examples:
1.0.0
1.2.3
2.0.0-beta.1
1.0.0+build.123
```

**SemVer rules:**

- **MAJOR:** Increment when you make incompatible API changes.
- **MINOR:** Increment when you add functionality in a backward-compatible manner.
- **PATCH:** Increment when you make backward-compatible bug fixes.
- **Prerelease:** Append a hyphen and a label for prereleases.
- **Build metadata:** Append a plus sign and metadata for build information.

### 3. Each repository should only reference one feed

**Each repository should only reference one feed.**

**Why a single feed per repository:**

- **Simplicity:** Easier to manage and configure.
- **Consistency:** All dependencies come from the same source.
- **Security:** A single point for security scanning and approval.
- **Performance:** Faster package resolution with a single feed.

**Implementation:**

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- NuGet.config - Single feed -->
<configuration>
  <packageSources>
    <clear />
    <add key="MyFeed" value="https://pkgs.dev.azure.com/MyOrg/_packaging/MyFeed/nuget/v3/index.json" />
  </packageSources>
</configuration>
```

**Exception - Upstream sources:**

Instead of referencing multiple feeds, use **upstream sources** to aggregate multiple package sources into one feed.

```
Your Feed → Upstream to npmjs.com
         → Upstream to NuGet.org

Your repository → References only "Your Feed"
```

### 4. On package creation, automatically publish packages back to the feed

**On package creation, automatically publish packages back to the feed.**

**Benefits of automated publishing:**

- **Consistency:** Every build creates a package.
- **Traceability:** Each commit has an associated package.
- **CI/CD:** Enables continuous delivery workflows.
- **Early testing:** Packages are available immediately for testing.

**Implementation in Azure Pipelines:**

```yaml
trigger:
  - main

pool:
  vmImage: "ubuntu-latest"

steps:
  # Build the package
  - script: dotnet pack --configuration Release --output $(Build.ArtifactStagingDirectory)
    displayName: "Build package"

  # Automatically publish to feed
  - task: NuGetAuthenticate@1

  - script: dotnet nuget push "$(Build.ArtifactStagingDirectory)/*.nupkg" --source "https://pkgs.dev.azure.com/MyOrg/_packaging/MyFeed/nuget/v3/index.json" --api-key az
    displayName: "Publish package to feed"
```

## Additional best practices

### Use views for quality gates

**Leverage views to indicate package quality:**

- **@Local:** Development and testing.
- **@Prerelease:** QA and beta testing.
- **@Release:** Production-ready packages.

**Promotion workflow:**

```yaml
# Automated promotion based on tests
- stage: Promote
  condition: succeeded()
  jobs:
    - job: PromotePackage
      steps:
        # The package version matches the build number
        - bash: |
            curl --fail-with-body -sS -X PATCH \
              -H "Authorization: Bearer $SYSTEM_ACCESSTOKEN" \
              -H "Content-Type: application/json" \
              -d '{"views":{"op":"add","path":"/views/-","value":"Release"}}' \
              "https://pkgs.dev.azure.com/MyOrg/_apis/packaging/feeds/MyFeed/nuget/packages/MyPackage/versions/$(Build.BuildNumber)?api-version=7.1"
          displayName: "Promote to Release"
          env:
            SYSTEM_ACCESSTOKEN: $(System.AccessToken)
```

### Never republish the same version

**Package immutability is critical:**

- **No overwrites:** Never publish the same version twice with different content.
- **Version increment:** Always increment the version for any change.
- **Trust:** Consumers trust that versions don't change.

**If you need to fix a broken package:**

```
Wrong: Republish 1.2.3 with fixes
Right: Publish 1.2.4 with fixes
```

### Use retention policies wisely

**Balance storage costs with retention needs:**

- **Promote important packages:** Promoted versions are exempt from retention policies, but feed owners can still delete them.
- **Clean up unpromoted packages:** Let retention policies remove versions that are only in @Local.
- **Keep release history:** Don't manually delete promoted versions that consumers might need.

**Feed retention settings:**

- **Maximum number of versions per package:** The number of versions to keep for each package.
- **Days to keep recently downloaded packages:** The period during which a downloaded version is kept.

### Version source code and packages together

**Tag source code with package versions:**

```bash
# Tag commit with version number
git tag v1.2.3
git push origin v1.2.3
```

**Benefits:**

- **Traceability:** Link a package to its source code.
- **Debugging:** Find the exact code that produced a package.
- **Reproducibility:** Rebuild a package from the tagged source.

### Include version in package metadata

**Comprehensive package metadata:**

```json
{
  "name": "my-package",
  "version": "1.2.3",
  "description": "Package description",
  "author": "Team Name",
  "repository": {
    "type": "git",
    "url": "https://github.com/org/repo.git"
  },
  "releaseNotes": "Bug fixes and improvements"
}
```

### Test before promoting

**Always test before promotion:**

- **Unit tests:** Before promoting to @Prerelease.
- **Integration tests:** Before promoting to @Release.
- **Security scans:** Check for vulnerabilities.
- **Performance tests:** Ensure no performance degradation.

## Team adoption practices

**It's a good idea to adopt best practices yourself and share them with your development teams.**

### Integration with the definition of done

**These practices can be made part of the definition of done for work items related to publishing and consuming packages from feeds.**

**Example definition of done items:**

- Package version follows SemVer 2.0.
- Package published to the feed automatically.
- Source code tagged with the version number.
- Unit tests pass before promoting to @Prerelease.
- Integration tests pass before promoting to @Release.
- Release notes included in package metadata.
- Security scan completed with no high/critical issues.
- Package promoted to the appropriate view based on quality.

### Training and onboarding

**Share best practices with the team:**

- **Documentation:** Maintain a versioning guidelines document.
- **Training sessions:** Regular training on versioning practices.
- **Code reviews:** Review version increments during code reviews.
- **Templates:** Provide pipeline templates with best practices built in.

### Monitoring and enforcement

**Track compliance with best practices:**

- **Automated checks:** Build pipeline checks for versioning rules.
- **Reports:** Regular reports on versioning patterns.
- **Metrics:** Track version increment patterns, promotion velocity.
- **Audits:** Periodic audits of package versions and promotion records in pipeline logs.

## Versioning anti-patterns to avoid

**Don't do these:**

### Manual version management

- **Problem:** Inconsistent, error-prone.
- **Solution:** Automate versioning in the CI/CD pipeline.

### Skipping versions

- **Problem:** Creates gaps in version history.
- **Solution:** Increment sequentially for every change.

### Using dates as versions

- **Problem:** Doesn't communicate change scope.
- **Solution:** Use SemVer; dates can be in build metadata.

### Publishing without testing

- **Problem:** Broken packages reach consumers.
- **Solution:** Always test before publishing.

### No version strategy documentation

- **Problem:** Team confusion, inconsistent versions.
- **Solution:** Document and share the strategy.

## Version strategy checklist

**Before implementing a versioning strategy, confirm these items:**

- Documented versioning scheme (SemVer 2.0 recommended)
- Automated version generation in the build pipeline
- Single feed per repository configuration
- Automated package publishing to the feed
- View promotion workflow defined
- Retention policies configured
- Test gates before promotion
- Source code tagging with versions
- Team training completed
- Definition of done updated

See also [Best practices for using Azure Artifacts](/azure/devops/artifacts/concepts/best-practices).
