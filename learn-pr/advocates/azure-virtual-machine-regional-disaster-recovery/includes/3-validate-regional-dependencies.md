Before finance relies on Central US for recovery, the disaster recovery operator must confirm that Azure Site Recovery can create a VM there from a recovery point that includes both the OS and ledger disks. The receipt application must be able to run on that VM even if East US 2 is unavailable. That means checking the VM configuration and capacity, tracing the disks and network paths the application uses, and confirming that both operators and the application have the access they need.

## Map the application, not just the VM

The receipt application runs on a standalone Windows Server 2025 x64 VM in East US 2. Both regions use the same subscription and Microsoft Entra tenant, the directory that identifies the organization's users and applications. The `Standard_D2s_v5` size provides two virtual CPUs. Azure manages the storage for two persistent disks: the OS disk holds the program, and a 32-gibibyte (GiB) Standard solid-state drive (SSD) holds the ledger and its currency settings. Azure manages the keys that encrypt both disks. Recovering only the OS disk can produce a VM that boots but has no receipts.

The team uses a Central US vault for Site Recovery and a separate East US 2 vault for Azure VM Backup. It also reserves different networks for a real recovery and an isolated test. A virtual network is a private address space in Azure; a subnet is a portion of that space to which the VM's network interface connects.

Compare each dependency across the production, recovery, and isolated test environments:

| Dependency | Primary | Secondary after failover | Isolated test in secondary |
|---|---|---|---|
| Compute and storage | VM, OS disk, and persistent data disk | Compatible size and placement; both disks recovered | Test VM and disks identified from the test job |
| Network | Application subnet and private service name | Recovery subnet, free private address, approved routing and DNS change | Separate virtual network, subnet, and private test name; no production route or registration |
| Administration | Approved guest account and private management path | Access that works without the primary region | Isolated management path and test credentials |
| Application | Database, currency settings, one deliberately started writer | Same data and dependencies; boot-time write hold until release | Boot-time write hold; outbound business actions disabled; no production identity or writer credentials |

Check address ranges for overlap. A **private DNS zone** holds name-to-address records for linked networks. If the test network resolves the receipt name to the primary VM, a passing report proves nothing about recovery. Record each VM's expected address from its network interface and how clients will reach the recovered VM during a real cutover. Don't change a live DNS record, join the test VM to the production sign-in domain, or give it a production **managed identity**. A managed identity lets software authenticate to Azure without storing a password; a user-assigned identity can be attached to different resources and carries its existing permissions with it.

## Verify support for the VM configuration

Azure Site Recovery supports this Windows Server 2025 x64 VM for Azure-to-Azure replication. Here **x64** identifies the processor architecture; Arm64 is a different architecture and isn't supported for this configuration. **Generation 1** and **Generation 2** describe how the VM firmware starts the operating system (BIOS or UEFI), not the VM's size. The `v5` in `Standard_D2s_v5` is the size series version. The target must support the source's boot generation, security settings, disk controller, disks, and network capabilities.

> [!NOTE]
> Not every operating system that runs on an Azure VM supports Azure-to-Azure replication. Check that the VM's Windows or Linux version and processor architecture are supported by Azure Site Recovery. For Linux, the kernel and Mobility service versions must also be a supported combination.

For Linux, check the distribution, the exact kernel supplied by that distribution, and the installed **Mobility service**, the Site Recovery software inside the VM that tracks disk changes for replication. The kernel is the core of the operating system. Successful synchronization on a custom or newly released kernel doesn't establish that recovery is supported.

The OS and ledger must be on persistent disks. An **ephemeral OS disk** uses storage local to the host, as does a VM's temporary disk; their contents don't travel with the replicated managed disks. Don't extend this standalone design to disks shared by a cluster, specialized storage such as Ultra Disk or Premium SSD v2, or remote disks using the NVMe interface without checking support for that configuration. The same applies to confidential VMs, which protect data in use, and scale sets, which manage groups of VMs. Their hardware and placement requirements can differ.

VM **extensions** are software components Azure installs inside the guest, for example to collect monitoring data. Inventory the extensions the recovered VM needs and confirm that they work. Separately test the identity used by the application; the person signing in and the software producing the report don't need the same permissions.

## Establish permissions and target readiness

With Azure **role-based access control (RBAC)**, a role defines *which actions* an identity may perform; its **scope** defines *where* those actions are allowed. Site Recovery Contributor can configure replication in an existing vault. Site Recovery Operator can run failover, reprotection, and failback for a protected VM but can't enable replication. Neither role grants permission to create a vault or unrestricted access to the surrounding resources.

