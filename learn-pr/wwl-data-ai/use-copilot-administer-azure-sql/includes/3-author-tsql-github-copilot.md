
An alert says the Contoso application is timing out, and you suspect a blocking chain. You need the T-SQL that identifies which sessions are blocking others—including the wait type and the exact statement each one is stuck on—and you need it before the next deployment window closes. You've diagnosed this before, so somewhere in your scripts folder is a query that does most of the job. But finding it, then adapting it to capture the statement text, takes longer than you'd like under pressure. This is where GitHub Copilot earns its place in the query editor.

As a DBA on the Contoso platform team, most of that T-SQL work happens in two places: SQL Server Management Studio (SSMS) for administrative scripting against production, and Visual Studio Code with the MSSQL extension for code-first work that lives in source control. GitHub Copilot integrates with both, and the setup and capabilities differ in each.

## Set up GitHub Copilot for SQL Server tools

Install the tooling and sign in to a GitHub account with Copilot access. Available features, models, and usage limits depend on your plan and organizational policies.

### SQL Server Management Studio

Use SSMS 22 or later. Open Visual Studio Installer and add the [**AI Assistance** workload](/ssms/github-copilot/installation-state). Inline completions require SSMS 22.2 or later; Agent mode requires SSMS 22.7 or later.

The **AI Assistance** workload brings three Copilot capabilities into SSMS: inline ghost-text completions in the query editor, a chat window scoped to the database connected in the active tab, and slash commands like `/explain` and `/fix` that act on selected T-SQL. Each capability uses your active connection, so suggestions reference your real tables, columns, and indexes—not generic samples.

To unlock those capabilities, launch SSMS and, in the upper-right corner of the window, select the **GitHub Copilot badge** to sign in.

:::image type="content" source="../media/accounts.png" alt-text="Screenshot of the GitHub Copilot account sign-in card in SSMS, shown after selecting the Copilot badge in the upper-right corner of the window." lightbox="../media/accounts.png":::

With sign-in complete and inline suggestions turned on, SSMS is ready to draft T-SQL alongside you in the query editor.

### MSSQL extension for Visual Studio Code

[The MSSQL extension](/sql/tools/visual-studio-code-extensions/github-copilot/overview?azure-portal=true) integrates with GitHub Copilot for inline completions, schema-aware `@mssql` chat, and Agent mode tools. **Chat with this database** starts a conversation for a selected connection. Unlike SSMS, VS Code inline completions don't read the connected schema. Use `@mssql` or agent tools when the task needs database context.

Start by installing the **SQL Server (mssql)** extension from the Visual Studio Code Marketplace. Once that's done, open the **Extensions** view and install both the **GitHub Copilot** and **GitHub Copilot Chat** extensions. Then sign in by running **GitHub Copilot: Sign in** from the command palette, or by selecting the GitHub Copilot icon in the status bar. 

Finally, open the **Connections** view, connect to your Azure SQL Database, right-click the database, and select **Chat with this database** to start a schema-aware chat session with the `@mssql` chat participant.

### Understand schema awareness

Schema awareness behaves differently in each tool. In SSMS, code completions use the schema of the database connected in the active editor. In VS Code, inline completions don't see that schema; `@mssql` chat and MSSQL agent tools obtain connected context.

> [!NOTE]
> [Copilot Free in SSMS](/ssms/github-copilot/free-plan) provides limited chat access. Paid plans and organizational policies affect available features and limits. Check access for the specific surface rather than assuming that every feature requires a paid subscription or is included in every plan.

## Write DBA queries with inline completion

Inline completion is the fastest way to get a working query. You type a plain-English comment describing what you want, press **Enter**, and Copilot renders ghost text, a dimmed suggestion inline in the editor. Press **Tab** to accept. 

The examples that follow show SSMS, where completions reference the schema of the connected database. In the MSSQL extension for Visual Studio Code, use the `@mssql` chat participant to get the same schema awareness.

### Blocking investigation

Imagine a scenario where you receive an alert: the application team is reporting timeouts. You want to identify sessions that block others, along with the wait type and the exact statement each one blocks.

