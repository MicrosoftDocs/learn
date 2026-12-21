The sales team needs more than read-only access to the engineering tables. Related fact and dimension changes must succeed or fail together, and the team maintains them through T-SQL. A lakehouse SQL analytics endpoint can't perform those writes.

A warehouse is a relational analytical store that supports T-SQL table management, data modification, and transactions across multiple tables. **Choose it for the required SQL write workflow**, not simply because the data ends up in Power BI.

## Keep related sales updates together

Suppose the retail load updates product dimensions and related sales facts. If the dimension changes commit but the fact load fails, reports can combine different load states. An explicit transaction groups both writes into one unit: either both commit or neither does.

The warehouse's multi-table **ACID** guarantees address different risks in that load:

- **Atomicity:** Both sets of changes commit, or neither does; a partial load isn't accepted.
- **Consistency:** Changes stay within database-enforced rules, rather than leaving an invalid database state.
- **Isolation:** Concurrent transactions don't expose uncommitted changes to each other. Fabric uses snapshot isolation so each transaction reads a consistent view of committed data.
- **Durability:** Once committed, the changes persist.

Consistency doesn't mean every business rule is checked. Fabric warehouse doesn't enforce primary-key, foreign-key, or unique constraints. The load must validate those rules; the transaction ensures the accepted changes commit together.

The following diagram shows how validation and transactions work together to protect the sales reports. The load process checks keys and relationships, while a transaction keeps related fact and dimension changes together so analytical queries don't see a partially committed load. Accepting the data requires both responsibilities; the transaction doesn't enforce the keys.

:::image type="complex" source="../media/warehouse-transactions-whiteboard.png" alt-text="Diagram of warehouse load validation and coordinated table changes." lightbox="../media/warehouse-transactions-whiteboard.png":::
   A T-SQL load points to a warehouse containing a sales fact table and a product dimension table. A bracket groups their changes with the instruction to commit together or roll back. A separate clipboard represents key and relationship validation. The warehouse feeds analytical queries. A warning states that key constraints aren't enforced.
:::image-end:::

## Reuse prepared data without unnecessary copies

The engineering team already maintains curated lakehouse tables. Distinguish what the sales team needs to do with them before creating another copy:

| What the team needs | Appropriate approach | Responsibility introduced |
|---|---|---|
| Read or join existing curated data | Use a cross-database query through the lakehouse SQL analytics endpoint in the same workspace | Maintain source permissions; the query doesn't create a stored copy |
| Maintain its own fact and dimension tables through T-SQL | Load query results into warehouse-owned tables | Validate and maintain the materialized data and its load process |

The second approach supports the required write workflow, but adds data to maintain. Choose it because the team needs to own and update those tables, not merely because its analysts use SQL.

## Weigh the SQL write benefit against the alternatives

For this team, coordinated T-SQL updates justify the warehouse. If the requirement were only SQL reads or Power BI reporting, the existing lakehouse tables could be enough. A Power BI semantic model can define business measures over either store; reporting doesn't require a warehouse.

The warehouse also assumes that the team prepares structured tables before loading them. If the unresolved work is exploring changing JSON files or transforming mixed sources with Python, a lakehouse better supports that preparation. If the priority is investigating a continuous stream of time-stamped events, evaluate eventhouse rather than treating the warehouse as the default destination.

Familiar T-SQL skills reduce the team's learning effort, but don't guarantee script compatibility or performance. The team still needs to check supported SQL operations and test representative loads, queries, and concurrency against its capacity.

This recommendation resolves the sales team's SQL write requirement. It doesn't resolve the operations team's need to investigate a continuous stream of sensor events with time-window queries.

> [!TIP]
> A load must reject duplicate customer keys. Would declaring a primary key in the warehouse be enough? Identify the validation the team still needs before accepting the load.