:::image type="content" source="../media/site-recovery-role-scope.svg" alt-text="Diagram that shows how the Site Recovery Contributor and Operator roles differ and where a vault role assignment applies.":::

For test and actual failover, confirm the operator can read the target virtual network and, if capacity has been reserved in advance, the group holding that reservation. To enable replication or reprotect, check permissions to read and update the source VM and disks, access the target resource group, and read and write the cache storage account. Include any linked encryption or placement resources. Check access in both directions: an operator allowed to use storage in Central US might not have the same rights in East US 2. A policy can still block a configuration the operator's role permits. Identify the denied action and resource for the policy owner rather than granting subscription-wide Owner access.

> [!NOTE]
> A vault role lets an operator manage Azure recovery jobs. It doesn't sign the operator in to Windows, give the receipt application access to its data, or grant access to the separate backup vault. Test those three permissions with the identities that need them.

Target readiness includes regional and VM-family quota, a compatible size, a free private address, target disk capabilities, required routes, DNS, access, and application dependencies. A listed size and sufficient quota don't reserve actual compute capacity. Record an acceptable alternate size only after checking application and placement requirements.

## Qualify a fallback VM for closing time

At closing time, several Contoso shops send receipts while finance runs its daily report. A fallback VM that can open the ledger and save one test receipt might still leave shops waiting. Before approving an alternate size, finance and the platform team agree on a workload based on a measured busy period. They use the same disk configuration and application version intended for recovery, an isolated ledger copy, and synthetic receipts that can't charge customers or reach production queues.

For example, suppose the shops normally submit 300 receipts in five minutes. Contoso's example pass criterion is to sustain that rate for three consecutive five-minute periods while the report runs: no growing queue at the end of each period, no missing or duplicate receipts, and the closing report ready within one minute of the last batch. If 300 receipts arrive but only 240 finish in each period, the queue grows by 60 each time. A correct report on the first 240 isn't a pass. Record the tested VM size, disk type, observed queue depths and report time. If the candidate fails, use another qualified size or have finance approve a reduced operating plan with explicit shop limits; don't quietly reopen every shop on the slower VM.

## Create a Recovery Services vault for Site Recovery

If Contoso doesn't already have a suitable Site Recovery vault, the platform administrator creates one in Central US, outside the receipt VM's source region of East US 2. This vault manages replication. The separate East US 2 vault continues to protect the VM with Azure Backup.

For initial cross-region protection, create the Recovery Services vault outside the source VM's region. The configuration guidance also recommends that the vault's resource group be outside the source region. The target resource group's location must be outside the source VM's region. Contoso uses Central US for all three. These are initial-setup checks, not instructions to move the vault when replication reverses.

To create the vault without changing backup protection, follow these steps:

1. Sign in to the Azure portal with an account allowed to create a Recovery Services vault in the intended resource group. A Site Recovery Contributor or Site Recovery Operator role on an existing vault doesn't grant that permission.
1. Search for **Recovery Services vaults**, open the service, and select **+ Create**. On **Basics**, select the subscription used for the receipt workload and an approved resource group whose **Location** is **Central US**. Create a resource group only if one hasn't already been approved for this purpose and you're authorized to create it.
1. Enter a descriptive **Vault name**, such as `rsv-contoso-kazoos-dr-cus`, and set **Region** to **Central US**. Verify the resource group's **Location** separately from the vault's **Region**: they're separate properties, and the group name proves neither.
1. Select **Review + create**. Check the subscription, resource group, name, and region on the review page. If validation passes, select **Create** and wait for the deployment to complete.
1. Select **Go to resource**. On **Overview**, confirm the vault's name and region, then select **Enable Site Recovery** to open the setup area. The vault is now ready to manage replication; creating it hasn't protected the receipt VM or produced a recovery point.

:::image type="content" source="../media/create-regional-recovery-vault.svg" alt-text="Diagram that shows how to create a Recovery Services vault in Central US and open Site Recovery setup.":::

## Establish protection before it's needed

Before finance relies on Central US for recovery, the operator protects both disks and confirms that Site Recovery has produced a usable recovery point.

Use these steps to establish replication and check the first usable point:

