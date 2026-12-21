Before you transform warehouse data for analysis, you need to understand the source records and decide which changes the reports require. T-SQL queries let you inspect the data, perform transformations, and check the results.

## Query data in the warehouse

A Fabric warehouse provides a SQL endpoint that lets you connect to its data and run T-SQL queries. You can explore the source records before deciding how to transform them. These queries help you understand what each row represents, which columns connect related tables, and whether values need cleaning or conversion.

The **SQL query editor** lets you write and run T-SQL queries in the Fabric portal and inspect the results. You can access it through **New SQL query** in the warehouse ribbon. The editor supports IntelliSense, syntax highlighting, and multiple query tabs.

You can also connect to the warehouse's SQL endpoint from SQL Server Management Studio (SSMS) or Visual Studio Code with the MSSQL extension. These connections use the warehouse's **SQL connection string** and Microsoft Entra ID authentication. Specifying the warehouse as the target database ensures that queries run against the intended warehouse rather than the `master` database.

For visual exploration, the **Visual query editor** lets you drag tables from the **Explorer** onto a canvas and build queries without writing SQL. The **View query** option shows the generated T-SQL, so you can see how the visual operations translate into a query.

Once you understand the source records, you can decide which rows and columns the analytical results need. The SQL query editor provides a place to develop and test the filtering and shaping logic.

## Filter and shape data

The most common transformation patterns start with filtering rows and selecting columns. In a warehouse with staging data, you typically need to narrow down a dataset before performing further processing. Filtering removes irrelevant rows early, which improves both clarity and performance of downstream operations.

```sql
SELECT
    customer_id,
    order_date,
    amount
FROM staging.orders
WHERE order_date >= '2024-01-01'
    AND status = 'Completed';
```

Beyond simple filtering, you often need to reshape data by adding calculated columns. Expressions and conditional logic create new columns that encode business rules directly in the query:

```sql
SELECT
    order_id,
    quantity,
    unit_price,
    quantity * unit_price AS line_total,
    CASE
        WHEN quantity * unit_price > 1000 THEN 'High'
        ELSE 'Standard'
    END AS order_tier
FROM staging.orders;
```

Null values can require different treatment depending on what they mean in the source data. `ISNULL` replaces a null with a specified value, while `COALESCE` returns the first non-null value from a list of expressions:

```sql
SELECT
    ISNULL(discount, 0) AS discount,
    COALESCE(shipping_address, billing_address) AS address
FROM staging.orders;
```

Data type conversions are another common shaping task. Source data might arrive as strings that need to be converted to dates or numbers for proper sorting and aggregation:

```sql
SELECT
    CAST(order_date_text AS DATE) AS order_date,
    CONVERT(DECIMAL(10,2), amount_text) AS amount
FROM staging.raw_orders;
```

Conversions such as `CAST` fail when source text isn't a valid value of the target type. Queries that identify invalid dates and amounts can reveal records that would prevent a load from completing. Likewise, replacing a missing discount with zero applies a business rule: it's appropriate when a missing discount means no discount, but not when the value is unknown.

These patterns form the building blocks for more complex transformations. Each query shapes the data one step closer to its final analytical form.

## Combine data with joins and aggregations

Real-world transformations almost always require combining data from multiple tables. Source systems normalize data across many tables, but analytical consumers need a combined view. You can use joins to bring together related datasets, and aggregations to summarize the combined data into meaningful metrics.

A basic join combines columns from two tables based on a shared key:

```sql
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.segment
FROM staging.orders AS o
INNER JOIN staging.customers AS c
    ON o.customer_id = c.customer_id;
```

An inner join excludes orders whose customer key has no match, which can understate sales totals. Unmatched orders might need correction or an explicit unknown-customer treatment, depending on the reporting requirement. Duplicate customer matches cause the opposite problem: they multiply order rows and inflate totals. Comparing join matches helps you determine whether the result preserves the intended sales records.

You can combine `GROUP BY` with aggregate functions to summarize data by groups. The following query calculates completed order counts and sales totals by customer region and calendar year. Each row in `staging.orders` represents an order for one product, and `amount` holds `quantity * unit_price` before discounts. Each customer ID matches one row in `staging.customers`.

The row grain, meaning what one row represents, determines what you count and sum:

