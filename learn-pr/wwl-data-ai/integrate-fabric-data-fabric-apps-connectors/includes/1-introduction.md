::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=adb6f183-7d17-419f-aefe-6362d5a68fd6]

::: zone-end

::: zone pivot="text"

Most apps need data that an organization already governs. In Microsoft Fabric, that data lives in warehouses, lakehouses, SQL databases, and semantic models, each with its own permissions. A Fabric app reaches it through connectors, and the most important decision is which identity runs each query: the app, or the person using it.

The analysts at Adventure Works Cycles maintain a warehouse of inventory data and a semantic model of sales performance in Fabric. You build an app that shows shared inventory levels and per-manager sales figures. You must decide which data the app accesses as itself and which data each signed-in manager accesses under their own permissions, and then prove that both connections return data before building any screens.

In this module, you explore the connector types and the application and delegated identity modes. You learn how to find, add, inspect, and invoke a connector from the Rayfin CLI, how entity connectors give typed access to tabular sources, and how a semantic model connector runs DAX queries. You also learn which controls limit connector access and what sharing an app does and doesn't grant. Hands-on exercises in your own Fabric tenant let you add two connectors, build an inventory view and a sales view, deploy them, and reason about who can see what.

By the end of this module, you're able to bring existing Fabric data into an app and choose the identity that accesses it.

::: zone-end

> [!NOTE]
> We recognize that different people like to learn in different ways. You can choose to complete this module in video-based format or you can read the content as text and images. The text contains greater detail than the videos, so in some cases you might want to refer to it as supplemental material to the video presentation.
