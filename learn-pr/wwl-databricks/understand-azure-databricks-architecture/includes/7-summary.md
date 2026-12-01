::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=362c4079-4cfe-4106-a5a7-0bf5ef73f014]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Azure Databricks architecture separates workload execution, data governance, and storage choices. These distinctions help you choose components that meet your organization's requirements.

## How are workloads organized and governed?

The **account hierarchy** organizes workspaces and metastores. **Unity Catalog** governs data centrally across attached workspaces.

The **control plane** coordinates jobs and manages configurations. The **compute plane** processes data using serverless infrastructure or classic compute in your Azure subscription.

## How do the storage options differ?

**Default storage** provides Databricks-managed storage without separate cloud storage setup. Creating catalogs there requires a serverless workspace, and direct workspace access to those catalogs requires serverless compute.

**External locations** connect Unity Catalog to cloud storage paths through storage credentials. External tables and volumes leave the underlying file lifecycle under your team's or another system's control.

**Unity Catalog managed storage** lets you select data placement at the catalog or schema level. Unity Catalog manages the data lifecycle, including cleanup after retention, even when the files reside in your own cloud storage.

## Which requirements guide your choices?

Consider where compute must run, where data must reside, and who manages the files. Check the permissions, workspace bindings, and client access requirements for each choice.

::: zone-end
