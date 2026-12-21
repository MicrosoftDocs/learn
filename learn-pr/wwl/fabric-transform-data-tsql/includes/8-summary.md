Answering a question such as "How much did we sell by product category last month?" requires more than access to source records. You need to combine, filter, and summarize those records according to the reporting requirements. T-SQL in a Fabric warehouse lets you define those transformations in one place and make the results available to reports and other analytical tools.

Queries let you establish the required grain and calculations, while views provide a shared query definition. Stored results can avoid repeated computation when reports can tolerate a refresh delay. Parameterized stored procedures make those writes repeatable, while transaction boundaries keep a failed replacement from leaving incomplete data.

Fact and dimension tables make the analytical structure explicit. Their keys and history policy determine whether a sale reflects today's customer attributes or the attributes at the event date. Checks for source uniqueness, missing join matches, rerun behavior, and reconciled totals help establish whether the data supports the intended analysis. A statement that runs successfully isn't enough to establish that it answers the right business question.

## Learn more

- [Query the warehouse in Microsoft Fabric](/fabric/data-warehouse/query-warehouse)
- [T-SQL surface area in Fabric Data Warehouse](/fabric/data-warehouse/tsql-surface-area)
- [Load fact and dimension tables in Fabric Warehouse](/fabric/data-warehouse/dimensional-modeling-load-tables)
- [Transactions in Fabric Data Warehouse](/fabric/data-warehouse/transactions)
