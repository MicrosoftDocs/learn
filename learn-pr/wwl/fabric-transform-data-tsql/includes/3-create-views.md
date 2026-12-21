Your transformation query now produces the analytical result you need. Copying that query into several reports makes the logic harder to maintain. A view lets you define the query once and reference it by name, so reports can share the same transformation rules.

## What views provide

A view is a named `SELECT` statement stored as a database object. When you query a view, the warehouse runs the underlying query and returns the results. Views don't store data themselves, so they always reflect the current state of the source tables.

Views provide three key benefits:

- **Reusability**: A view lets multiple queries, reports, and semantic models reference one definition of the transformation logic. Changes to that definition apply wherever consumers query the view.
- **Abstraction**: A view hides complex joins and calculations behind a simple name. Consumers can query the view without repeating the logic or working directly with the underlying tables.
- **Security**: A view can expose selected columns or filtered rows with appropriate SQL permissions. It doesn't remove permissions that consumers already have on the underlying tables.

## Create views in a warehouse

You create a view with the `CREATE VIEW` statement. The following example uses the same order data and joins product attributes from `staging.products` to summarize completed sales by calendar month and category:

```sql
CREATE VIEW gold.vw_monthly_sales
AS
SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    p.category,
    SUM(o.amount) AS total_sales,
    COUNT(*) AS order_count
FROM staging.orders AS o
INNER JOIN staging.products AS p
    ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY YEAR(o.order_date), MONTH(o.order_date), p.category;
```

Consumers with permission to query the view can use `SELECT * FROM gold.vw_monthly_sales` instead of repeating the joins and calculations. If the business changes how it calculates `total_sales`, you can revise the view definition in one place. Queries against the view then use that definition.

The `ALTER VIEW` statement lets you modify an existing view. This example adds product subcategory to the grouping:

```sql
ALTER VIEW gold.vw_monthly_sales
AS
SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    p.category,
    p.subcategory,
    SUM(o.amount) AS total_sales,
    COUNT(*) AS order_count
FROM staging.orders AS o
INNER JOIN staging.products AS p
    ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY YEAR(o.order_date), MONTH(o.order_date), p.category, p.subcategory;
```

The result now contains one row per month, category, and subcategory rather than one row per month and category. This change can affect reports that expect one row per category. Sharing a definition reduces duplication, but changes to its columns or grain also affect the queries that depend on it.

> [!NOTE]
> Fabric warehouses support custom schemas. Schemas like `gold` or `reporting` can separate views for analytical consumption from staging and intermediate objects.

## Common view patterns

The pattern you choose for a view depends on the type of transformation it encapsulates:

| Pattern | Purpose | Example |
|---|---|---|
| **Transformation view** | Apply business rules and calculations | Convert currency, classify tiers, compute derived columns |
| **Aggregation view** | Summarize data at a specific grain | Monthly sales by region, daily order counts |
| **Denormalized view** | Flatten joins for reporting tools | Combine fact and dimension tables into a single wide result set |

You can also save a query as a view directly from the **Visual Query Editor** by selecting the **Save as view** button. This approach is useful when you want to persist a visual query for reuse without writing T-SQL.

## Choose between views and tables

Views and tables serve different purposes. The right choice depends on how the data is consumed and how frequently it changes.

| Factor | Views | Tables |
|---|---|---|
| **Data freshness** | Reflects source data when queried | Reflects the most recent load |
| **Performance** | Computes the underlying query | Reuses stored transformation results |
| **Storage cost** | No separate storage for query results | Consumes storage for the results |
| **Best for** | Simple to moderate aggregations, security filtering, abstraction | Performance-critical dashboards, large result sets, complex multi-step transforms |

If a transformation is straightforward and consumers need current source data, a view is a useful starting point. A table can avoid repeating expensive transformations for frequently queried reports, but it also needs a refresh process and an acceptable delay between loads. Query performance measurements help you assess that tradeoff: storing results doesn't guarantee every query is faster.

The view now provides one reusable definition, but it doesn't run the write operations needed to refresh a stored result. A stored procedure can make those operations repeatable.

*If a report can use yesterday's data but runs the same expensive transformation throughout the day, what evidence helps you choose between a view and a refreshed table?*