1. Confirm that the subscription can use both regions and that the Site Recovery vault and its resource group are located in Central US, outside the East US 2 source region. Verify a known-good, independent backup with all required disks. Keep its retention and vault safeguards intact.
1. In the source VM's **Disaster recovery** pane, review the target region, resource group, network, subnet, VM size, and vault. Select an approved target resource group located in Central US and verify its **Location** separately. Include both persistent disks. The replication policy sets how long points are kept and how often Site Recovery requests an **application-consistent** point, one taken after supported applications have coordinated their pending writes.
1. Review the cache storage account in the **source** region. Disk writes pass through it before Site Recovery processes them into recovery points. Use a dedicated account that meets the service requirements and can handle the workload's write rate. If storage policy conflicts, resolve it rather than weakening controls on an existing account.
1. Verify that operators can reach the Central US VM without East US 2. Azure Bastion provides managed remote access to a VM over its private address; a separate approved management host is another option. A **network security group (NSG)** filters traffic at a subnet or network interface. Allow outbound HTTPS on port 443 to the storage, Site Recovery, sign-in, and monitoring services used by replication, and to guest management if automatic agent upgrades are enabled. A **service tag** names a set of Azure service addresses that Microsoft updates, so a rule needn't list each address. Keep the VM agent connected to Azure, and let the guest contact Azure's Instance Metadata Service at `169.254.169.254` directly rather than through a proxy; the Mobility service uses it to identify the VM's security type. None of these permissions requires the isolated test copy to reach production business services.
1. After approval, enable replication and wait for **initial synchronization**, which establishes the first copy of the source disks before subsequent changes are applied. In the vault's **Replicated items**, open the entry for the receipt VM. Confirm healthy replication from East US 2 to Central US, a healthy guest agent for replication, the latest replication time, and an available point that includes both disks. A successful enablement job alone proves none of those conditions.

:::image type="content" source="../media/verify-disk-replication.svg" alt-text="Diagram that shows how to enable East US 2 replication and confirm a Central US point includes the operating system and ledger disks.":::

## Detect a loss of readiness before the next outage

A green dashboard from last month's test doesn't tell finance whether today's ledger disk is protected. Contoso sends Site Recovery health and job diagnostics to Azure Monitor and routes alerts to the on-call disaster recovery operator. The backup administrator separately receives failed-backup and overdue-backup alerts. Both teams test that their notifications reach someone without relying on the East US 2 VM.

Use diagnostic logs for history and job or health alerts, but don't assume a frequent alert query sees current recovery-point information. The `AzureSiteRecoveryReplicationStats` and `AzureSiteRecoveryRecoveryPoints` diagnostic categories are published every 15 minutes. Evaluating a query every minute doesn't shorten that publication interval. Other categories, such as upload rate, have different publication intervals and don't prove that a usable two-disk point exists.

The disaster recovery operator checks the **latest usable point that includes both disks**, not just the last successful job. For example, if the point is at `10:00` and the independent shop record shows a receipt acknowledged at `10:07`, the point is seven minutes older than the last acknowledgment. Contoso uses five minutes as an early-warning threshold and escalates to finance if the gap exceeds its 10-minute limit, the ledger disk is absent, or no current evidence is available. Site Recovery's reported lag is a signal to investigate, not a count of missing receipts; the operator records the affected point and compares actual receipt IDs before reporting loss.

To make that warning operational, the platform team provides a separate, tested read-only readiness check that can run without East US 2. It inspects available recovery-point information, the required disk IDs, the source timestamp or computation time where provided, and when the check observed the result. A recovery-point API query is one possible input, not a guarantee of fresh evidence. Its disk list establishes disk coverage, not receipt completeness.

Measure warning latency from the condition crossing its threshold through source publication or update, polling, evaluation, and notification delivery. Record uncertainty where the crossing time can't be observed. Confirm whether the warning leaves useful action time before the ten-minute limit: a five-minute condition threshold isn't a five-minute delivery guarantee. Define when an observation is too stale to support a readiness decision. Stale or unavailable evidence means readiness is unknown and requires escalation, not that the last green result is still current.

Keep the five-minute warning only where the evidence source and measured notification path support it. Otherwise record the monitoring gap and revise the implementation or obtain an explicit decision on the limitation; don't claim the warning is operational.

:::image type="content" source="../media/receipt-lag-alert-thresholds.svg" alt-text="Diagram that shows a seven-minute receipt gap beyond the five-minute warning threshold but within the ten-minute limit.":::

Treat changes to the application's dependencies as reasons to repeat an isolated test. If the ledger moves to a new disk, the disaster recovery operator verifies that replication **and backup** include it and waits for a new point containing that disk. If the service identity, DNS, routing, or VM size changes, the responsible owner verifies it on the recovered copy. Finance runs the report from that copy before the operator marks the workload ready again. Record the test date, the next planned test, and who owns any unresolved failure.
