In this exercise, you add server-side functions to a new Fabric app for Adventure Works Cycles. You keep a carrier API key on the server, call the Fabric REST API as the app identity, and then diagnose a function that works locally but fails after deployment.

In the lab, you:

- Create a Fabric app, add Functions, and confirm that Functions deploy in your workspace.
- Register a function and run it locally.
- Store a secret and read it in a function without exposing it to the browser.
- Declare an audience and call the Fabric REST API from a function.
- Deploy the app and diagnose a failure that appears only after deployment.

To complete the lab, you need Node.js 24, Visual Studio Code, and Azure Functions Core Tools version 4 (or consent for the CLI to install it). You also need permission to create app items in a Fabric workspace on a trial or paid capacity, in a region and tenant where Functions are available. Functions aren't supported in Power BI Pro workspaces.

This lab takes approximately 41 minutes to complete. The lab is self-contained: it creates its own app and supplies a carrier simulation, so you don't need an existing project, a completed module, or a carrier account.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/06-add-server-side-functions.html)
