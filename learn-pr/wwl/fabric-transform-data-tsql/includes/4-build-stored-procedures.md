The view gives reports a shared query definition, but it doesn't refresh stored results. A stored procedure can write those results to a table and repeat the same processing for a selected period.

## What stored procedures provide

A stored procedure is a named block of T-SQL that you save in the warehouse and execute on demand. Stored procedures offer several capabilities that go beyond what views provide:

- **Write operations**: Stored procedures can contain `INSERT`, `UPDATE`, `DELETE`, and `CREATE TABLE` statements, so they can materialize transformation results into tables.
- **Parameters**: You can pass values into a stored procedure to make it flexible. For example, a procedure that refreshes monthly data can accept a year and month as parameters, letting you refresh a specific period without changing the code.
- **Multi-step logic**: A single procedure can contain multiple statements that run sequentially, letting you orchestrate complex transformations in a controlled order. You can delete old data, insert new data, and update metadata all within one procedure.
- **Error handling**: Stored procedures support `TRY...CATCH` blocks so you can roll back failed work and report the failure to the caller. If a procedure suppresses an error, downstream tasks might continue as though the load succeeded.

## Create a stored procedure

You create a stored procedure with the `CREATE PROCEDURE` statement. The following example stores sales totals by calendar month and category in `gold.monthly_sales`. It uses the original view's grain, without subcategory. The year and month parameters select the calendar period to replace:

```sql
CREATE PROCEDURE gold.usp_refresh_monthly_sales
    @year INT,
    @month INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        DELETE FROM gold.monthly_sales
        WHERE order_year = @year AND order_month = @month;

        INSERT INTO gold.monthly_sales
            (order_year, order_month, category, total_sales, order_count)
        SELECT
            YEAR(o.order_date),
            MONTH(o.order_date),
            p.category,
            SUM(o.amount),
            COUNT(*)
        FROM staging.orders AS o
        INNER JOIN staging.products AS p
            ON o.product_id = p.product_id
        WHERE YEAR(o.order_date) = @year
            AND MONTH(o.order_date) = @month
            AND o.status = 'Completed'
        GROUP BY YEAR(o.order_date), MONTH(o.order_date), p.category;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
```

The `EXEC` statement runs the procedure with the supplied parameter values. This call refreshes June 2024:

```sql
EXEC gold.usp_refresh_monthly_sales @year = 2024, @month = 6;
```

Each time you execute this procedure, it replaces the specified month's rows with freshly aggregated data. The transaction makes the delete and insert one unit of work: if the insert fails, rollback preserves the previously committed rows, and `THROW` reports the failure. Without that boundary, a failed insert can leave the month empty.

The example assumes the target table already exists with the columns listed in the `INSERT`, and the procedure runs without an enclosing transaction. A procedure that participates in a larger transaction needs a clear owner for commit and rollback, so this transaction boundary doesn't fit every calling context. The source data for the selected period must also be complete: an atomic replacement can still publish an incomplete result.

For stable source data, running the same period twice should produce the same totals without adding duplicate summary rows. Comparing those totals with the source and checking that other periods remain unchanged helps you assess whether the refresh affects only the intended data.

> [!TIP]
> A naming convention like `usp_` (user stored procedure) can distinguish custom procedures from system procedures and make transformation logic easier to identify in the Explorer pane.

## Choose a loading pattern

Data volume and refresh requirements help determine which loading pattern fits the task:

| Pattern | Description | When to use |
|---|---|---|
| **Full refresh** | Delete all rows and reload the entire table | Small tables or when source data changes unpredictably |
| **Incremental load** | Process only new or changed data since the last run | Large tables where most data doesn't change between refreshes |
| **Merge (upsert)** | Insert new rows and update existing ones in a single operation | Dimension tables that need to stay current with source changes |

The **full refresh** pattern is the simplest: delete everything and reload. It works well for small to medium tables where the cost of a complete reload is acceptable.

A full rebuild isn't suitable for a dimension with generated surrogate keys when existing fact rows reference those keys. Recreating the dimension rows can assign new keys and break those references. An update pattern needs to preserve the keys and history that existing facts depend on.

The **incremental load** pattern is more efficient when only a small portion of the source changes. It can use a source `modified_date` timestamp as a watermark to identify new or changed rows. Updating the saved watermark only after a successful load keeps a failed run's changes eligible for the next attempt.

The **merge** pattern uses a `MERGE` statement to handle inserts and updates together in a single atomic operation. It fits current-state updates when reports don't need earlier attribute values. Preserving historical versions requires additional logic, so the reporting requirement determines which pattern is appropriate.

## Run stored procedures from pipelines

You don't have to run stored procedures manually every time new data arrives. Data Factory pipelines in Fabric can call stored procedures as activities in an automated data flow. This approach lets you schedule stored procedure execution. For example, you can run a nightly refresh after new data lands in the staging tables, or trigger a cascade of procedures that refresh tables in dependency order.

> [!NOTE]
> A later module on data pipelines covers pipeline orchestration of stored procedures in more detail.

Stored procedures now make your writes repeatable and report failures explicitly. The remaining design decision is which fact and dimension records those writes create, and how they preserve the business meaning of a sale over time.

*If a scheduled refresh deletes a month's rows and then fails during insertion, what should remain visible to consumers and what should the calling pipeline report?*
