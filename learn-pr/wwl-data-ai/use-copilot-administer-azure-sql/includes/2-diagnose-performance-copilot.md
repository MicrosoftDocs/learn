It's 2:00 AM. The on-call alert fires: CPU on the Contoso production database is pinned at 95% and the application team is reporting timeouts. You open the Azure portal, navigate to the database, and need to know *which* queries are driving the spike and *why*. Normally that means stitching together DMV queries, [Query Store](/sql/relational-databases/performance/monitoring-performance-by-using-the-query-store?azure-portal=true) reports, and wait-statistic snapshots before you even start forming a hypothesis.

Microsoft Copilot in Azure compresses that first investigation pass into a single natural-language question. When you open the Copilot pane from a database page in the Azure portal, the same Copilot you use elsewhere in the portal now understands the context of the database you have open, so questions and answers are scoped to that resource.

Behind the scenes, Copilot grounds its answers in your database context together with public documentation, dynamic management views (DMVs), catalog views, Query Store, and Azure supportability diagnostics. From those sources, it explains performance behavior, suggests index changes, and interprets query plans in natural language. For a full list of supported capabilities, see [Microsoft Copilot in Azure with Azure SQL Database](/azure/azure-sql/copilot/copilot-azure-sql-overview?azure-portal=true).

Copilot returns analysis and recommendations. You're the one who applies any change to the database, so you stay in control of every action.

> [!NOTE]
> This unit applies to **Azure SQL Database** only. The portal Copilot experience isn't available for Azure SQL Managed Instance or SQL Server. If you work with those engines, you can skip to the next unit and use GitHub Copilot in SSMS instead.

## Ask a performance question in natural language

Open the **Copilot** pane on the Azure SQL Database page in the Azure portal and type or select your question as you would ask a colleague.

:::image type="content" source="../media/copilot-pane-azure-portal.png" alt-text="Screenshot of the Microsoft Copilot in Azure pane open in the Azure portal, showing the chat interface where you type natural-language questions." lightbox="../media/copilot-pane-azure-portal.png":::

For example, you type: *"Why is CPU high on this database right now?"*

Copilot can use available diagnostic context to propose queries, explain symptoms, and suggest areas to investigate. The response depends on the available context and diagnostics; it isn't a guaranteed live ranking or a complete execution-plan analysis. Verify candidate queries, time ranges, and plan details in Query Store or SSMS.

Other questions you'd ask during a typical investigation:

- *"What queries are causing the most blocking right now?"*
- *"Show me the top five queries by CPU in the last hour."*
- *"Are there any missing index recommendations for this database?"*
- *"Why did query 1234 regress yesterday at 14:00 UTC?"*

Use the response as a starting hypothesis. Copy suggested diagnostic queries into SSMS, review them, and confirm their scope and permissions before execution.

## Combine database watcher with Copilot

[Database watcher (preview)](/azure/azure-sql/database-watcher-overview?azure-portal=true) collects time-series diagnostic data from Azure SQL databases and managed instances and stores it in Azure Data Explorer or a KQL database in Microsoft Fabric Real-Time Intelligence. Copilot in Azure SQL Database doesn't read from that store. Use the watcher dashboard to identify *when and where* a problem occurs, then investigate the affected database.

> [!NOTE]
> Database watcher remains a preview feature and has a documented retirement date of April 30, 2027. Review the [transition guidance](/azure/azure-sql/database-watcher-overview) when you plan monitoring investments. This workflow doesn't require removing an existing watcher before that date.

:::image type="content" source="../media/copilot-details.png" alt-text="Two-step workflow diagram. On the left, a database watcher dashboard shows a CPU line chart with a spike marked at 14:00 UTC. An arrow points right to a Copilot chat pane on an Azure SQL Database page, where a time-scoped question about top CPU queries returns a list of candidate queries sourced from Query Store." lightbox="../media/copilot-details.png":::

A typical workflow looks like this:

1. You notice a CPU spike in the watcher dashboard at 14:00 UTC yesterday.
2. You open the affected database in the Azure portal and ask Copilot a time-scoped question, for example: *"What were the top CPU-consuming queries on this database between 13:55 and 14:15 UTC yesterday, and did any of them have a plan change in that window?"*
3. Use Copilot's response to guide your investigation. Confirm the time range, query statistics, and any plan change in Query Store before forcing a plan or making another change.

> [!NOTE]
> Copilot in Azure SQL Database grounds its answers in your database context, public documentation, DMVs, catalog views, Query Store, and Azure supportability diagnostics. It doesn't access your application data or business logic, and it doesn't query the database watcher data store.

## Evaluate recommendations before applying them

Before you read the checklist, think back to the 2:00 AM scenario that opened this unit: Copilot just handed you a ranked list of CPU-heavy queries. What does Copilot *not* know about your database that could make its top recommendation risky to apply as-is? Hold that answer in mind—the following checks confirm whether you reached the same conclusions.

Every Copilot recommendation should pass your standard validation gate before you act on it. Work through these checks:

- **Does the suggested index already exist?** SQL Server may have an equivalent index under a different name. Query `sys.indexes` and `sys.index_columns` to confirm.
- **Is the missing index estimate realistic?** The missing index DMVs report estimated improvement, not guaranteed improvement. Verify the recommendation against your actual workload mix, not just the single query Copilot identified.
- **Does the T-SQL follow your naming and schema conventions?** Generated T-SQL can contain syntax or object-reference errors. Verify it against the actual schema as well as your team's naming and ownership conventions.
- **Does applying this require a maintenance window?** Online index operations have lower risk, but large index builds still consume I/O and temporary space. Check your capacity before you start.
- **Is the plan regression cause confirmed?** For plan regression scenarios, confirm the forced plan in a nonproduction environment before forcing it in production.

Copilot sees a snapshot in time. You know the historical pattern, including seasonal load, batch job schedules, and recent schema changes. Combine both perspectives before applying any changes.

In the next unit, you move from the portal into the query editor. GitHub Copilot in SSMS and VS Code continues the acceleration, this time on the T-SQL you write directly.
