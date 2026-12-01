During an actual failover, finance has to decide which region may issue the *next* receipt. To transfer that authority, the team stops the East US 2 writer, validates and commits the selected point, and releases Central US. It then reverses replication so that receipts issued in Central US can return with the application.

Before a planned cutover, complete test cleanup, preserve the independent backup and finance's receipt manifest (the record of acknowledged receipt IDs and amounts), and obtain approval for the move and return. The **primary** and **secondary** region names stay fixed, but the **source** of replication changes: it's the region sending disk changes. Once Central US takes over and is reprotected, it sends changes to East US 2. If permissions, capacity, cost, or the ability to return is unacceptable, defer the change rather than relying on a successful test.

At each stage, identify the authorized writer separately from the direction of disk replication:

| Stage | Who may accept business writes? | What must be true? |
|---|---|---|
| Normal operation or isolated test failover | Primary only | Primary-to-secondary replication; any test copy is isolated. |
| Cutover, including after validation but before commit | Neither region | Old writer fenced; secondary held for validation and the point decision. |
| Failover committed and secondary released | Secondary only | Owner accepts the recovered state. Reverse protection isn't automatic. |
| First reprotection complete | Secondary only | Healthy secondary-to-primary replication and a usable point. |
| Failback in progress | Neither region | Secondary fenced; returned primary held for validation and commit. |
| Failback committed and primary released | Primary only | Final reprotection is still due until a fresh primary-to-secondary point exists. |

:::image type="content" source="../media/regional-writer-protection.svg" alt-text="Diagram that shows which region can issue receipts and which region receives disk changes during failover, reprotection, and return.":::

## Decide whether to fail over when East US 2 can't be reached

At closing time, two shops report that the receipt application has stopped responding. That's evidence of customer impact, not evidence that the VM has stopped issuing receipts. The incident lead compares reports from separate shop networks with Azure Service Health and the VM's resource health, records the first known impact in UTC, and declares a Contoso incident. The lead coordinates the response; the finance application owner decides whether the data is acceptable and whether a new writer may be released.

When the operator can't sign in to freeze writes or capture a final manifest, two questions must be answered independently:

- **Can the old writer still run?** One acceptable form of evidence is confirmation through Azure management that the correct East US 2 VM is deallocated, together with controls that prevent people or automation from restarting it while Central US is authoritative. A submitted shutdown request, a DNS change, a timeout, or a regional health notice isn't that confirmation. If the operator can't demonstrate that the old writer is fenced, the operator can inspect Central US in isolation but can't release it to issue receipts, even if the 45-minute operational validation target is at risk.
- **Which payments can finance account for?** Compare the latest independent shop acknowledgments with a usable Central US point containing both disks. Record the last receipt that can be proved, any known missing IDs and amounts, and any interval for which evidence is unavailable. An incomplete log isn't proof that only one receipt is missing. Keep writes paused and escalate if finance can't establish that the recovery meets its limits.

While the decision is pending, the incident lead tells shop managers that receipt entry is paused and sets a time for the next update. Staff retain existing payment references and customer order numbers in the approved outage log; they don't retry uncertain payments or start a second receipt ledger. After fencing, data acceptance, commit, and owner release, finance reconciles those records against the sole writer before submitting any outstanding work. Keep the East US 2 restart controls in place when connectivity returns.

:::image type="content" source="../media/unplanned-failover-release.svg" alt-text="Diagram that shows the fencing and receipt evidence the owner needs before releasing Central US after an unplanned outage.":::

## Fail over and decide whether to commit

During cutover, the operator keeps business writes paused until finance accepts the recovered ledger and Site Recovery finishes the commit.

Use this sequence to keep the recovery point reversible until finance accepts it:

1. For a planned cutover, stop East US 2 writes and capture the final manifest. For an unplanned outage, preserve the independent shop records and evidence that the old writer can't run; don't claim a final manifest you couldn't obtain. Confirm the selected point contains both the OS and ledger disks. Record the owner's approval for any specific missing receipt and amount, together with the point-to-last-acknowledgment gap, the receipt's known commit and acknowledgment times, and any unverified interval. Recheck Central US capacity, network, DNS, identity, and the management route that works without East US 2.
1. In the vault's **Replicated items**, select the VM and **Failover**. For a planned transition, select **Shut down machine before beginning failover**. Site Recovery attempts shutdown but can continue if shutdown fails. Independently confirm the old writer is fenced. If its status is unknown, don't open the target to business writes.
1. Select the approved recovery point, start the failover, and follow its progress under **Site Recovery jobs**. Record request and job times, the point ID, errors, and any **correlation ID** (an identifier Azure uses to trace related events across services). Confirm that the preconfigured startup hold has prevented business writes from boot, not merely that the writer is stopped when inspected. Keep clients, scheduled work, and retries disabled until owner release. If the point predates the tested startup configuration or unintended writes occurred, preserve the evidence and don't accept it through this procedure. Check both disks, DNS, and access; compare the ledger with finance's manifest and test a transaction that rolls back without issuing a receipt. Confirm that the recovered application version and the available identifier records support the pretested method for safe receipt allocation. Don't commit a point whose application can't satisfy that prerequisite through this procedure. If the point changes, reassess the method against the replacement application and data.
1. If the point is unsuitable, **Change recovery point** is available before commit. Recheck the startup hold from the replacement VM's boot and revalidate the replacement point. Admitting new writes and then switching points could discard those writes.
1. After the app owner accepts the data and application results, select **Commit** and confirm. Commit deletes the VM's available Site Recovery points for this failover; the operator can no longer choose another one. It **doesn't** delete or replace independently retained Azure Backup recovery points.
1. Wait for **Failover committed**. Keep business receipt entry and retries disabled while the operator and application owner use the pretested, application-supported method to establish and confirm safe receipt allocation on the actual recovered application. An isolated-copy test or rolled-back allocation probe doesn't establish the production application's allocation state. If the result is unknown or unsafe, keep entry paused and escalate. Only with safe allocation established, source fencing confirmed, and the owner's release may the operator deliberately start the secondary receipt writer and direct clients to it. Record release separately from validation. Reconcile new acknowledged transactions against the accepted starting state, not against a manifest generated solely from the new VM.

:::image type="content" source="../media/failover-release-sequence.svg" alt-text="Diagram that shows when the operator can change points, when commit makes the choice final, and when Central US can issue receipts.":::

## Switch shop clients and confirm they reach the sole writer

An operator can produce the report on the Central US VM while a shop till still sends requests to East US 2. Shops use the normal production name, not the name used for an isolated test. After commit and owner release, the network owner switches the approved production DNS record or route to Central US. The old VM stays fenced. DNS records have a **time to live (TTL)**: a resolver may keep its old answer until that time expires. An application can also keep an existing connection open after DNS changes.

Before announcing that shops can resume, the network owner and a shop supervisor confirm service from the customer side:

1. From a representative till on each distinct shop network, use its normal resolver to look up the production name. Compare the result with the intended Central US endpoint. If a till still sees East US 2, check the resolver it actually uses and the remaining TTL; changing DNS again or re-enabling the old writer won't fix a cached answer.
1. Open a fresh application session using the usual shop account. Read a known receipt without taking a payment. Match the request time or identifier in the Central US application's log to prove which VM served it. If the till still uses an old connection, reconnect through the approved shop procedure and repeat the read.
1. Record two distinct times: when the reviewer accepted the recovered application and when shops could use the production path. Release affected shops only after their path works. Keep any shop with a stale route on the outage procedure, and reconcile queued submissions before retrying them.

On failback, keep Central US fenced. From each shop network, open a fresh till session, confirm the normal production name resolves to the returned East US 2 VM, and match a receipt lookup to its application log before reopening that shop.

:::image type="content" source="../media/shop-client-proof.svg" alt-text="Diagram that shows a shop using its normal name and account, then matching its request to the Central US application log.":::

## Back up the receipt VM while Central US is the writer

Suppose Contoso Kazoos spends a week issuing receipts from Central US. For this worked example, the application's supported allocation method confirms that `R205` is available for a new sale and that `R204` can't be reassigned to that sale. A music stand purchased during the week appears on receipt `R205` for $50.00. No pre-outage East US 2 backup can contain that sale. Reverse replication can copy it back to East US 2, but it can also copy a later deletion. Finance needs a retained backup of the VM that actually issued `R205`.

