The recovered application can produce a plausible dollar total even when the last acknowledged receipt is missing. Finance compares the recovered receipts with its independent record to identify any loss. Its operational validation interval runs from failover authorization until independent acceptance, not just until the report runs. Complete business recovery also requires authorized release and usable shop-client access; the isolated test alone doesn't establish that outage-to-restoration interval.

## Establish what should have survived

Finance needs an expected result independent of the database it's checking. Its **manifest** lists each acknowledged receipt's ID, amount in cents, and database commit time (when SQLite reported that the transaction committed under the application's configured durability settings), plus the time the list was captured. A database commit saves a transaction; a Site Recovery commit finalizes the recovery point for a VM. Record the shop acknowledgment time separately where it differs from database commit time.

SQLite durability depends on its journal mode, synchronous setting, and storage behavior. In **write-ahead log (WAL)** mode, committed changes can reside in a log before SQLite applies them to the main database file. With `synchronous=NORMAL`, a committed transaction can be lost after an operating-system crash or power loss; `FULL` adds synchronization at commit. Rollback-journal modes have their own durability requirements. Use evidence for the application's actual writing connections, not just a separate diagnostic connection, and don't change these settings as an incident-time repair. Even a locally durable receipt can be absent in Central US if asynchronous replication hasn't carried it there.

**Who produced the record?** A finance-owned collector records shop acknowledgments in a store that remains accessible outside East US 2. Each export identifies its version, shops, acknowledgment sequence numbers, and UTC interval. The collector can append records but can't replace old ones; the recovery operator has read-only access. A finance reviewer records the version and its **export hash** in a separately controlled audit record. This SHA-256 fingerprint covers the entire exported file, including its metadata. Recomputing it and matching it to the audit record identifies the exact file finance approved; it doesn't prove the recovered ledger contains those receipts.

**What does the record prove?** For a planned move, freeze writes, allow outstanding acknowledgments to arrive, and compare the last sequence in each shop's export with the shop's last confirmed sequence. Check for gaps within each sequence as well. If one shop confirms submission `173` but its export stops at `171`, the export doesn't establish what happened to `172` or `173`. During an outage, preserve the last verifiable version, compare its export hash with the audit record, and record any missing shops or intervals. Don't assume either receipt was lost or that the one-receipt limit was met.

If finance reports an application recovery boundary, verify that every required record through that boundary is accounted for. The newest surviving receipt alone doesn't rule out earlier gaps. If completeness can't be established, record it as unknown rather than deriving an application-loss interval from the snapshot's timestamp.

:::image type="content" source="../media/receipt-export-evidence.svg" alt-text="Diagram that shows how finance checks a receipt export's hash and detects missing acknowledgments in a shop's sequence.":::

Preserve the original recovered evidence before opening the ledger or modifying a working copy. A SQLite ledger can include a matching write-ahead log (the `-wal` file) or a **hot rollback journal** (the `-journal` file needed after an interrupted write), not just the main database file. These files can be required to recover the state after a crash.

For untouched evidence, use an approved capture of the matching crash-consistent disk state, or a file-set capture while no process can mutate that set. Preserve the database and associated recovery files together with their source VM, recovery point, capture time, and integrity records. Don't delete, rename, mix, or replace journals while preparing evidence. Ordinary file-by-file copying while writers are active isn't a consistent capture. Whole-disk Site Recovery recovery can preserve the matching files together.

Perform analysis on separate working copies. For a usable live database, an application-approved SQLite consistent-copy method, such as its backup API, can produce a logical working copy. That copy isn't a substitute for the original crash-state evidence. Don't combine a database from one point with journals from another, and don't overwrite the authoritative ledger as part of examination.

These read-only SQL queries inspect the recovered SQLite database without writing a receipt. `PRAGMA integrity_check` checks the database structure. The first `SELECT` lists the records in a repeatable order; the second counts them and totals their value. `COALESCE` makes the total zero rather than blank when the ledger is empty.

```sql
PRAGMA integrity_check;                             -- Is the database structurally sound?
SELECT id, cents FROM receipts ORDER BY id;         -- Which business records survived?
SELECT COUNT(*), COALESCE(SUM(cents), 0) FROM receipts;  -- Does the report total reconcile?
```

To compare ledger contents, calculate a separate **receipt-content hash**. Take only the receipt IDs and integer amounts in cents from the approved export, sort by ID, and encode the rows in a fixed format. Apply the same fields, ordering, encoding, and SHA-256 calculation to the recovered rows. Compare these two receipt-content hashes, not the SQLite file bytes or the export hash. If they differ, compare individual rows to identify what changed.

> [!NOTE]
> SQLite's `integrity_check` can return `ok` for an intact database that's missing the last receipt. Even the report total can match if an unexpected receipt replaces a missing one of the same value. Compare the IDs and amounts with finance's independent record before declaring recovery complete.

For example, the source acknowledges `R201` for 1,000 cents, `R202` for 2,000 cents, `R203` for 3,000 cents, and `R204` for 400,000 cents: **$4,060.00** in total. Exact recovery means all four IDs and amounts match. If the recovered copy contains only the first three, report **`R204` absent from the recovered ledger; $60.00 of the $4,060.00 in acknowledged receipts is represented.** The $4,000 difference is a missing record of the musician's deposit, not a missing payment. Don't regenerate the expected manifest from the three surviving records.

:::image type="content" source="../media/receipt-ledger-comparison.svg" alt-text="Diagram that shows four acknowledged receipts totaling $4,060 and three recovered receipts totaling $60 because R204 is absent.":::

To accept a point missing `R204`, the application owner records the point ID, approved export version and export hash, missing receipt ID and amount, point-to-last-acknowledgment gap, the receipt's known commit and acknowledgment times, and any unverified interval outside the recovered VM. Preserve the export and the receipt-content hash for all four rows. For this exception only, calculate an expected receipt-content hash from the approved rows minus `R204` and compare it with the recovered receipt-content hash. Stop if another receipt is missing, an ID is duplicated or unexpected, or an amount has changed. If `R204` is present, use the full four-row comparison. An exception changes what finance accepts for this point, not what the shops originally acknowledged.

## Reconcile a deposit when its receipt is missing

The musician has already paid the $4,000 deposit on the platinum kazoo. A recovery point without `R204` doesn't undo that payment or justify collecting it again. During validation, finance preserves the original manifest, the recovered rows, and the loss approval without changing the test or uncommitted ledger.

The missing `R204` remains associated with the musician's original deposit. Don't treat its absence from the recovered ledger as permission to allocate that identifier to a different sale. If an existing receipt ID points to different order or payment evidence, treat it as a conflict for finance, not proof that the original deposit has already been recorded. Resolve receipt allocation through the pretested application procedure, not by inventing a receipt, renumbering original receipts, or manually editing SQLite sequence metadata.

Once the recovered application is authorized to write, the store supplies the kazoo order and the payment settlement reference linking the $4,000 deposit to `R204`. Finance searches the authoritative ledger **and any pending store submissions** for both the receipt ID and the payment reference. The amount alone isn't a match: another musician could have placed a deposit of the same size.

If the deposit is already recorded under either reference, link the evidence rather than posting it again. If it's absent and the evidence agrees, finance uses its approved correction process to credit the original deposit to the kazoo order once, without charging the musician again. A second reviewer checks the ledger total, records the correction reference against `R204`, and marks the store submission reconciled so it won't be replayed. Preserve the before-and-after records. If the evidence conflicts, keep the $4,000 deposit as an open exception for the finance owner.

:::image type="content" source="../media/reconcile-paid-receipt.svg" alt-text="Diagram that shows how finance credits the missing R204 deposit to the kazoo order once without collecting another payment.":::

## Reconcile two ledgers if both regions issued receipts

In a different failure, East US 2 and Central US each issue `R205` for $50.00 during an overlap. The rows look identical, but one might be for a music stand and the other for a guitar tuner. Choosing the newest database could erase a valid sale; adding the two totals could count the same sale twice.

The incident lead pauses receipt entry at the shops. The operator fences both VMs, stops background writers and queued retries, and preserves each ledger, its manifest, and the shop acknowledgments before any restore or reprotection can overwrite evidence. Preserve each region's complete matching SQLite state separately before opening reconciliation copies: a main database file copied without its required journal can misrepresent which receipts survived. Finance compares the disputed period in separate working copies, using the store, order number, and payment settlement reference rather than the receipt ID or amount alone.

If both entries refer to the same settled payment and order, finance retains one sale and links both regional records to it. If they refer to two independently confirmed payments for different orders, finance preserves both sales, assigns a distinct correction reference using its approved accounting process, and records how each original `R205` maps to the reconciled ledger. It never reruns the payments. Unresolved matches stay open with an owner. A second reviewer checks the IDs, amounts, totals, and pending submissions against the shop evidence. Only after finance accepts a reconciled version and the operator proves the other copy is fenced may the application owner release one writer. That approved version becomes the baseline for renewed protection.

:::image type="content" source="../media/reconcile-regional-ledgers.svg" alt-text="Diagram that shows how order and payment evidence distinguishes two regional sales even when both receipts say R205 and $50.":::

## Confirm that the application can do its work

Use the intended service or guest identity to open the recovered data, load the configuration, and produce the report. Even if every receipt matches, a control file specifying the wrong currency makes that report unusable. Correct only the approved setting, record the change and owner, and repeat the check. Confirm that outbound business operations remain disabled during validation.

A **transaction** groups database changes so they can be saved together or discarded together. On the recovered ledger, a test transaction adds a one-cent receipt and confirms the total rises by one cent. The operator then **rolls back** (discards) the transaction and verifies that the original rows and total are unchanged. This checks a permitted write and rollback, not durable commit. Run it only if it can't publish a message, take a payment, or trigger another external action; a database rollback can't undo those effects.

Keep this probe rollback-only during recovery validation. Test commit-and-reopen behavior and the intended durability configuration separately in an approved nonproduction application test. A successful reopen is useful functional evidence, not proof against every power-loss failure. Don't issue an extra customer receipt to test recovery. For a distributed application, also test how a user reaches it, signs in, and completes work that involves other services.

:::image type="content" source="../media/rollback-only-receipt-probe.svg" alt-text="Diagram that shows the total rising by one cent during a test transaction and returning to its original value after rollback.":::

## Measure time and loss at the right boundaries

In this example all times are UTC. Finance selects a `10:00` point; the source acknowledged the $4,000 deposit on receipt `R204` at `10:04`. Test failover is authorized at `10:05`. The VM starts at `10:13`, but at `10:16` its test name still resolves to the source. The network owner corrects only the test DNS record at `10:24`. The recovered receipt application's checks pass at `10:28`, and the independent reviewer accepts the result at `10:31`.

:::image type="content" source="../media/recovery-measurement-timeline.svg" alt-text="Diagram that shows a four-minute gap from point to last acknowledgment and 26 minutes from authorization to independent acceptance.":::

Use the timestamps to distinguish infrastructure startup, application acceptance, and the gap in the receipt evidence:

| Measure | Calculation | Interpretation |
|---|---|---|
| Time to running VM | `10:13 - 10:05 = 8 minutes` | The Central US VM is running. Finance hasn't yet confirmed that users can reach the recovered application. |
| Authorization to independent acceptance | `10:31 - 10:05 = 26 minutes` | Meets the example 45-minute operational validation target. It doesn't measure the complete business outage. |
| End-to-end service recovery | Service-restoration time minus outage-start time | Not established by this isolated test. For an actual incident, include completed commit, authorized release, and usable shop-client access before recording service restoration. |
| Recovery-point age at request | `10:05 - 10:00 = 5 minutes` | How old the point was when recovery was requested. It doesn't measure lost transactions. |
| Point-to-last-acknowledgment gap | `10:04 - 10:00 = 4 minutes` | Meets Contoso's ten-minute point-freshness limit. Separately, row comparison establishes that `R204`, the $4,000 deposit acknowledged at `10:04`, is absent. The point timestamp doesn't identify the last recovered application commit. |

The four-minute point gap and the one missing receipt satisfy the example's two stated acceptance limits, provided the independent manifest is complete and the owner approves this specific discrepancy. The comparison doesn't establish a four-minute duration of actual business loss or authorize cutover by itself. The test didn't change the primary ledger or the musician's payment.

Record job start, infrastructure readiness, application acceptance, traffic release, and cleanup separately. For an actual incident, also record outage start and restored shop service before assessing the business recovery time objective (RTO). These application measurements differ from Site Recovery's own RTO service-level agreement (SLA), which measures failover trigger to running target VM and excludes manual actions and script execution.
