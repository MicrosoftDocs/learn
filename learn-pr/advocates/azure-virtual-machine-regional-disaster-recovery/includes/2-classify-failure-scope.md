The musician has receipt `R204` for the $4,000 deposit, but a member of Contoso's finance team can't retrieve `R204` from the receipt application. That lookup failure alone doesn't tell finance whether the record was deleted, the application stopped, or East US 2 is unavailable. The cause determines whether to restore a backup, repair the application, or fail over to Central US. The application owner decides how much delay or data loss is acceptable and when another region may start issuing receipts.

## Choose the recovery mechanism

First identify what failed: the data, the application, the VM, an availability zone, or the whole region. An **availability zone** is a group of datacenters in a region with power, cooling, and networking independent of other zones. Moving to another zone can help if one zone fails, but not if the region is unavailable. Choose the least disruptive disaster recovery (DR) response that addresses the actual failure.

Use the scope of the failure to choose a first response:

| Failure | Likely first mechanism | Reason to reconsider |
|---|---|---|
| Accidental deletion or logical corruption (the database opens but its records are wrong) | Restore a known-good backup, or use the application's own history to restore the database to just before the bad change | Replication might already contain the damage |
| Service failure inside the VM's operating system (the guest) | Repair or restart the affected service; restart the VM only if needed | Moving regions won't fix a broken application |
| Individual resource failure | Platform repair, replacement, or application redundancy | Regional recovery might be unnecessarily broad |
| Availability-zone disruption | Application zone resilience or supported zone-to-zone recovery | Another zone is still in the same region |
| Regional disruption | Approved cross-region recovery | The target must be ready, its recovery point usable, and the old copy unable to accept writes |

Replication isn't a replacement for retained backup history. Site Recovery keeps recovery points for a limited time. If every available point already contains a deletion, finance needs a backup or application recovery point from before the deletion. Zone-to-zone recovery improves resilience within one region; it isn't protection against loss of that entire region.

:::image type="content" source="../media/receipt-failure-scope.svg" alt-text="Diagram that shows how a missing receipt, failed service, zone outage, or regional outage calls for a different recovery action.":::

## Recover an older ledger while East US 2 is unavailable

Suppose a ledger error was copied to Central US before the outage. Finance needs the ledger as it stood *before the error*. A new backup of the failed-over VM preserves what's in Central US now; it doesn't bring across the older East US 2 backup history. Before an incident, the backup administrator checks the **East US 2 backup vault** to find out which restore options Contoso actually has.

The original vault configuration determines which restore paths are available:

| How the original backup vault is configured | What finance can recover during a regional outage |
|---|---|
| Locally redundant or zone-redundant storage | Copies stay within East US 2. If the region is unavailable, these settings don't provide a Central US restore. Use another independently retained, verified copy if one exists; otherwise record the gap and wait for access to return. |
| Geo-redundant storage without Cross Region Restore | Azure copies vaulted backup data to the paired region, Central US. Contoso can't initiate a restore there on demand merely because its shops are offline; access to that copy depends on Microsoft declaring a regional disaster. |
| Geo-redundant storage with Cross Region Restore enabled | For this supported VM, the backup administrator can choose an available secondary-region recovery point and restore disks or create a separate VM in Central US without waiting for a Microsoft declaration. Only vaulted data is copied across regions; a recent local snapshot might not be available there. |

:::image type="content" source="../media/backup-vault-regional-restore-options.svg" alt-text="Diagram that shows when vault redundancy and Cross Region Restore allow a Central US restore during an East US 2 outage.":::

Choose the vault's storage redundancy before protecting the VM, and prove the intended restore path while both regions are healthy. In the original vault, inspect the **secondary-region** points for the receipt VM, not the points in the vault backing up the new Central US writer. Select a point from before the error that includes the OS and ledger disks.

Restore separately on an isolated network and keep business writes disabled. Before opening the ledger for analysis, preserve its recovered disk state, including the database and matching journal files needed after an interrupted write. Compare receipt IDs and amounts in a separate working copy with finance's independent record. Record the newest receipt the restored copy can prove and any earlier gaps. Backup replication is asynchronous: don't assume its point meets Contoso's ten-minute point-freshness limit, and don't overwrite the live ledger with older history.