```sql
SELECT
    c.region,
    YEAR(o.order_date) AS order_year,
    COUNT(*) AS order_count,
    SUM(o.amount) AS total_sales
FROM staging.orders AS o
INNER JOIN staging.customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'Completed'
GROUP BY c.region, YEAR(o.order_date);
```

If the source contains order lines instead, `COUNT(*)` counts lines, not orders. Understanding the source grain helps you choose a calculation and metric name that describe the result accurately.

The `HAVING` clause filters aggregated results. Unlike `WHERE` (which filters individual rows before grouping), `HAVING` filters groups after aggregation. This distinction matters when you want to find groups that meet a threshold:

```sql
SELECT
    c.region,
    YEAR(o.order_date) AS order_year,
    SUM(o.amount) AS total_sales
FROM staging.orders AS o
INNER JOIN staging.customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'Completed'
GROUP BY c.region, YEAR(o.order_date)
HAVING SUM(o.amount) > 50000;
```

## Apply window functions

Window functions perform calculations across a set of rows related to the current row without collapsing the result set. Unlike `GROUP BY`, which produces one output row per group, window functions keep every row in the result and add calculated values alongside them. This feature makes them ideal for running totals, rankings, and comparisons with prior values.

```sql
SELECT
    customer_id,
    order_date,
    amount,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS order_sequence,
    SUM(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total,
    LAG(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS previous_order_amount
FROM staging.orders
WHERE status = 'Completed';
```

In this query, `ROW_NUMBER` assigns a sequential number within each customer's orders, which is useful for identifying the first or most recent order. `SUM ... OVER` computes a cumulative running total of sales amount per customer. `LAG` retrieves the previous order's amount within that customer's partition.

The example assumes `order_id` uniquely identifies an order. Adding it to the ordering makes results repeatable when two orders share a date. The explicit `ROWS` frame adds one ordered row at a time; it avoids treating all orders with the same date as one peer group in the running total. Ordering columns that identify a stable sequence make row-by-row calculations consistent across query runs.

Other useful window functions include `RANK` (which handles ties differently from `ROW_NUMBER`), `DENSE_RANK`, and `LEAD` (which looks forward instead of backward).

## Structure complex queries with CTEs

Common table expressions (CTEs) break a complex query into readable, named steps. Each CTE defines an intermediate result that the next step can reference.

```sql
WITH monthly_totals AS (
    SELECT
        YEAR(order_date) AS yr,
        MONTH(order_date) AS mo,
        SUM(amount) AS monthly_total
    FROM staging.orders
    WHERE status = 'Completed'
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT
    yr,
    mo,
    monthly_total,
    SUM(monthly_total) OVER (
        PARTITION BY yr
        ORDER BY mo
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS ytd_total
FROM monthly_totals;
```

First, the CTE aggregates orders into monthly totals and then the outer query calculates a year-to-date running total. `PARTITION BY yr` resets the total for each calendar year. For example, if December sales are 100 and the following January's sales are 20, January's YTD is 20, not 120. Without the year partition, the calculation carries the previous year's sales forward.

CTEs make your queries easier to debug and maintain, especially when a transformation involves multiple logical steps. You can chain multiple CTEs together by separating them with commas, building up the transformation layer by layer. This example uses calendar years; a fiscal-year total needs the corresponding fiscal-year and period definitions.

## Persist results with CREATE TABLE AS SELECT

You can use `CREATE TABLE AS SELECT` (CTAS) when you want to store a transformation query's results in a new table. CTAS creates the table and populates it in a single statement:

```sql
CREATE TABLE gold.regional_sales_summary
AS
SELECT
    c.region,
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    SUM(o.amount) AS total_sales,
    COUNT(DISTINCT o.customer_id) AS unique_customers
FROM staging.orders AS o
INNER JOIN staging.customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'Completed'
GROUP BY c.region, YEAR(o.order_date), MONTH(o.order_date);
```

CTAS creates a new table containing the query results. It doesn't refresh an existing table, so rerunning this statement with the same table name fails while that table exists. This makes CTAS useful for an initial stored result. For recurring processing, a stored procedure can accept parameters and apply changes to an existing table. A pipeline can call that procedure on a schedule.

Your query now defines how source records become analytical results. Comparing its row counts, totals, and date boundaries with the business requirement helps you judge whether the logic is ready to share as a reusable view.

*If a join increases your sales total, which key and row-grain checks help you decide whether the increase is valid?*
