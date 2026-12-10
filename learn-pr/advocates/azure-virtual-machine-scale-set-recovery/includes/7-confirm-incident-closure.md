Before support tells a flooring shop that quoting is back, Contoso needs evidence at two levels. On every VM, `/health` must be stable and `/work` must report `v1` and 49 tiles for a 7 ft by 7 ft entryway. Then support must send a fresh request through the queue and find the 49-tile quote under that request's ID in the order system. Even if both checks pass, the team still needs to account for outstanding orders and the noon shipping cutoff.

The following observations help the on-call engineer decide whether to proceed, wait, or stop:

| Symptom | First investigation | Decision |
|---|---|---|
| Health never settles. | Installer and extension status, service logs, probe port and path. | Don't enable disruptive automation without a healthy baseline. |
| The portal is green but `/work` reports the wrong release or quantity. | Model reference, extension execution, guest drift, and the actual response. | Reject recovery. A process can answer a probe without producing a correct quote. |
| Several VMs fail readiness together, or local calculations pass while queued quotes fail. | Shared queue and order-system availability, DNS, connectivity, application authorization, and request traces. | Hold the rollout and destructive repairs while investigating the shared cause. Replacing otherwise functioning VMs won't repair an unavailable dependency. |
| Allocation or surge fails. | Regional and family quota, free subnet addresses, size and zone availability. | Defer if capacity or approval for in-place fallback is missing. |
| Repairs are enabled but no VM changes, or replacements keep failing. | Grace period, protection, provisioning, health source, and `orchestrationServices`. | Preserve the affected VM and its diagnostics. Suspend repeated replacements; don't resume into a defective model. |
| Scaling reverses or metrics go missing. | Rule windows, dimensions, cooldown, and projected load after scale-in. | Don't invent a zero or scale in if the projected load on the remaining VMs would immediately trigger scale-out. |

:::image type="content" source="../media/7-incident-triage.svg" alt-text="Diagram that shows six scale-set symptoms, what evidence to collect, and when to hold changes to protect the quote service.":::

Attach three VM inventories to the incident record: one from before rollout, one from when the rollout stopped, and one from after recovery. Label each with its UTC observation time. Include the Azure operation correlation IDs, the approved release artifact, and the exact image version. Identify which VM received the bad release, when further rollout stopped, and when the quote service on each VM passed the release, health, and quote checks. Record repair identities and counts, minimum and maximum observed capacity, the final count, and any refused or failed operations with their reasons. Separate these observations from estimates. Before telling a shop the service is back, confirm a reference request also completes through the normal queue and order-system path.

Treat the per-VM checks and fresh reference quote as evidence of functional recovery. Separately reconcile known affected request IDs with durable results and the queue's supported retry or quarantine records. Where requests remain outstanding, use their age and observed completion progress to assess the processing target and noon cutoff. A safe retry doesn't guarantee a timely result, and a new request can complete while older work remains unresolved. If a retry-exhausted or quarantined request needs replay, first establish its recorded outcome and use the approved duplicate-safe procedure; don't blindly resubmit it.

A nonempty queue isn't itself a reason to keep an incident open. The outstanding work must be progressing within the agreed target, or any remaining business impact must have an explicitly accepted owner and follow-up plan. If that can't be established, keep the business-impact incident open even if application recovery is complete.

Before handing control back, confirm that rollout, repair, and capacity operations already started have settled by checking their results and the current VM inventory. Disabling or suspending a controller isn't proof that its in-flight work has stopped. Record the designated operator and the approved operating phase, and keep the scale-set model in Manual mode for this handoff.

Restore only the controls allowed by that phase: keep automatic repairs disabled during capacity changes, and keep autoscale held with capacity fixed during VM repair. The baseline phase keeps both disabled at four VMs. Don't interpret restoration as an instruction to enable both controllers. If a production policy intentionally permits both after recovery, approve its concurrency and capacity controls separately instead of assuming Azure enforces Contoso's one-operation-at-a-time rule.

If temporary recovery resources were authorized, stop new changes, disable their autoscale and repairs, and export evidence before retiring them. Delete a dedicated resource group only after checking for shared resources and confirming ownership; never delete an unfamiliar fleet to reset it. Verify deletion and check for retained images, snapshots, disks, public IPs, NAT gateways, Bastion, and monitoring retention outside the group. Deallocating VMs alone doesn't end those charges.

:::image type="content" source="../media/7-recovery-cleanup.svg" alt-text="Diagram that shows the handoff to one operator and how Contoso retires temporary resources without deleting shared services.":::
