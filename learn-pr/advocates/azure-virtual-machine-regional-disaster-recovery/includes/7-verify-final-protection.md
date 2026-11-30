Finance might already be issuing receipts from East US 2 while its newest records have neither a usable replica nor a current backup. Before closing the incident, the operator needs evidence that both forms of protection cover the returned ledger. That evidence also determines which resources can be removed and which problems still need an owner.

## Verify the actual final state

Inspect the returned ledger and two distinct Azure records. The Site Recovery **replicated item** identifies which VM and disks are being copied to Central US. The Azure Backup **backup item** identifies which VM is covered by a policy that schedules backups and sets how long to retain them. A healthy replicated item doesn't show that backup still covers the right VM after replacement. Confirm that the backup item identifies the East US 2 VM now issuing receipts, includes both disks, and has a usable point from a successful backup after failback. If coverage is missing or unknown, keep the incident open and involve the backup owner.

:::image type="content" source="../media/post-failback-closure-evidence.svg" alt-text="Diagram that shows the returned ledger, a fresh Central US replica, and a successful East US 2 backup as evidence for closure.":::

Retain evidence for each decision, not just screenshots of successful Azure jobs:

| What the recovery record should establish | Evidence worth keeping |
|---|---|
| The target was suitable | Dated support review, VM and disk inventory, target capacity and quota, routes, DNS, identities, permissions, and independent access. |
| The test used the recovery copy | Selected point and disk scope, isolated subnet and rules, actual DNS answer, application results, cleanup job, and continuing source protection. |
| Whether and when both regions accepted writes; which region is the sole writer now | Record fencing, commit and release times. If writes overlapped, record the interval (or its known bounds), disputed receipts, finance's approved reconciliation, and evidence that the other copy can no longer write. Retain the original exports, their audit records, and the accepted receipt-content comparison. Record the identifier-continuity method and version, relevant issued or reserved identifier evidence, the result for the actual recovered application, and the owner who approved receipt entry. Confirm that missing identifiers remain associated with their original transactions. |
| Which business objectives were met or missed | For each objective, record its limit, clock boundaries or counting rule, actual result, and pass or miss. Include missing receipt IDs and amounts, closing-time capacity results, and the decision taken on any breach: pause, approved extension, or corrective action with an owner. |
| Protection exists again | Both replication directions in sequence, fresh primary-to-secondary point with all required disks, independent backup coverage, and the reviewer who approved closure. |
| Recovery management is available | The Site Recovery vault's region and the effect of a vault-region outage. Healthy replication doesn't eliminate this management dependency. Record any independently available, supported recovery path. |
| Follow-up work has an owner | Failed job or correlation IDs, any period without regional protection and who accepted it, remediation, due date, when to repeat validation, retained resources, and continuing costs. |

At a shift handover, state which region is authoritative, the replication direction and health, any pending job IDs, and the next permitted action. While synchronization is in progress, keep the target disks and other resources the replication job depends on.

## Troubleshoot and clean up by state

An unsupported configuration is a reason not to enable replication. If the subscription quota is too low, request an increase or choose an approved configuration that fits. If quota is sufficient but Azure can't allocate the VM, use an approved alternative or postpone failover. Neither is solved by choosing an arbitrary smaller VM.

For replication warnings, examine agent health, disk scope, write rate, cache access, and recovery-point freshness. If no usable point meets the application requirements, obtain a decision on another recovery mechanism. An application failure blocks commit. If reverse replication fails because access to primary storage was denied, keep the secondary authoritative, resolve the denied action with the storage owner, and wait for healthy reverse replication. Don't attempt failback to an unverified primary.

Use the current recovery state to decide what you can safely remove:

| State | Safe cleanup boundary |
|---|---|
| Test failover complete | Use **Cleanup test failover**, then verify source protection |
| Actual failover not committed | Preserve both resources and decision evidence; resolve point and authority before further changes |
| Secondary authoritative | Keep resources needed for reprotection and failback; don't delete the primary as “unused” |
| Failback complete but final reprotection pending | Keep the run open; don't delete secondary replication resources |
| Final protection verified | Remove only approved test artifacts; retain the intended protected pair and backup history |

Normal closure leaves the authoritative primary protected toward the secondary. Decommissioning an application or retiring its protection is a separate approved change after evidence export. Don't weaken vault retention or deletion safeguards to remove resources. Site Recovery may remove recovery-side resources during lifecycle operations; verify actual inventory rather than assuming everything remains or everything disappears.

Report ongoing replication charges, cache storage, replica disks, retained backups, management services, and any running VM. Assign a cost owner and review date. If deletion fails, record the resource and its continuing cost as an open issue. Mark it as intentionally retained only if the owner agrees to keep it.
