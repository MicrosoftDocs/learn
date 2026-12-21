With queries, views, and stored procedures in place, you're ready to implement the tables that hold your transformed data. Dimensional modeling organizes data into **fact tables** (measures and metrics) and **dimension tables** (descriptive attributes), creating a structure that's optimized for analytical queries and semantic models.

## Create dimension tables

Dimension tables hold the descriptive attributes that give context to your measures, such as customer names, product categories, and date hierarchies. A surrogate key identifies a dimension row independently of the source system's business key. Fact tables reference that key to identify the relevant dimension row.

Using surrogate keys provides several benefits. They're compact numeric values that join efficiently. They insulate the warehouse from source system key changes. They also support slowly changing dimension (SCD) patterns where the same business entity can have multiple historical records.

```sql
CREATE TABLE dim.customer (
    customer_key BIGINT IDENTITY NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    region VARCHAR(50),
    effective_date DATE,
    end_date DATE,
    is_current BIT
);
```

The `IDENTITY` column generates a surrogate key for each row automatically. In a Fabric warehouse, identity columns must use the **bigint** data type, and you can't specify a seed or increment because the system manages the values. Automatically generated values are unique, but they aren't necessarily sequential and gaps can occur. Explicit inserts with `IDENTITY_INSERT` require additional care to preserve uniqueness; this example lets the warehouse generate all keys.

The `effective_date`, `end_date`, and `is_current` columns support SCD Type 2 tracking, where you preserve historical versions of a record instead of overwriting changes. When a customer's attributes change, you set `end_date` and `is_current = 0` on the existing row, then insert a new row with the updated values.

> [!TIP]
> Fabric warehouse tables support a subset of T-SQL data types. Supported alternatives include `varchar` and `char` for `nvarchar` and `nchar`, and `datetime2` for `datetime`. Because Fabric warehouses don't support column `DEFAULT` constraints, the load logic needs to supply values like `is_current` explicitly.

> [!NOTE]
> Schemas can make each table's role easier to recognize. Common conventions include `dim` for dimension tables, `fact` for fact tables, and `staging` for raw source data.

## Create fact tables

Fact tables store the quantitative data: the numbers you aggregate in reports. Each row represents a business event (like a sale or a shipment) and contains foreign keys that reference dimension tables plus one or more numeric measures.

The fact grain defines what one row represents and determines which records the load creates. The examples continue to use one staging row per order for a single product. The fact table stores one row for each completed order. For orders with multiple products, an order-line grain can preserve each product's quantity and sales amount, but row counts then represent lines rather than orders.

```sql
CREATE TABLE fact.sales (
    sales_key BIGINT IDENTITY NOT NULL,
    date_key INT NOT NULL,
    customer_key BIGINT NOT NULL,
    product_key BIGINT NOT NULL,
    quantity INT,
    unit_price DECIMAL(10,2),
    sales_amount DECIMAL(12,2)
);
```

The `date_key`, `customer_key`, and `product_key` columns are foreign keys that point to the corresponding dimension tables. You can sum `quantity` and `sales_amount` across sales for the same currency. Summing `unit_price` doesn't calculate revenue because it ignores the quantity sold. Multiplying quantity by unit price for each sale produces amounts that you can sum.

> [!IMPORTANT]
> Fabric warehouses don't enforce key constraints at the engine level. You can declare relationships to document the model and help the query optimizer, but only with the `NOT ENFORCED` option (`PRIMARY KEY` and `UNIQUE` constraints also require `NONCLUSTERED`), and you add them with `ALTER TABLE` because you can't define them inline in `CREATE TABLE`. Because they're not enforced, your loading logic remains responsible for referential integrity between fact and dimension tables. This pattern is common in cloud data warehouses where the query engine optimizes joins without needing constraint enforcement.

```sql
ALTER TABLE dim.customer
ADD CONSTRAINT PK_dim_customer
    PRIMARY KEY NONCLUSTERED (customer_key) NOT ENFORCED;

ALTER TABLE fact.sales
ADD CONSTRAINT FK_sales_customer
    FOREIGN KEY (customer_key) REFERENCES dim.customer (customer_key) NOT ENFORCED;
```

## Load dimension tables

An `INSERT ... SELECT` statement can populate an empty dimension with records from staging data:

```sql
INSERT INTO dim.customer
    (customer_id, customer_name, segment, region, effective_date, is_current)
SELECT
    customer_id,
    customer_name,
    segment,
    region,
    CAST(GETDATE() AS DATE),
    1
FROM staging.customers;
```

This statement fits an initial load into an empty dimension. It assumes one staging row per customer; rerunning the insert adds duplicate customer records. Subsequent loads need to distinguish new customers from existing ones and handle changes according to the reporting requirements.

For ongoing updates, the approach depends on how you handle changes:

