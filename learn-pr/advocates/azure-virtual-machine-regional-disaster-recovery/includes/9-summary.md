For Contoso Kazoos, starting a virtual machine in Central US doesn't answer the question that matters to finance: did the musician's $4,000 deposit on receipt `R204` survive? Compare the recovered ledger with independent shop acknowledgments. If the receipt is missing, finance must account for the difference without charging the musician again. Before shops resume, fence the East US 2 writer so it can't accept writes, commit the accepted recovery point, confirm the application won't reuse issued receipt identifiers, and obtain the application owner's release.

On the return trip, the East US 2 ledger must also account for receipts issued in Central US. Recovery is complete when shops can use East US 2 as the sole writer, a fresh Central US recovery point contains a known receipt from the returned ledger, and an independent backup protects that ledger. Record when shops regained service separately from when regional protection was restored.

## More info

For recovery planning and business objectives, use these resources:

- [Introduction to Azure Site Recovery](/training/modules/intro-to-azure-site-recovery/)
- [Implement Azure Site Recovery for Windows Server virtual machines](/training/modules/implement-scale-high-availability-windows-server-virtual-machine/7-implement-azure-site-recovery)
- [Design backup and disaster recovery](/training/modules/design-solution-for-backup-disaster-recovery/)
- [Define business recovery objectives and reliability metrics](/azure/well-architected/reliability/metrics)

For backup protection and regional restore options, use these resources:

- [Back up an Azure VM and run an on-demand backup](/azure/backup/backup-azure-vms-first-look-arm)
- [Azure Backup behavior during a regional outage](/azure/reliability/reliability-backup)
- [Restore Azure VM disks or a VM in a paired region](/azure/backup/backup-azure-arm-restore-vms)

To prepare, monitor, and operate Site Recovery, use these resources:

- [Azure-to-Azure support matrix](/azure/site-recovery/azure-to-azure-support-matrix)
- [Enable regional replication](/azure/site-recovery/azure-to-azure-tutorial-enable-replication)
- [Configure replication locations and target resource groups](/azure/site-recovery/azure-to-azure-how-to-enable-replication)
- [Site Recovery roles and linked-resource permissions](/azure/site-recovery/site-recovery-role-based-linked-access-control)
- [Windows service startup and automatic dependencies](/windows/win32/services/automatically-starting-services)
- [Monitor Site Recovery health and jobs with Azure Monitor Logs](/azure/site-recovery/monitor-log-analytics)
- [Site Recovery monitoring data freshness and publication intervals](/azure/site-recovery/monitoring-common-questions)
- [Read recovery-point timestamps and disk details with the Site Recovery API](/rest/api/site-recovery/recovery-points/list-by-replication-protected-items?view=rest-site-recovery-2025-08-01&preserve-view=true)
- [Run and clean up a disaster recovery drill](/azure/site-recovery/azure-to-azure-tutorial-dr-drill)
- [Failover and commit](/azure/site-recovery/azure-to-azure-tutorial-failover-failback)
- [Reprotection and return](/azure/site-recovery/azure-to-azure-how-to-reprotect)
- [Failback prerequisites and restoration of primary-to-secondary protection](/azure/site-recovery/azure-to-azure-tutorial-failback)
- [Site Recovery reliability and vault-region outages](/azure/reliability/reliability-site-recovery)

For ledger durability, safe copies, receipt allocation, and retries, use these resources:

- [SQLite durability and synchronous settings](https://www.sqlite.org/pragma.html#pragma_synchronous)
- [SQLite write-ahead logging and persistent database state](https://www.sqlite.org/wal.html)
- [SQLite transactions and rollback behavior](https://www.sqlite.org/lang_transaction.html)
- [Preserve consistent SQLite copies and matching recovery journals](https://www.sqlite.org/howtocorrupt.html#backup_or_restore_while_a_transaction_is_active)
- [SQLite automatic identifiers and AUTOINCREMENT](https://www.sqlite.org/autoinc.html)
- [SQLite uniqueness constraints](https://www.sqlite.org/lang_createtable.html#uniqueconst)
- [Retry behavior and idempotent operations](/azure/architecture/patterns/retry#idempotency)