```sql
-- Find blocked requests, their blocking session IDs, current statements, and wait times

-- GitHub Copilot suggests:
SELECT
    r.session_id,
    r.blocking_session_id,
    r.wait_type,
    r.wait_time / 1000.0      AS wait_seconds,
    r.status,
    SUBSTRING(st.text, (r.statement_start_offset / 2) + 1,
        ((CASE r.statement_end_offset
              WHEN -1 THEN DATALENGTH(st.text)
              ELSE r.statement_end_offset
          END - r.statement_start_offset) / 2) + 1) AS current_statement
FROM sys.dm_exec_requests     AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS st
WHERE r.blocking_session_id > 0
ORDER BY r.wait_time DESC;
```

You typed the comment; Copilot produced the full `sys.dm_exec_requests` and `sys.dm_exec_sql_text` join, including the statement-text extraction logic. The gray ghost text appeared; you pressed **Tab**.

### Missing index scan

Before a maintenance window, you want to surface the index recommendations the query optimizer has accumulated for the current database and rank them by estimated impact.

```sql
-- List top missing index recommendations for the current database, ordered by estimated impact

-- GitHub Copilot suggests:
SELECT TOP 20
    mid.statement                     AS table_name,
    mid.equality_columns,
    mid.inequality_columns,
    mid.included_columns,
    ROUND(migs.avg_total_user_cost * migs.avg_user_impact
          * (migs.user_seeks + migs.user_scans), 0) AS estimated_impact
FROM sys.dm_db_missing_index_groups        AS mig
JOIN sys.dm_db_missing_index_group_stats   AS migs ON mig.index_group_handle = migs.group_handle
JOIN sys.dm_db_missing_index_details       AS mid  ON mig.index_handle = mid.index_handle
WHERE mid.database_id = DB_ID()
ORDER BY estimated_impact DESC;
```

Review the three-DMV join carefully. The equality, inequality, and included-column lists belong to `sys.dm_db_missing_index_details`, not `sys.dm_db_missing_index_groups`. The database filter keeps the stated scope. Treat the estimated impact as a prioritization aid, not a guaranteed performance improvement.

## Generate procedures from natural-language comments

Copilot isn't limited to one-off queries. You can describe a stored procedure in a multi-line comment and let Copilot generate the full `CREATE OR ALTER PROCEDURE` block.

Before you read the result, predict two things: which DMV should Copilot use to measure fragmentation across every user table, and how should it keep tiny indexes from skewing the numbers? Compare your prediction to the generated procedure.

```sql
-- Create a stored procedure that checks index fragmentation for all user tables
-- in the current database, returning tables with fragmentation above a threshold
-- Parameters: @FragmentationThreshold FLOAT = 30.0

-- GitHub Copilot generates:
CREATE OR ALTER PROCEDURE dbo.usp_CheckIndexFragmentation
    @FragmentationThreshold FLOAT = 30.0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        OBJECT_SCHEMA_NAME(ips.object_id)   AS schema_name,
        OBJECT_NAME(ips.object_id)          AS table_name,
        i.name                              AS index_name,
        ips.avg_fragmentation_in_percent,
        ips.page_count
    FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS ips
    JOIN sys.indexes AS i ON ips.object_id = i.object_id
                          AND ips.index_id = i.index_id
    WHERE ips.avg_fragmentation_in_percent >= @FragmentationThreshold
      AND ips.page_count > 1000
      AND i.type_desc IN ('CLUSTERED', 'NONCLUSTERED')
    ORDER BY ips.avg_fragmentation_in_percent DESC;
END;
```

This draft uses `sys.dm_db_index_physical_stats` in `LIMITED` mode, filters small indexes by `page_count`, and selects clustered and nonclustered indexes. Validate permissions, cost, results, and parameter values in nonproduction before you commit it. Generated code isn't production-ready solely because it compiles.

## Optimize, explain, and fix T-SQL

Inline completion is great when you know what you want to write. But many DBA work isn't about writing new queries—it's about making sense of queries that already exist, figuring out why they're slow, or untangling a procedure someone else wrote years ago. That's where Copilot chat comes in.

