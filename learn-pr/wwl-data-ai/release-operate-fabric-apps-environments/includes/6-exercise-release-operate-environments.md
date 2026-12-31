In this exercise, you release a starter Fabric app for Adventure Works Cycles through separate development and production workspaces. You then automate the release with a protected GitHub Actions workflow, and monitor and diagnose the app.

You:

- Create development and production workspaces, and deploy a starter app to both with the Rayfin CLI.
- Preview a production deployment and verify the active deployment target.
- Build a GitHub Actions workflow that signs in with a service principal and protects production.
- Review sharing, read App Metrics, and diagnose failures by layer.
- Make a release decision from evidence.

## Prerequisites

You need:

- A Microsoft Fabric account in a tenant where Fabric Apps is enabled, with access to a Fabric trial or paid capacity, permission to create workspaces, and permission to assign them to the capacity.
- A Fabric tenant setting that allows service principals to use Fabric APIs, and permission to register applications in Microsoft Entra ID.
- A GitHub account where you can create a repository.
- Node.js 24 with npm, Visual Studio Code, Git, and the Azure CLI.

The exercise takes approximately 28 minutes. It's self-contained: you don't need an app or resources from another exercise or module, and the exercise ends with instructions that remove everything it creates.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/08-release-operate-environments.html)