Once failover is committed and Central US takes over, the backup administrator establishes independent coverage without waiting for reverse replication:

1. In Azure, open **Backup** on the Central US VM that's serving finance, not the isolated test VM. Check its resource ID, not just its name. If the VM isn't already protected, choose an approved Recovery Services vault in **Central US**, apply the backup schedule and retention policy agreed with finance, include both the OS and ledger disks, and select **Enable Backup**. Leave the East US 2 backup history intact.
1. Use **Backup now** to start the first backup without waiting for the schedule. Confirm the job completes and the vault lists a recovery point for that VM and both disks. Until then, record the gap and notify finance. A policy assignment or a healthy Site Recovery status isn't a backup of the new receipts.
1. While Central US serves customers, monitor scheduled backups and alert the backup owner if one fails or the latest point is older than finance allows. To demonstrate that a point contains `R205`, restore a copy in isolation and compare its ledger with finance's independent receipt record; don't restore over the live writer.

After failback, confirm a successful backup of the returned East US 2 VM before retiring the Central US backup schedule. Keep the Central US recovery points under the approved retention policy: they may be the only backups from the week that VM issued receipts.

:::image type="content" source="../media/secondary-writer-backup.svg" alt-text="Diagram that shows how a Central US backup protects receipt R205 and why its recovery points are retained after failback.":::

## Reprotect from secondary to primary

**Reprotect** changes which region receives disk updates, not which VM issues receipts. After failover, Central US remains the only writer. Reprotection copies its disk changes back to East US 2 so that receipts issued in Central US, such as `R205`, can return with the application. After failback, a second reprotection restores the original direction: East US 2 to Central US.

:::image type="content" source="../media/disk-update-directions.svg" alt-text="Diagram that shows replication to East US 2 after failover and replication to Central US after failback.":::

The operator needs permission and capacity to create or update resources in East US 2. A **network mapping** pairs a source virtual network with the network its VMs should use after failover; for the return trip, it must lead to the intended East US 2 network.

To protect the active Central US writer and prepare East US 2 for the return, follow these steps:

1. Verify **Failover committed**, current secondary authority, accessible primary resources, and a valid independent backup. Don't restart the old primary application.
1. Select **Re-Protect** on the replicated item. Confirm that replication runs **from Central US to East US 2**. Check the cache account in Central US. In East US 2, review the target resource group, network mapping, storage, VM size, and placement. Check permissions on linked resources and review anything marked **New**.
1. Review what can be replaced before submitting. Reprotection can stop an existing target VM and replace its original disks with replica copies. The old primary isn't an immutable rollback copy.
1. Monitor the job to completion. Confirm healthy Central US to East US 2 replication. Record the ID and timestamp of a candidate return point that includes both disks and is at least as recent as the latest required Central US write. Those properties qualify the point for testing; they don't prove which receipts it contains.

Reprotection can take much longer than initial failover. Site Recovery needs time to compare the disks, transfer changed data, and create usable recovery points. Temporary managed replica disks can incur charges during this process; they aren't free VM-local temporary storage.

Don't delete or move original resources to accelerate the process. If source data is deleted, corrupt, or inaccessible and the supported reprotect path can't proceed, stop. If reprotection fails and the team needs a new replication setup, record the failure. Obtain separate approval for the new setup.

## Limit the time spent without a usable regional copy

Finance may be able to issue receipts before the other region can recover them. Contoso therefore sets an exposure limit in addition to its 45-minute operational validation target and 30-minute return target. For a planned move it starts a conservative timer when the outgoing writer is frozen, not when the reprotection job starts. If regional protection was lost earlier, use that earlier time; if the time is uncertain, record the last confirmed healthy point and the uncertainty. The timer stops only when replication in the intended direction is healthy and a usable point covers both disks and a known receipt from the new writer.

