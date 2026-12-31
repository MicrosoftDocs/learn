In this exercise, you scaffold the Adventure Works Cycles sales dashboard as a Fabric app with the Rayfin CLI, run it against a backend that runs in Fabric, and deploy it to Microsoft Fabric hosting. You then verify the deployment and compare the hosted app with your local development session.

In this exercise, you:

- Confirm that your tenant, workspace, and tools are ready for Fabric Apps.
- Scaffold a Universal App and identify its key files.
- Sign in with the Rayfin CLI and run the app with `rayfin dev`.
- Preview and publish the app with `rayfin up`, and verify the deployment with `rayfin up status`.
- Optionally change the frontend and redeploy it.

To complete this exercise, you need:

- A Microsoft Fabric tenant where a Fabric administrator enabled the **Fabric Apps** tenant setting. Without a tenant, you can start a Fabric trial, and an administrator must still enable the tenant setting.
- A Fabric workspace where you have the Contributor, Member, or Admin role, assigned to a Fabric trial or paid capacity in a region where Fabric Apps is available.
- Node.js 24 installed locally. The Rayfin CLI supports Node.js 20, 22, and 24, and the default project template needs 22.13 or later.

The exercise takes approximately **26** minutes, plus about 3 minutes for the optional challenge. The exercise is self-contained: it creates everything it needs, including the app, and it ends with clean-up steps that remove what you created. You don't need to complete other exercises or modules first.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/01-deploy-first-fabric-app.html)
