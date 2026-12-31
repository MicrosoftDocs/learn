In this exercise, you build the Adventure Works Cycles issue tracker as a Fabric app. You query data with the typed client, fix a silent truncation by using cursor pagination, summarize issues on the server, and manage photo attachments in a Storage folder.

In the exercise, you:

- Create an app, define the `Store` and `Issue` entities, and deploy them.
- Build an issue list with an explicit field selection, a filter, and ordering.
- Reproduce the 100-record truncation, fix it with pagination, and add a grouped status summary.
- Add Storage, and upload, show, and delete a photo under folder permissions.

## Prerequisites

- A Fabric workspace on a trial or paid capacity where you can create app items. Storage isn't available in Power BI Pro workspaces.
- Node.js, npm, and Visual Studio Code installed locally.
- The tenant setting **Users can access data stored in OneLake with apps external to Fabric** turned on. The setting is on by default for the organization.

This exercise takes approximately 31 minutes. It's self-contained: you create the app and all the data you need, and you delete them at the end. You don't need a project from another exercise or module.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/04-build-data-driven-features.html)
