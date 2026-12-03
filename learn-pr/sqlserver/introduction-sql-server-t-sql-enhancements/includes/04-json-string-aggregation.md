SQL Server 2025 introduces aggregation functions for building JSON arrays and JSON objects. You can combine them with `STRING_AGG`, available since SQL Server 2017, to build delimited strings. These additions make it easier to generate structured output such as API responses, reports, or log exports directly from T-SQL queries. The new functions let you move data formatting into the database layer, reducing the need for complex client-side transformation.

## Overview of JSON and String Aggregation Functions

Let's look at these aggregation functions:

### JSON_ARRAYAGG  
Creates a JSON array from the values of an expression. Each row’s value becomes an element in the resulting JSON array. It simplifies generating arrays of values such as lists of IDs or names.

### JSON_OBJECTAGG  
Creates a JSON object from key-value pairs. The first argument defines the key, and the second defines the value. This value-pairing makes it easy to build JSON documents directly from query results.

### STRING_AGG  
`STRING_AGG` is an aggregate function that concatenates values from multiple rows into a single delimited string, using a specified separator while automatically skipping `NULL` values. It provides an efficient way to aggregate values such as names, tags, or lists within a `GROUP BY` query. `STRING_AGG` has been available since SQL Server 2017.

### String concatenation operator ||

SQL Server 2025 introduces the ANSI-standard `||` operator as an alternative to `+` for string concatenation. It provides more portable syntax and is often preferred when combining multiple columns into a single text output.

### UNISTR function

`UNISTR()` returns a Unicode string based on escape sequences, enabling you to insert characters by code point or escape notation. It’s useful when authoring scripts that include nonprintable or multilingual characters.

> [!NOTE]
> `JSON_OBJECT` constructs an object from specified properties. `JSON_OBJECTAGG` aggregates one key-value expression across rows. Perform separate aggregation stages in a subquery or common table expression rather than nesting aggregate functions.

## Example 1: Build JSON Arrays and Objects from Query Results

Imagine your database stores customer order data in two tables, `Sales.Customer` and `Sales.SalesOrderHeader`. The analytics team needs a JSON report summarizing each customer and their order IDs for integration with a web dashboard.

### Query: Use JSON_ARRAYAGG and JSON_OBJECTAGG

The following query retrieves each customer along with a JSON array of their order IDs, wrapped in a JSON object.

```sql
SELECT
    C.CustomerID,
    C.FirstName + ' ' + C.LastName AS CustomerName,
    JSON_OBJECT(
        'Customer' : C.CustomerID,
        'Orders'   : JSON_QUERY(JSON_ARRAYAGG(SOH.SalesOrderID ORDER BY SOH.SalesOrderID))
    ) AS CustomerSummary
FROM Sales.Customer AS C
JOIN Sales.SalesOrderHeader AS SOH
    ON C.CustomerID = SOH.CustomerID
GROUP BY C.CustomerID, C.FirstName, C.LastName;
```

### Results

| CustomerID | CustomerName | CustomerSummary |
|-------------|--------------|-----------------|
| 11001 | Jordan Patterson | {"Customer":11001,"Orders":[43722,43723,43724]} |
| 11002 | Alicia Tran | {"Customer":11002,"Orders":[43725,43726]} |
| 11003 | Marco Diaz | {"Customer":11003,"Orders":[43727]} |

In this example, `JSON_ARRAYAGG` collects ordered IDs for each customer, and the scalar `JSON_OBJECT` wraps the array in an object. `JSON_QUERY` preserves the array as JSON rather than an escaped string. To aggregate these customer objects into a keyed object, use a separate query stage:

```sql
WITH CustomerOrders AS
(
    SELECT CustomerID,
           JSON_ARRAYAGG(SalesOrderID ORDER BY SalesOrderID) AS Orders
    FROM Sales.SalesOrderHeader
    GROUP BY CustomerID
)
SELECT JSON_OBJECTAGG(CAST(CustomerID AS NVARCHAR(20)) : JSON_QUERY(Orders))
FROM CustomerOrders;
```

## Example 2: format text output using STRING_AGG

The marketing team needs a list of each customer’s purchased product names separated by commas for an email campaign. The `STRING_AGG` function can generate these results cleanly, omitting any NULL values.

### Query: Join Product Names with a Separator

The following query retrieves each customer along with a comma-separated list of products they purchased.

```sql
SELECT
    C.CustomerID,
    C.FirstName + ' ' + C.LastName AS CustomerName,
    STRING_AGG(P.Name, ', ') AS ProductsPurchased
FROM Sales.Customer AS C
JOIN Sales.SalesOrderHeader AS SOH
    ON C.CustomerID = SOH.CustomerID
JOIN Sales.SalesOrderDetail AS SOD
    ON SOH.SalesOrderID = SOD.SalesOrderID
JOIN Production.Product AS P
    ON SOD.ProductID = P.ProductID
GROUP BY C.CustomerID, C.FirstName, C.LastName;
```

### Results

| CustomerID | CustomerName | ProductsPurchased |
|-------------|--------------|-------------------|
| 11001 | Jordan Patterson | Touring-2000 Blue, 50, Mountain-100 Black, 44 |
| 11002 | Alicia Tran | Road-250 Yellow, 44, Mountain-200 Red, 48 |
| 11003 | Marco Diaz | Touring-3000 Blue, 62 |

Here, `STRING_AGG` joins product names with commas and ignores NULL entries automatically, avoiding manual `COALESCE`, or `ISNULL` logic.

## Example 3: Combine JSON and Delimited Text for API Output

You can also use these functions together to prepare structured data for an API response. The following query creates a JSON array of objects where each object contains a customer’s name and comma-delimited product list.

```sql
WITH CustomerProducts AS
(
    SELECT
        C.CustomerID,
        C.FirstName + ' ' + C.LastName AS CustomerName,
        STRING_AGG(P.Name, ', ') WITHIN GROUP (ORDER BY P.ProductID) AS Products
    FROM Sales.Customer AS C
    JOIN Sales.SalesOrderHeader AS SOH
        ON C.CustomerID = SOH.CustomerID
    JOIN Sales.SalesOrderDetail AS SOD
        ON SOH.SalesOrderID = SOD.SalesOrderID
    JOIN Production.Product AS P
        ON SOD.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.FirstName, C.LastName
)
SELECT JSON_ARRAYAGG(
    JSON_OBJECT('Customer' : CustomerName, 'Products' : Products)
    ORDER BY CustomerID
) AS ApiOutput
FROM CustomerProducts;
```

### Result Sample

```json
[
  {"Customer":"Jordan Patterson","Products":"Touring-2000 Blue, 50, Mountain-100 Black, 44"},
  {"Customer":"Alicia Tran","Products":"Road-250 Yellow, 44, Mountain-200 Red, 48"},
  {"Customer":"Marco Diaz","Products":"Touring-3000 Blue, 62"}
]
```

An application directly consumes this structure or exports it as a JSON document through tools like SQL Server Management Studio (SSMS) or the MSSQL extension for Visual Studio Code.

## Summary

SQL Server 2025 adds `JSON_ARRAYAGG` and `JSON_OBJECTAGG`, which complement the existing `STRING_AGG` function for building structured text and JSON output within T-SQL. These functions let you generate application-ready data from queries without external code. Whether you’re preparing JSON payloads, constructing reports, or formatting API responses, these aggregation features make SQL Server 2025 a more versatile platform for modern data applications.