You open chat differently depending on the tool. In SSMS, select the **GitHub Copilot badge** in the upper-right corner of the window to open the chat pane. In Visual Studio Code, open the Chat view and address the `@mssql` chat participant so your question runs against the connected database. From either surface, the pattern is the same: select the query you want to work with, then ask Copilot a question in plain English.

Three scenarios come up again and again.

### Optimize a slow query

Imagine a report that used to run in seconds now takes minutes. You select the query and ask Copilot, "Why is this query slow and how can I improve it?"

Copilot reads the T-SQL and walks you through what it sees. Depending on the query, the suggestions might include:

- Adding a covering index on a column that's filtered often.
- Rewriting a `LEFT JOIN` that the `WHERE` predicate quietly turns into an inner join.
- Applying `OPTION (RECOMPILE)` to address parameter sniffing on a procedure where the data distribution is uneven.

The evidence available to Copilot depends on its surface, selected context, and tools. A text-only prompt doesn't automatically include a runtime plan or workload statistics. However, [SSMS Agent mode](/ssms/github-copilot/agent-mode) can run diagnostic queries and read execution plans, subject to permissions and approvals.

In VS Code, [Query Store performance investigation](/sql/tools/visual-studio-code-extensions/github-copilot/query-optimizer-assistant#investigate-query-store-performance-preview) is in preview. The Query Performance Dashboard can open agent chat with a selected query and time range so tools retrieve statistics, waits, history, and plan summaries. Diagnostic reads and plan-forcing actions have different approval requirements. Review the evidence and confirm any write action before it changes the database.

:::image type="content" source="../media/vscode-copilot-inline-recommendation.png" alt-text="Screenshot of an inline GitHub Copilot review on a SELECT star FROM SalesLT.Customer query, with a code-review comment that explains the performance effect and a suggested change that replaces the star with explicit column names." lightbox="../media/vscode-copilot-inline-recommendation.png":::

### Explain an unfamiliar query

Sooner or later, you inherit a stored procedure someone else wrote: five joins, a `CROSS APPLY`, and a few nested subqueries, with no comments explaining what it does. Before you can safely change it, you have to work out what it returns and why.

Paste the query into chat and ask, "Explain this query in plain English." Copilot walks through each join, each subquery, and each `CROSS APPLY`, then describes what the result set represents. It's a fast way to get oriented—and a useful first draft of the documentation you wish had been there in the first place.

### Fix a runtime error

When a query or stored procedure fails, paste both the error message and the offending code into chat. For an error like `Conversion failed when converting the varchar value to data type int`, ask Copilot to identify likely conversions and suggest diagnostic steps. Check the actual column types and values. Adding `CAST` alone doesn't fix invalid source values and can introduce another conversion error.

The combination of error message and code matters. The error alone tells Copilot *what* went wrong; the code shows it *where*. Together, you get a targeted fix instead of a generic suggestion.

## Apply Copilot best practices for DBA work

Copilot quality scales with how precisely you describe your intent. The following practices consistently produce better results for DBA workloads.

| Practice | DBA example |
|---|---|
| **Write descriptive comments** | "Check redo queue size on all readable secondaries for the ContosoAG availability group" produces better results than "check AG". |
| **Use your real schema names** | When connected to your database, Copilot knows your actual table and column names. Reference them directly in comments. |
| **Break complex scripts into steps** | For a multi-phase maintenance script, write one comment per phase rather than one large block comment. |
| **Review every suggestion** | Always verify that suggested permissions are least-privilege. Copilot may suggest `db_owner` when `db_datareader` is sufficient. |
| **Iterate if the first suggestion misses** | Rephrase with scope: "for user databases only, excluding system databases" often sharpens DMV queries. |
| **Validate in non-production first** | Test any index creation or schema change that Copilot suggests in a nonproduction environment before you apply it to production. |

Copilot accelerates the authoring of DBA queries and procedures, but you own the review. The tool removes the friction of constructing complex DMV joins and `msdb` procedure calls, but your judgment about correctness, security, and impact doesn't change.

Copilot's usefulness extends beyond T-SQL. In the next unit, you use the same inline completion and chat capabilities to generate the Bicep templates, PowerShell scripts, and Azure CLI commands that form the other half of a DBA's daily work.
