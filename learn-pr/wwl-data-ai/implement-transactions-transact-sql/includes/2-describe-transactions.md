A **transaction** is one or more T-SQL statements that are treated as a unit. If a single transaction fails, then all of the statements fail. If a transaction is successful, you know that all the data modification statements in the transaction were successful and committed to the database.

Transactions ensure all statements within a transaction either succeed or all fail, no partial completion is permitted. Transactions encapsulate operations that must logically occur together, such as multiple entries into related tables that are part of a single operation.

Consider a business that stores purchases in a **Sales.Order** table, and payments in a **Sales.Payment** table. When someone buys something both tables must be updated. If this is implemented without transactions, and an error occurs when the payment is being written to the database, the **Sales.Order** insert will still be committed, leaving the payment table without an entry.

When this is implemented with transactions, either both entries are made or neither entry is made. If there's an error writing the payment to the table, the order insert will also be rolled back. This means the database is always in a consistent state.

:::image type="content" source="../media/transactions.png" alt-text="Diagram showing the difference between using transactions and not using transactions.":::

It should be noted that this refers to severe errors, such as hardware or network errors. Errors in SQL statements would only cause the transaction to roll back in certain circumstances and it is important to review the subsequent units in this module to fully understand the implications of using transactions.

There are different types of transactions:

## Autocommit transactions

Autocommit is the default transaction management mode in SQL Server. Every T-SQL statement is treated as its own transaction: on success it's automatically committed; on failure it's rolled back. You don't need `BEGIN TRANSACTION`, `COMMIT`, or `ROLLBACK` for ad-hoc statements—they're implicit.

## Explicit transactions

The keywords `BEGIN TRANSACTION` and either `COMMIT` or `ROLLBACK` start and end each batch of statements. This allows you to specify which statements must be either committed or rolled back together.

## Implicit transactions

Implicit transaction mode is opt-in via `SET IMPLICIT_TRANSACTIONS ON`. When enabled, SQL Server automatically starts a new transaction when a qualifying statement runs and no transaction is active—no explicit `BEGIN TRANSACTION` is required, but each transaction must still be explicitly ended with `COMMIT` or `ROLLBACK`. Implicit transaction mode is uncommon in new code and most often shows up when `SET ANSI_DEFAULTS ON` is active.

## ACID characteristics
Online Transactional Processing (OLTP) systems require transactions to meet "ACID" characteristics:
* **Atomicity** – each transaction is treated as a single unit, which succeeds completely or fails completely. For example, a transaction that involved debiting funds from one account and crediting the same amount to another account must complete both actions. If either action can't be completed, then the other action must fail.
* **Consistency** – transactions can only take the data in the database from one valid state to another. To continue the debit and credit example above, the completed state of the transaction must reflect the transfer of funds from one account to the other.
* **Isolation** – concurrent transactions cannot interfere with one another, and must result in a consistent database state. For example, while the transaction to transfer funds from one account to another is in-process, another transaction that checks the balance of these accounts must return consistent results - the balance-checking transaction can't retrieve a value for one account that reflects the balance before the transfer, and a value for the other account that reflects the balance after the transfer.
* **Durability** – when a transaction has been committed, it will remain committed. After the account transfer transaction has completed, the revised account balances are persisted so that even if the database system were to be switched off, the committed transaction would be reflected when it is switched on again.