In Contoso's worked return, the outgoing writer freezes at `13:30`. Finance accepts the East US 2 application at `13:52`: **22 minutes**, within its 30-minute return target. The separate **two-hour regional protection limit** still runs from `13:30`. At `14:30`, with no verified Central US point yet, the operator alerts the incident lead and finance, identifying the last usable regional point, the latest independently restorable backup, and receipts not yet confirmed in Central US.

At `15:30` the finance risk owner declines an extension, so the shops pause new receipt entry. The pause limits further exposure; it doesn't reset the clock. At `16:05` the operator confirms healthy replication and verifies both disks and `R206` in an isolated copy of a fresh Central US point. Finance then authorizes the shops to resume on East US 2. Record **2 hours 35 minutes of exposure**, **35 minutes over the limit**, and a **35-minute pause**. The team followed its stop rule, but it still missed the protection target. Continued operation past `15:30` would have required the risk owner's explicit approval with an expiry, a named operator, and a review time.

If the active region fails during that interval, pause shop submissions and preserve payment references. Don't promote a partially synchronized replica. Identify an accessible, verified recovery point or backup, reconcile its receipts with the independent shop record, and quantify what it can't recover. If no copy meets the approved limits or the previous writer can't be fenced, keep both regions closed to new receipts and escalate. A successful backup in the now-unavailable region isn't proof that it can be restored elsewhere.

A usable replica and an available recovery mechanism are separate requirements. After the first failover, Contoso's Site Recovery vault remains in Central US alongside the active writer. If Central US then suffers a regional outage, Site Recovery management operations can be unavailable, preventing failover back to East US 2 even when replica data exists there. This limitation can remain after reverse replication has completed and the data-exposure timer has stopped.

Before relying on continued Central US operation, record this management dependency and any independently available, supported recovery path. During a second outage, validate both access to that path and the contents of its recovery point. If no such path is available, keep receipt entry paused and escalate. Don't treat the old East US 2 VM or partially synchronized disks as a safe fallback. Changing the vault's backup redundancy doesn't remove this Site Recovery management dependency.

:::image type="content" source="../media/active-region-reprotection-gap.svg" alt-text="Diagram that shows when shops must pause receipt entry if the active region fails before a usable replica exists.":::

## Fail back and restore original protection

Return is another failover, now from the authoritative secondary to the original primary. Before opening the return window, confirm that reverse replication has completed synchronization, the replicated item is healthy and **Protected**, and East US 2 can host the recovered VM. If the original East US 2 VM still exists, independently verify that it's shut down and keep it shut down until failback. Keeping only its receipt application stopped doesn't meet the documented failback prerequisite.

Move service back and restore regional protection in this order:

1. Approve the return window, recheck primary capacity, access, network mapping and DNS, then freeze Central US business writes. Reconcile the final Central US manifest against the opening ledger and every receipt acknowledged since failover. Use disk coverage and time to select a candidate point: it must include both disks and be at least as recent as the last required write, `R205` for $50.00 in this example. The point's timestamp doesn't prove `R205` is there.
1. On the replicated item select **Failover** in the **secondary-to-primary** direction. Ask Site Recovery to shut down the outgoing Central US VM. Checking the old East US 2 VM's power state doesn't prove that Central US has stopped writing. Don't rely on the shutdown request alone: separately confirm that the Central US application and its background jobs can no longer write receipts, including if that request fails. Monitor the job; leave business writes frozen.
1. Before commit, confirm that the returned East US 2 VM's startup hold has prevented business writes from boot. Keep scheduled work and retries disabled. If the point predates the tested startup configuration or unintended writes occurred, preserve the evidence and don't accept it through this procedure. Compare the returned ledger with the independently held final Central US manifest. Confirm `R205` is present for $50.00 and that every other expected ID and amount matches. An isolated copy of the same point can provide evidence in advance, but a different point or a later write requires a fresh comparison. Verify the database, report, transaction, access, and primary DNS. Keep writes paused if the ledger doesn't match; the first cutover's loss approval doesn't apply to return. Before commit, confirm that the returned application can use the pretested receipt-identifier recovery method; the outward move's assessment doesn't establish that the returned copy is ready.
1. After application-owner acceptance, select **Commit** and confirm completion. This second commit removes the option to change points. Keep Central US fenced and business entry on East US 2 disabled while the operator and application owner establish and confirm safe receipt allocation on the actual returned application through the pretested method. If safety is unknown, keep entry paused and escalate. With that condition met, obtain owner release, deliberately start the primary as the sole writer, and check actual client routing.
1. Select **Re-Protect** again, this time **primary to secondary**. After synchronization, confirm healthy replication and choose a fresh Central US point with both disks after a known East US 2 write, such as `R206`. Recover that point in isolation and confirm the receipt ID and amount against the final manifest. Record the replication direction, disks, point ID and time, content result, and job completion.

