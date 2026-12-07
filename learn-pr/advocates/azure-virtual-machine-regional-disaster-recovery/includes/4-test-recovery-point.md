A **test failover** lets finance find out whether a particular recovery point can run the receipt application in Central US while East US 2 continues issuing receipts. The operator selects a point with both disks, starts a separate VM on an isolated network, and cleans up the copy without transferring write authority or interrupting replication. Unlike checking a local database copy, this also tests whether Azure can allocate the VM and whether regional networking and identities work.

## Select a recovery point

During either test or actual failover, the operator balances startup time against the amount of recent work that might be missing. A **processed** point is one that Site Recovery has already made ready to use. Processing additional disk changes takes time but may recover more recent receipts.

Choose among these recovery points based on what Site Recovery has already processed and what finance needs:

| Choice | Operational meaning | Main trade-off |
|---|---|---|
| Latest processed | Uses an already processed recovery point | Less processing delay, potentially older content |
| Latest | Processes data already sent to Site Recovery | May include newer receipts but takes time to process |
| Latest app-consistent | Uses the most recent point taken in coordination with supported applications | May be older than a point captured without that coordination |
| Custom | Selects a specific available point for one VM, rather than using a recovery plan that coordinates multiple VMs | Useful when finance needs the state at a known time; verify which disks it contains |

**Latest** can't recover writes that never reached the service. A **crash-consistent** point captures the disks as they'd appear after a sudden shutdown. SQLite might need to use its journal, a log of changes in progress, to bring the ledger back to a consistent state. Neither crash consistency nor application consistency proves that the ledger disk was included or that the last acknowledged receipt survived.

:::image type="content" source="../media/recovery-point-consistency.svg" alt-text="Diagram that shows why the Latest option and consistency labels don't prove that the ledger disk or last receipt survived.":::

Inspect the point's time, consistency, and disk inventory together. If the missing disk in a *one of two disks* point holds the ledger, reject it. With both disks present, consider whether validation can finish within the 45-minute operational target and whether the point is within ten minutes of the last acknowledged write. Compare actual receipts to check the separate one-receipt limit; the point's freshness isn't measured transaction loss. If the owner accepts a crash-consistent point, record why SQLite can recover and check the recovered database for structural errors.

:::image type="content" source="../media/recovery-point-decisions.svg" alt-text="Diagram that shows three tests for a recovery point: both disks are present, the point is fresh enough, and the receipts match.":::

## Isolated test failover procedure

The operator uses an isolated copy to test whether the receipt application can run in Central US without interrupting finance in East US 2.

Run the test without changing where shops send live receipts:

1. Before starting a copy, select a point containing the tested startup hold: no service, task, dependency, or watchdog may automatically launch the receipt writer. Separately confirm that the test subnet can't reach production writers, queues, or payment endpoints, even if an unexpected service starts at boot. Keep a private management route and a test-only DNS name. Don't manufacture an outage by interrupting the primary network.
1. In the vault, open **Replicated items**, confirm healthy protection, and select **Test Failover**. Choose the approved point and the isolated virtual network, **not** the network reserved for a real cutover. Record the point identifier and the authorization, request, and job start times in Coordinated Universal Time (UTC) so events in different regions can be compared without a time-zone conversion.
1. Inspect the created VM's size, disks, subnet, private address, and effective NSG rules. Connect through the test management route. Confirm the guest account (for example, `whoami` on Windows), what its permissions allow, and which machine is actually serving the request. Verify that the startup hold has prevented business writes from boot, not just that the writer is stopped now. If unintended writes occurred, preserve the evidence and don't accept the point through this procedure. Test with approved validation tooling without registering the copy as a production endpoint or enabling its business writer.
1. Preserve the job details, DNS result, application output, and acceptance time outside the test VM. On the replicated item, select **Cleanup test failover**, record observations in **Notes**, and confirm **Testing is complete**. Use the service action rather than manually deleting the VM: Site Recovery tracks the test state.
1. Follow the cleanup job to completion, inventory any remaining resources, and confirm that the original source is still authoritative and replication remains healthy from primary to secondary. If the receipt application failed during the test, record the test as failed even if Site Recovery successfully removed the test VM.

:::image type="content" source="../media/isolated-test-failover-workflow.svg" alt-text="Diagram that shows how to start, inspect, and clean up an isolated Central US VM without interrupting receipts in East US 2.":::

This read-only PowerShell example queries the test name's DNS **A records**, which return IPv4 addresses. For this single-VM application, the answer should contain just the test VM's private address. Get the expected address from the recovered network interface, not from DNS itself; the name and address in the code are illustrative.

```powershell
$name = 'ledger-test.recovery.example'
$expected = '10.80.1.4'
$addresses = @(Resolve-DnsName -Name $name -Type A -DnsOnly -NoHostsFile -ErrorAction Stop |
    Where-Object { $_.Type -eq 'A' -and $_.Section -eq 'Answer' } |
    Select-Object -ExpandProperty IPAddress -Unique)

if ($addresses.Count -ne 1 -or $addresses[0] -ne $expected) {
    throw "Expected $expected for $name; DNS returned: $($addresses -join ', ')"
}
```

A response containing both the old and new addresses fails this check: some clients could still reach the source. An application that distributes requests across several destinations might legitimately return several addresses; compare those with the approved destinations rather than requiring exactly one. Correct DNS doesn't prove that a client can connect, sign in, and produce a report.
