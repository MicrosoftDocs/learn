::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=3860f269-4a13-4564-b6d2-520ee24cceb5]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

In a database, users have access to several capabilities aimed at safeguarding sensitive information. These security measures control access to or mask data for users and roles in the SQL database.

> [!IMPORTANT]
> Row-level security, object-level permissions, and dynamic data masking settings in the SQL database don't propagate to the mirrored data in OneLake. [Configure access separately](/fabric/database/sql/sql-analytics-endpoint#access-control-using-sql-security) for the SQL analytics endpoint and protect other access paths to the mirrored data. For details, see [Mirroring security limitations](/fabric/database/sql/mirroring-limitations#security-features).

## Understand security capabilities

Users who are often well-versed in the SQL engine and adept at using T-SQL, find databases in Microsoft Fabric easy to use.

This is because SQL Database in Microsoft Fabric is powered by the same SQL engine they're familiar with, enabling them to perform complex queries and data manipulations. The SQL engine’s wide range of security features further allows for sophisticated security mechanism at the database level.

### [**Workspace roles**](/fabric/fundamentals/roles-workspaces?azure-portal=true) 

Designed to provide different levels of access and control within the workspace. You can assign users to the various workspace roles such as **Admin**, **Member**, **Contributor**, and **Viewer**. These roles are crucial for maintaining the security and efficiency of SQL database operations within an organization.

### [**Item permissions**](/fabric/database/sql/share-sql-manage-permission?azure-portal=true) 

Individual databases can have item permissions assigned directly to them. The main intent behind assigning such permissions is to facilitate the sharing of the SQL database for downstream use. You can review permissions for a SQL database, its SQL analytics endpoint, or its default semantic model by navigating to the item in the workspace and selecting the **Manage permissions** quick action.

> [!NOTE]
> Granting item permissions has no impact on the security metadata inside the database.

### [**Data protection**](/fabric/database/sql/configure-sql-access-controls?azure-portal=true)  

You can use T-SQL to grant specific permissions to users for more precise control. SQL database supports a range of data protection features that enable administrators to shield sensitive data from unauthorized access. 

It includes object-level security for database objects, column-level security for table columns, row-level security for table rows using `WHERE` clause filters, and dynamic data masking to obscure sensitive data like email addresses.

You can manage database-level roles from Fabric portal by selecting **Security** and then choosing **Manage SQL security**.

:::image type="content" source="../media/3-manage-sql-security.png" alt-text="Screenshot from the Fabric portal of the button to open the SQL security options." lightbox="../media/3-manage-sql-security.png":::

::: zone-end
