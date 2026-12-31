::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=c463f244-b27c-46a9-8288-1f38d6f1e14e]

::: zone-end

::: zone pivot="text"

Many apps need to reach services that sit outside the app's own data, and those calls often need a key or a token that must never reach the browser. A server-side function gives the app a trusted place to run that work. In a Fabric app, a function runs next to the data, keeps secrets on the server, and calls other services as the app identity.

The scenario is a shipment lookup tool at Adventure Works Cycles that keeps a carrier key on the server and lists accessible workspaces through the Fabric REST API. The module's lab creates a new app and supplies a carrier simulation, so you don't need an existing project or carrier account. The Fabric call uses permissions you grant deliberately, and its local and deployed identities determine which resources it can access.

In this module, you explore when logic belongs in a function and how to scaffold, run, and deploy one. You learn how secrets stay on the server, and how audiences and tokens let a function call Microsoft services as the app identity. A hands-on lab in your own Fabric tenant lets you check that Functions work in your region, store and use a secret, call the Fabric REST API, deploy, and diagnose a function that fails only after deployment.

By the end of this module, you can move sensitive or external work to server-side functions that call services as the app identity.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