- **SCD Type 1 (overwrite)**: A `MERGE` statement can update existing rows in place. This approach is simpler but doesn't preserve history. It's appropriate when historical values aren't important for analysis, such as correcting a misspelled customer name.
- **SCD Type 2 (history)**: The load expires the current row by setting `is_current = 0` and an `end_date`, then inserts a new row with the updated values. This approach preserves earlier versions. It's important for trend analysis where you need to know what a customer's segment was at the time of a past transaction.

For Type 1 updates, you can encapsulate the merge in a stored procedure:

```sql
CREATE PROCEDURE staging.usp_merge_customers
AS
BEGIN
    MERGE dim.customer AS target
    USING staging.customers AS source
        ON target.customer_id = source.customer_id
            AND target.is_current = 1
    WHEN MATCHED THEN
        UPDATE SET
            target.customer_name = source.customer_name,
            target.segment = source.segment,
            target.region = source.region
    WHEN NOT MATCHED THEN
        INSERT (customer_id, customer_name, segment, region,
                effective_date, is_current)
        VALUES (source.customer_id, source.customer_name,
                source.segment, source.region,
                CAST(GETDATE() AS DATE), 1);
END;
```

The procedure overwrites the active row rather than creating a historical version. It assumes one source row per `customer_id` and at most one current target row per customer. Duplicate keys can make a merge fail or produce unintended matches, so key-uniqueness checks help establish whether the data meets those assumptions. A Type 2 process fits reporting requirements that depend on a customer's earlier segment or region.

## Load fact tables

Fact table loading joins staging data with dimension tables to look up the correct surrogate keys. This step translates natural business keys (like customer IDs from the source system) into the surrogate keys used in the dimensional model.

The following example assumes that `dim.date` and `dim.product` are already populated. Each calendar date matches one date row, and each product ID matches one product row. It loads only completed orders, using the same rule as the monthly sales query.

```sql
INSERT INTO fact.sales
    (date_key, customer_key, product_key, quantity, unit_price, sales_amount)
SELECT
    d.date_key,
    c.customer_key,
    p.product_key,
    s.quantity,
    s.unit_price,
    s.quantity * s.unit_price
FROM staging.orders AS s
INNER JOIN dim.date AS d
    ON CAST(s.order_date AS DATE) = d.calendar_date
INNER JOIN dim.customer AS c
    ON s.customer_id = c.customer_id
    AND c.is_current = 1
INNER JOIN dim.product AS p
    ON s.product_id = p.product_id
WHERE s.status = 'Completed';
```

The join to `dim.customer` selects the current version of each customer. That answers a current-state question, but it doesn't necessarily describe the customer at the time of the sale. For example, an order placed before a customer changes region links to the new region if you load it afterward with `is_current = 1`.

For as-of-event reporting, the relevant dimension row is the version whose effective interval contains the order date. One convention includes the effective date and excludes the end date, with a null end date representing the current version. Applying that convention consistently when expiring and inserting dimension rows prevents adjacent versions from both matching one event.

The following customer join supports that requirement:

```sql
INNER JOIN dim.customer AS c
    ON s.customer_id = c.customer_id
    AND s.order_date >= c.effective_date
    AND (s.order_date < c.end_date OR c.end_date IS NULL)
```

This lookup requires dimension history that covers the order dates. A dimension loaded only with today's attributes can't reconstruct earlier versions. Source-effective dates can identify when a business change occurred, while the load date records when the warehouse processed it. Those dates don't necessarily match.

Comparing staging and fact counts, quantities, and sales amounts helps reveal records that a load omits or duplicates. Inner joins omit sales with missing date, customer, or product matches; duplicate dimension matches multiply sales. Unmatched records can require correction, a temporary hold, or an explicitly defined unknown member. Silently dropping them understates the sales available for analysis. A rerun-safe load also needs a source-event business-key check or a controlled replacement range: the generated `sales_key` alone doesn't identify an already loaded source event.

## Use table clones for development and testing

When you're developing transformation logic, you don't want to risk corrupting production tables. Fabric supports **table clones**, which create a zero-copy reference to an existing table's data at a point in time. Clones let you test changes in isolation without copying the initial data. Later changes can require additional storage.

```sql
CREATE TABLE fact.sales_dev AS CLONE OF fact.sales;
```

The clone initially shares the same underlying data files as the source table. Changes to the clone don't affect the source, and later source changes don't appear in the clone. This example creates the clone within the same warehouse; cloning across warehouses or workspaces isn't supported. Comparing the clone's counts and totals with the expected results helps you assess the transformation without changing the source table.

Table clones are also useful for creating snapshots before running a risky transformation, giving you a rollback point if something goes wrong.

Your transformed tables now have an explicit grain, keys, and history policy. Those decisions let consumers interpret results consistently, while load checks establish whether the records match the intended source events.

*If a historical sales report changes after a customer moves region, which dimension-version choice should you inspect before changing the sales calculation?*