Returning to primary isn't the final step. Without the second reprotection, the intended primary-to-secondary protection state isn't restored.

:::image type="content" source="../media/restore-original-protection.svg" alt-text="Diagram that shows R205 checked in East US 2 before failback commit and R206 verified in a fresh Central US point afterward.":::

## Decide what to do if the return misses a receipt

Consider a different outcome for a failback authorized at `13:30`. At `13:56`, the returned East US 2 VM boots and produces a report, but the independent Central US manifest includes `R205` for $50.00 and the returned ledger doesn't. Only four minutes remain in the maintenance window. The deadline doesn't make that copy correct, and permission to lose `R204` on the first move doesn't apply to `R205`.

Whether the operator can still change points depends on the commit status:

| When the mismatch is discovered | Decision and evidence |
|---|---|
| **Before the failback commit** | Don't commit or release East US 2. Keep both writers paused. If another available point could contain `R205`, use **Change recovery point**, then recheck both disks, the full manifest, and application behavior. If no point passes by `14:00`, the incident lead notifies the shops of the overrun. Finance may extend the pause. Resuming Central US instead requires a separately approved, supported recovery path for the replicated item's actual state, proof that its ledger still contains every required write, and confirmation that East US 2 can't write. Don't just restart the old VM or switch DNS back. |
| **After the failback commit** | **Change recovery point** is no longer available for that failback. If East US 2 hasn't been released, keep it closed. If it's issued `R206`, pause new writes and preserve `R206`, both histories, and pending shop work. Finance must account for both `R205` and `R206` before choosing a correction or a separately restored, reconciled copy. Replacing the live ledger with a pre-`R206` backup would create a second loss. |

In either case, the operator records the selected point, missing receipt, commit status, and last confirmed write in each region. Once a reviewer accepts the reconciled data and the operator confirms the other copy is fenced, only the application owner may release the chosen writer. Shops resume receipt entry after their normal connections reach that region.

## Carry the data history across both moves

At the first cutover, East US 2 had acknowledged four receipts totaling $4,060.00, including the `$4,000` deposit on `R204`. Suppose Central US then issues the safely allocated receipt `R205` for `$50.00`. If all four originals survived, the return manifest must contain five receipts totaling `$4,110.00`. If the owner accepted a recovery point missing `R204` and the deposit correction is still pending, it must contain `R201`, `R202`, `R203`, and `R205`, totaling `$110.00`. In either case, `R205` must survive the return; approval to lose `R204` never covered `R205`. If finance posts an approved correction, include it once in the next manifest without changing the record of what originally survived.

After East US 2 acknowledges `R206` for $60.00, the ledger should total `$4,170.00` if all receipts survived, or `$170.00` if the `$4,000` deposit on `R204` remains an open exception. Preserve the original manifest, any loss approval, and each reconciled successor. Keep each captured ledger's database and required journal files as a matching set, separate from analysis copies. A recovery point created after `R206` is recent enough to contain that receipt. To confirm it does, compare the ledger recovered from that point with the final manifest.

:::image type="content" source="../media/receipt-history-across-regions.svg" alt-text="Diagram that shows how ledger totals change as R205 and R206 are added, depending on whether the $4,000 receipt R204 survived.":::

Report each result against its own clock. With authorization and freeze at `13:30`, application acceptance at `13:52` meets the 30-minute return target in 22 minutes. Protection is demonstrated at `16:05`: 2 hours 13 minutes after acceptance, but **2 hours 35 minutes from the freeze**, which is the interval finance compares with its two-hour exposure limit.
