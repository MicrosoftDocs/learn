::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=d5360ea8-cd91-4144-80b7-b5810c78946d]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The Adventure Works Cycles app needs two kinds of data: shared inventory levels from the warehouse and sales figures from the semantic model. Before you add anything to the project, you decide which connector fits each source and which identity runs each query.

## Connectors reach existing Fabric data

A Fabric app's own database holds data that the app defines. A connector gives the app typed access to data that already exists in Fabric, so you don't copy it. The source decides what each identity can see.

| Connector type | Source | Operations | Default identity |
|:---------------|:-------|:-----------|:-----------------|
| `fabric-sqlanalytics` | Lakehouse SQL analytics endpoint | read | application |
| `fabric-warehouse` | Warehouse | read, create, update, delete | application |
| `fabric-sqldatabase` | SQL database in Fabric | read, create, update, delete | application |
| `fabric-semanticmodel` | Semantic model | `executeQuery` | delegated only |

Connectors that expose tables, such as the warehouse and SQL database, generate entity configuration for typed queries. A semantic model connector exposes function-style operations that run DAX.

## Two identities

Each connector entry in `rayfin/rayfin.yml` has an `auth` block with a lowercase `type`, either `application` or `delegated`.

- **Application access** runs each call as the app identity. In current Fabric apps, that identity is the owner of the app item. Every user sees the same view of the data. Row-level policies keyed on `claims` no longer distinguish users, and any row-level security at the source is evaluated against the app owner.

- **Delegated access** runs each call as the signed-in user through an on-behalf-of token exchange. The user needs their own permission on the Fabric workspace and item, because Rayfin doesn't grant source access on their behalf. The caller's claims stay meaningful for policies on connector entities.

:::image type="content" source="../media/application-delegated-access.png" alt-text="Diagram contrasting app-owner permissions for shared warehouse data with each manager's permissions for delegated semantic model access." lightbox="../media/application-delegated-access.png":::

Semantic models support delegated access only. The warehouse, lakehouse endpoint, and SQL database support both, with `application` as the default.

Neither identity grants access by itself. Rayfin passes the identity through, and the source decides. For delegated calls, each user needs access to the Fabric workspace and item. For application calls, the app identity needs that access.

## Choose by what each user should see

Treat the identity choice as a data-governance decision, not a configuration detail.

| Question | If yes |
|:---------|:-------|
| Should every user see the same data, such as shared inventory levels? | Application access |
| Should each user see only what they're allowed to see at the source, such as their own sales figures? | Delegated access |
| Is the source a semantic model? | Delegated access, because it's the only option |

For Adventure Works, shared warehouse inventory fits application access. Sales figures that each manager can see under their own permissions fit delegated access on the semantic model. Don't choose application access for per-user access control. Enforce it in your app instead.

## Set the identity explicitly

`rayfin connector add` writes the type's default identity. In Rayfin 2.0, you choose the identity at add time with `--auth delegated` or `--auth application`:

```bash
npx rayfin connector add --type fabric-warehouse --workspace-id <id> --item-id <id> --name adventureworksconnectors --auth application
```

The CLI rejects an identity that the type doesn't allow before it writes anything. Even so, always check `auth.type` in `rayfin.yml` yourself. Re-adding an existing connector resets `auth.type` to the type's default unless you pass `--auth` again.

## Discovery permissions differ from runtime identity

Schema discovery during `connector add` runs under your developer identity, so you need SQL endpoint permissions on the source. Runtime queries then use the configured `auth.type`. For a semantic model, direct CLI invocation calls Power BI under your identity and needs Read and Build permissions on the model.

## Verify and query through connectors

`connector search` finds a source, `add` declares it in `rayfin/rayfin.yml`, and `inspect` and `invoke` prove access from the command line before you build a user interface. Those commands run under your developer identity, so they prove that you can reach the source. They don't prove what the deployed connector can do for each user.

Connectors don't run under `rayfin dev`, which reads the `connectors:` block but doesn't wire it. Test connector calls in a deployed app.

For tabular sources, `connector add` generates `schema.ts` and `metadata.json`, but you write one entity file for each table by using `metadata.json` as the source of truth for keys and column types. A typed query chain that uses `where`, `orderBy`, or `first` needs an explicit `select([...])`, or it throws `SELECTION_REQUIRED`.

A semantic model connector runs DAX through `executeQuery`. Check `result.status` before reading the table. A failed query returns an error with a category such as `api`, `query`, or `overflow`, and `resultSetRowCountLimit` bounds the response size.

## Limit what a connector can do

TypeScript types describe the shape of data and don't decide who can see it, so they aren't an authorization boundary. Combine these controls:

- **Limit operations.** Use `--operations read` when you add the connector, or edit the `operations` list. You can narrow the catalog defaults but not widen them.
- **Add entity roles.** Use `@authenticated`, `@anonymous`, or `@role` with actions that are a subset of the connector's `operations`.
- **Add row policies or field rules.** With delegated access, `claims` represents the real caller. With application access, `claims` doesn't distinguish users in the source query.
- **Choose the identity deliberately.** With application access, enforce per-user access through app and entity permissions. With delegated access, also verify each user's source access.

## Sharing an app doesn't share its data

App access and data access aren't the same. The sharing experience reviews the app's lineage to find the underlying Fabric items, and each connector's identity mode decides what it presents.

| Identity mode | What sharing presents | Who needs source access |
|:--------------|:----------------------|:------------------------|
| Application | Items accessed with application authentication aren't presented for per-user grants. | The app identity needs source permissions. Users don't need their own grants. |
| Delegated | Related items accessed on behalf of the signed-in user are presented for review. | Each user needs access and the permissions that the operation requires. |

Completing the share doesn't prove that every feature works. A recipient who lacks access to an unshared related item can open the app and still fail on features that depend on it. Direct access isn't scoped to one app, so removing a user's direct grant can remove access that another report or app relies on. For delegated access through a lakehouse SQL analytics endpoint, sharing the app grants permissions on the endpoint but not Read permission on the parent lakehouse.

## Practice in the lab

The lab in the next unit lets you add a warehouse connector and a semantic model connector with explicit identities, build and deploy both views, and test the sharing scenario.

::: zone-end
