::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a0d25e0e-d6d9-41b4-b0f1-a0212be22a76]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Managing the container app lifecycle is a day-two skill that supports both cost control and incident response. In an AI solution, you sometimes need to pause a revision during an upstream outage, restart after a secret update, or reduce blast radius while you investigate a failing revision. Azure Container Apps provides revision-level lifecycle actions that work alongside scaling.

> [!NOTE]
> The examples in this unit use Azure CLI patterns. Validate command behavior in a non-production environment before you run lifecycle actions as part of an automated incident response workflow.

## Decide between deactivation, restart, and scaling to zero

Container Apps supports scaling to zero based on your scaling configuration, which can be appropriate for event-driven services or workloads with intermittent traffic. An active revision that scales to zero can start new replicas when its scale rules trigger. Deactivating a revision explicitly stops its replicas and keeps that revision inactive until you activate it again.

Restart is useful when a revision needs to pick up updated secrets or when a process is stuck due to a deadlock or a transient dependency issue. Unlike deactivation, a restart doesn't leave the revision inactive. For AI services that load large models at startup, restarting too aggressively can increase cold start frequency, so you should use restart with intent.

## Deactivate and reactivate a revision

Activation and deactivation target a specific revision, not the entire container app. The following examples assume the app uses multiple revision mode so you can manage revisions independently. Before deactivating a failing revision that receives ingress traffic, route that traffic to a healthy revision. Deactivation stops all running replicas of the selected revision without deleting it.

```azurecli
az containerapp revision deactivate \
  --name <app-name> \
  --resource-group <resource-group> \
  --revision <revision-name>
```

Use the full revision name from the revision list in the diagnosis section below. To make the same revision available again, activate it with the following command; its replica count follows its scaling configuration.

```azurecli
az containerapp revision activate \
  --name <app-name> \
  --resource-group <resource-group> \
  --revision <revision-name>
```

## Restart a revision to recover from a bad runtime state

Restarting a named revision restarts its replicas without creating a new revision and can clear transient failure states. Restart isn't a substitute for understanding the root cause. You should pair restart with log inspection so you can determine whether the restart fixed the issue or delayed the next failure.

```azurecli
az containerapp revision restart \
  --name <app-name> \
  --resource-group <resource-group> \
  --revision <revision-name>
```

## Diagnose a failing revision with a repeatable checklist

When a revision fails, a consistent checklist helps you converge quickly. The best first step is to confirm which revision is failing and whether the platform reports a health state that aligns with what you observe in logs.

Common failure patterns to validate:

- **Image pull failures:** The registry credentials are missing or invalid, or the image reference is incorrect.
- **Port mismatches:** The container listens on a different port than the Container Apps ingress configuration expects.
- **Missing configuration:** Environment variables or secrets that the app requires are missing or misnamed.
- **Probe failures:** Liveness or readiness probes target the wrong path or don't allow enough startup time for model loading.
- **Resource pressure:** The container starts but is killed due to memory limits or becomes slow due to CPU throttling.

The following query includes active and inactive revisions so you can find the full revision name and compare status at a glance.

```azurecli
az containerapp revision list \
  --name <app-name> \
  --resource-group <resource-group> \
  --all \
  --query "[].{name:name,active:properties.active,health:properties.healthState}" \
  -o table
```

::: zone-end

## Additional resources

Use these links to review how lifecycle actions fit into the broader Container Apps operational model. They're also useful when you build runbooks and want a single place to confirm current CLI syntax.

- [Manage revisions in Azure Container Apps](/azure/container-apps/revisions-manage)
- [Azure Container Apps revisions](/azure/container-apps/revisions)
- [Azure CLI: az containerapp revision](/cli/azure/containerapp/revision)
