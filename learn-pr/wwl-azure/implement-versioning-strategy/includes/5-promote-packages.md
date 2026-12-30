**Azure Artifacts** has the notion of **promoting packages** to views to indicate that a version is of a certain **quality level**.

By selectively promoting packages, you can plan when packages have a certain **quality** and are ready to be released to consumers and supported.

## Package promotion fundamentals

You can **promote packages** to one of the available views as the **quality indicator**.

**Promotion concept:**

- **Quality gates:** Views represent different quality levels.
- **Explicit action:** Promotion is an explicit decision.
- **No version change:** The package version remains the same.
- **Metadata change:** Only the view association changes.

### Default views for promotion

The **Release** and **Prerelease** views might be sufficient, but you can create more views, such as `alpha` and `beta`, when you want finer-grained quality levels.

**Common promotion workflows:**

```
@Local → @Prerelease → @Release
@Local → @Alpha → @Beta → @RC → @Release
```

## Package visibility rules

**Packages** will always show in the **Local view**, but only in a particular view after being promoted.

### View-based package listing

Depending on the **URL** used to connect to the feed, the available packages will be listed.

**Visibility matrix:**

| Package state                        | @Local | @Prerelease | @Release |
| ------------------------------------ | ------ | ----------- | -------- |
| Just published                       | Yes    | No          | No       |
| Promoted to Prerelease               | Yes    | Yes         | No       |
| Promoted to Prerelease, then Release | Yes    | Yes         | Yes      |

**Key principles:**

- **@Local always shows all:** Every package appears in @Local regardless of promotion.
- **Other views require promotion:** Packages must be explicitly promoted to appear in other views.
- **Cumulative visibility:** Promoting to @Release doesn't remove the package from @Prerelease.

## Upstream sources and views

**Upstream** sources will only be evaluated when using the **@Local view** of the feed.

### Upstream package workflow

After packages are downloaded and cached in the **@Local view**, you can promote them and then resolve them from other views.

**Upstream package lifecycle:**

1.  **Request package:** A consumer requests a package from the @Local view.
2.  **Upstream check:** Azure Artifacts checks upstream sources if the package isn't in the feed.
3.  **Download and cache:** The package is downloaded from upstream and cached in @Local.
4.  **Local only:** The package is now available in the @Local view.
5.  **Promotion:** The package can be promoted to the @Prerelease or @Release views.

**Example workflow:**

```
Developer requests lodash@4.17.21 from @Local view
↓
Azure Artifacts checks npmjs.com (upstream source)
↓
Package downloaded and cached in @Local view
↓
Package available in feed, can be promoted
↓
Promote to @Release for production use
```

**Important notes:**

- Upstream only with @Local: Other views don't trigger upstream source evaluation.
- Cache first: Once cached, a package is treated like any other feed package.
- Promotion control: Control which upstream packages are approved for production.

## Deciding when to promote

**It's up to you to decide how and when to promote packages to a specific view.**

### Promotion criteria

**Common promotion triggers:**

#### Promote to @Prerelease

- **Build success:** The package built successfully in the CI pipeline.
- **Unit tests passed:** All unit tests pass.
- **Code quality:** Code quality gates are met (coverage, static analysis).
- **Initial validation:** Basic smoke tests passed.

#### Promote to @Release

- **Integration tests:** Integration tests passed successfully.
- **QA approval:** The quality assurance team approves.
- **Security scan:** The security vulnerability scan passed.
- **Performance validated:** Performance tests meet requirements.
- **Documentation complete:** Release notes and documentation are finalized.

### Manual vs. automated promotion

**Manual promotion:**

- **Human judgment:** Requires a human decision.
- **Complex criteria:** When criteria are difficult to automate.
- **High-risk packages:** Critical packages requiring extra scrutiny.

**Automated promotion:**

- **Consistent criteria:** When criteria are clear and testable.
- **Frequent releases:** High-velocity development teams.
- **Lower-risk packages:** Internal libraries with good test coverage.

## Automating package promotion

