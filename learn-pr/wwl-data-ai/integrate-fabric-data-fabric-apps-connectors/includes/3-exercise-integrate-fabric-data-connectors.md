In this exercise, you connect a Fabric app to existing Fabric data. You create a sample warehouse and a semantic model, add a connector for each source with an explicit identity, and build and deploy a view for each connection.

In the lab, you:

- Create a sample warehouse and a semantic model with a DAX measure.
- Search for, add, inspect, and invoke connectors from the Rayfin CLI.
- Define a typed entity connector for a warehouse table and wire both connectors into the client.
- Build and deploy an inventory view and a sales view.
- Optionally predict what a new app recipient sees under each identity mode.

You need a Fabric workspace on a trial or paid capacity where Fabric Apps is enabled and you have the Contributor or Admin role. An administrator must enable the **Semantic Model Execute Queries REST API** tenant setting, and your account needs Read and Build permissions on the semantic model, which you get on the model that you create. You also need Node.js 24 installed locally.

This exercise takes approximately 38 minutes to complete. The optional challenge isn't included in that estimate. The lab is self-contained: it creates everything that it needs and removes it when you finish.

> [!div class="nextstepaction"]
> [Launch the exercise](https://microsoftlearning.github.io/mslearn-fabric-apps/Instructions/Labs/05-integrate-fabric-data-connectors.html)
