Contoso Tile's incident illustrates why release recovery, VM repair, and scaling are separate decisions. Stopping the rollout kept three VMs on `v1`; it didn't fix the fourth. Restoring the model made the **next** VM safe to create. Checking `v1`, readiness, and the 49-tile result on **each existing VM**, then tracing a fresh quote to the order system, showed that shops could get quotes again. With that evidence, the team could assess a VM fault or a capacity shortage on its own merits.

Functional recovery doesn't by itself resolve outstanding quote work. Before closing the business-impact incident, establish that affected requests are progressing within the agreed target or that the remaining impact has an explicitly accepted owner and follow-up plan. Hand automation back to a named operator under the approved phase's controls, rather than simply enabling repairs and autoscale together.

## Learn more

The following references describe the Azure features, commands, and limits used in the example:

- [Configure rolling upgrades](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-configure-rolling-upgrades)
- [Automatic instance repairs](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-automatic-instance-repairs)
- [Application Health Extension](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-health-extension)
- [Health Endpoint Monitoring pattern](/azure/architecture/patterns/health-endpoint-monitoring)
- [Autoscale best practices](/azure/azure-monitor/autoscale/autoscale-best-practices)
- [Autoscaling guidance for processing targets and backlog](/azure/architecture/best-practices/auto-scaling)
- [MaxSurge considerations](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-maxsurge#considerations)
- [Orchestration modes](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-orchestration-modes)
- [Performing manual upgrades](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-perform-manual-upgrades)
- [Orchestration modes API comparison](/azure/virtual-machine-scale-sets/orchestration-modes-api-comparison)
- [Automatic operating system image upgrades](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-automatic-upgrade)
- [Instance protection](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-instance-protection)
- [Custom Script extension for Linux](/azure/virtual-machines/extensions/custom-script-linux)
- [Scale-set application updates](/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-upgrade-scale-set#application-updates)
- [Safe deployment and rollback practices](/azure/well-architected/operational-excellence/safe-deployments)
- [Competing Consumers pattern](/azure/architecture/patterns/competing-consumers)
- [Idempotent Consumer pattern](/azure/architecture/patterns/idempotent-consumer)
- [Scale-set template schema](/azure/templates/microsoft.compute/2024-11-01/virtualmachinescalesets)
- [Rolling upgrade policy schema and threshold limits](/azure/templates/microsoft.compute/2024-11-01/virtualmachinescalesets#rollingupgradepolicy)
- [Scale-set CLI commands](/cli/azure/vmss?view=azure-cli-latest&preserve-view=true)
- [Rolling-upgrade CLI commands](/cli/azure/vmss/rolling-upgrade?view=azure-cli-latest&preserve-view=true)
- [Run Command CLI reference](/cli/azure/vmss/run-command?view=azure-cli-latest&preserve-view=true)
- [Configure virtual machine availability](/training/modules/configure-virtual-machine-availability/)
- [Introduction to Virtual Machine Scale Sets](/training/modules/intro-to-azure-virtual-machine-scale-sets/)
- [Azure pricing calculator](https://azure.microsoft.com/pricing/calculator/)