:::image type="content" source="../media/backup-history-by-region.svg" alt-text="Diagram that shows why a new Central US backup doesn't contain the older backups of the East US 2 ledger.":::

## Define objectives and decision ownership

Contoso distinguishes its business recovery objective from the recovery team's operational target. The **recovery time objective (RTO)** is the maximum acceptable period that the required business service can remain unavailable after an incident. For the receipt service, measure from the start of service disruption until shop clients can use the authorized sole writer again. Include detection, approval, failover, validation, commit, release, and client cutover where they occur within that outage.

This worked example separately gives the recovery team **45 minutes from failover authorization to independent acceptance of the recovered application**. That operational validation target helps assess a drill, but meeting it alone doesn't demonstrate that the business RTO was met. Return to the primary region retains its separate 30-minute maintenance target after failback authorization.

The **recovery point objective (RPO)** expresses the maximum acceptable duration of data loss during an incident. Assessing business loss requires application evidence, not just a recovery-point timestamp.

For this worked example, finance retains two explicit recovery acceptance limits: the selected recovery point can be no more than ten minutes older than the last acknowledged write, and the recovered ledger can be missing no more than one acknowledged receipt. Both checks must pass, and the owner must approve any actual loss. These are Contoso's acceptance limits, not Azure guarantees. Passing the point-freshness check alone doesn't establish compliance with a time-based business RPO. Ten minutes of writes might be one receipt at quiet times and thousands at peak load.

At closing time, suppose the last receipt Contoso acknowledged was `R204`, the musician's $4,000 deposit, at `10:04` Coordinated Universal Time (UTC). The point-freshness limit requires a selected point timestamp of `09:54` or later. With failover authorized at `10:05`, the separate 45-minute authorization-to-acceptance operational target gives an acceptance deadline of `10:50`. Neither calculation establishes the complete business outage or the duration of actual transaction loss. Compare the complete independent receipt record with recovered receipts and report any period with missing evidence as unknown. A recent point can't excuse an earlier missing record or an unexplained change.

**Write authority** is the business decision about which copy may issue the next receipt. The application owner grants that authority and approves any specific loss. The disaster recovery operator runs the Azure jobs. The network owner checks which address a name resolves to and whether clients can connect. The identity owner checks who can sign in and what they can do. The reviewer closes the incident only when the authoritative workload has both working replication and independent backup.

:::image type="content" source="../media/module-overview.svg" alt-text="Diagram that shows failover from East US 2 to Central US, the return trip, and the direction of replication after each move.":::

During a test failover, only the East US 2 application may issue real customer receipts. During an actual **cutover** (the switch from one region to the other), **fencing** means preventing the old copy from accepting business writes. That includes scheduled tasks and processes that pick up work from queues, not just users. An unreachable VM might still be processing receipts. Neither region may issue business receipts during validation or commit. After commit, the application owner authorizes only the recovered region to issue new receipts.

:::image type="content" source="../media/receipt-writer-switchover.svg" alt-text="Diagram that shows who can issue receipts: East US 2 during a drill, neither region during cutover, and Central US after release.":::

Finance validates the recovered application before the disaster recovery operator selects **Commit**. Finance runs the report in Central US and compares the recovered ledger with its independent receipt record. For example, does the ledger include `R204`, the musician's $4,000 deposit? If not, the operator can try another available recovery point and finance can check again. To use the point with `R204` missing, the application owner must explicitly accept that discrepancy within the agreed loss limits.

Once the owner accepts the result, the disaster recovery operator selects **Commit** to make the chosen recovery point final. Site Recovery doesn't run the report or check the receipts. It deletes the VM's available Site Recovery points for this failover, so the operator can no longer switch points. Independent Azure Backup recovery points aren't affected.

:::image type="content" source="../media/verify-failover-receipts.svg" alt-text="Diagram that shows finance checking the $4,000 receipt R204 and obtaining owner acceptance before the operator commits the point.":::

Stop when the writer's location is uncertain, both copies can accept writes, the selected point lacks a required disk, or there's no workable return plan. If both regions have accepted writes, stop further writes, preserve both histories, and involve the application owner in reconciliation. The newest-looking copy isn't necessarily the correct one.