You can **automate** promotion by calling the [Azure Artifacts REST API](/azure/devops/artifacts/feeds/views#promote-a-package-using-the-rest-api) from a script step in your pipeline. The pipeline identity needs the **Feed Publisher (Contributor)** role or higher on the feed.

### Using Azure Pipelines for promotion

The following example publishes a Universal Package to the feed and then promotes it to the Release view. In a real pipeline, run your tests between the two steps.

```yaml
variables:
  packageVersion: "1.0.0"

steps:
  # Publish the package to the feed (@Local view)
  - task: UniversalPackages@1
    inputs:
      command: "publish"
      feed: "MyFeed"
      packageName: "my-package"
      packageVersion: "$(packageVersion)"
      directory: "$(Build.ArtifactStagingDirectory)"
      packageDescription: "Package from build $(Build.BuildNumber)"

  # Promote to the Release view after tests
  - bash: |
      curl --fail-with-body -sS -X PATCH \
        -H "Authorization: Bearer $SYSTEM_ACCESSTOKEN" \
        -H "Content-Type: application/json" \
        -d '{"views":{"op":"add","path":"/views/-","value":"Release"}}' \
        "https://pkgs.dev.azure.com/MyOrg/_apis/packaging/feeds/MyFeed/upack/packages/my-package/versions/$(packageVersion)?api-version=7.1-preview.1"
    displayName: "Promote to Release"
    env:
      SYSTEM_ACCESSTOKEN: $(System.AccessToken)
```

### Multi-stage pipeline example

The following pipeline with promotion gates uses an organization-scoped feed. For a project-scoped feed, add the project name after the organization name in each feed URL.

```yaml
name: 1.0.$(Rev:r)

trigger:
  - main

stages:
  # Build and publish to Local
  - stage: Build
    jobs:
      - job: BuildPackage
        steps:
          - script: dotnet pack -o $(Build.ArtifactStagingDirectory) /p:PackageVersion=$(Build.BuildNumber)
            displayName: "Build package"

          - task: NuGetAuthenticate@1

          - script: dotnet nuget push "$(Build.ArtifactStagingDirectory)/*.nupkg" --source "https://pkgs.dev.azure.com/MyOrg/_packaging/MyFeed/nuget/v3/index.json" --api-key az
            displayName: "Publish package to feed"

  # Promote to Prerelease after unit tests
  - stage: PromoteToPrerelease
    dependsOn: Build
    jobs:
      - job: RunTests
        steps:
          - script: dotnet test
            displayName: "Run unit tests"

          - bash: |
              curl --fail-with-body -sS -X PATCH \
                -H "Authorization: Bearer $SYSTEM_ACCESSTOKEN" \
                -H "Content-Type: application/json" \
                -d '{"views":{"op":"add","path":"/views/-","value":"Prerelease"}}' \
                "https://pkgs.dev.azure.com/MyOrg/_apis/packaging/feeds/MyFeed/nuget/packages/MyPackage/versions/$(Build.BuildNumber)?api-version=7.1"
            displayName: "Promote to Prerelease"
            env:
              SYSTEM_ACCESSTOKEN: $(System.AccessToken)

  # Promote to Release after integration tests and approval
  - stage: PromoteToRelease
    dependsOn: PromoteToPrerelease
    jobs:
      - job: IntegrationTests
        steps:
          - script: dotnet test --filter Category=Integration
            displayName: "Run integration tests"

      - deployment: PromoteToRelease
        dependsOn: IntegrationTests
        environment: "Production-Approval"
        strategy:
          runOnce:
            deploy:
              steps:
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

## Manual promotion via web interface

**Promote packages through Azure DevOps portal:**

1.  **Navigate to Artifacts:** Go to Artifacts in Azure DevOps.
2.  **Select feed:** Choose the feed containing your package.
3.  **Find package:** Locate the package version to promote.
4.  **Package details:** Select the package to view details.
5.  **Promote button:** Select the "Promote" button.
6.  **Select view:** Choose the target view (@Prerelease or @Release).
7.  **Confirm:** Confirm the promotion.

## Promotion and retention policies

**Packages that have been promoted to a view won't be deleted based on the retention policies.**

Feed retention uses two settings: **Maximum number of versions per package** and **Days to keep recently downloaded packages**. A version is deleted only when the package reaches the version limit and that version hasn't been downloaded within the specified period.

### Retention protection

**Promotion provides retention protection:**

- **Unpromoted packages:** Subject to retention policies.
- **Promoted packages:** Exempt from retention policies.
- **Manual deletion:** Feed owners can still delete promoted packages.

**Retention policy behavior:**

| Package state        | Retention policy | Exempt |
| -------------------- | ---------------- | ------ |
| @Local only          | Applies          | No     |
| Promoted to any view | Doesn't apply    | Yes    |

**Example:**

```
Package version 1.0.0:
- Published to the feed (@Local)
- Promoted to @Release
- Retention cleanup runs: the version is kept because it's in a view
- Without promotion, the version could be deleted when it meets the retention criteria
```

### Configuring retention policies

**Set retention policies per feed:**

1.  **Feed settings:** Navigate to feed settings.
2.  **Feed details:** Select **Enable package retention**.
3.  **Configure:** Set the maximum number of versions per package and the days to keep recently downloaded packages.
4.  **Save:** Apply the policy.

**Best practices:**

- **Promote important packages:** Ensure important packages are promoted.
- **Regular cleanup:** Let retention policies clean up unpromoted packages.
- **Balance storage:** Balance between storage costs and retention needs.

## Promotion best practices

**Clear criteria:**

- **Document promotion criteria:** Define what qualifies a package for each view.
- **Consistent application:** Apply criteria consistently across all packages.
- **Team alignment:** Ensure the team understands promotion workflows.

**Automation:**

- **Automate when possible:** Automate promotion for clear criteria.
- **Manual gates for critical packages:** Use manual approval for production promotions.
- **Testing before promotion:** Always test before promoting.

**Communication:**

- **Release notes:** Include release notes when promoting to @Release.
- **Change logs:** Maintain a changelog of what changed in each version.
- **Notifications:** Notify consumers when packages are promoted to @Release.

**Rollback strategy:**

- **Keep previous versions:** Don't delete previous @Release versions.
- **Quick rollback:** Allow consumers to quickly revert to previous versions.
- **Version pinning:** Support consumers pinning to specific versions.

## Monitoring package promotions

**Track promotions:**

- **Pipeline logs:** Record each automated promotion in your pipeline run output.
- **Package details:** Check which views a package version currently belongs to.
- **Audit logs:** Use auditing for feed and view changes. It doesn't record package promotions.

**Metrics to track from data that your team records:**

- **Time to promote:** How long from @Local to @Release.
- **Promotion failures:** Packages that fail promotion criteria.
- **Rollback rate:** How often packages need to be rolled back.
- **Promotion velocity:** Number of promotions per time period.
