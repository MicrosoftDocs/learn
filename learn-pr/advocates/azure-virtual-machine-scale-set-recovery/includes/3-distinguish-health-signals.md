A shop can receive a correct quote from one of Contoso's three unchanged VMs while the updated VM fails its health check. That successful order doesn't tell Azure whether to update the next VM. Routing traffic, advancing a rollout, and confirming that a particular VM returns the expected release and tile count each require different evidence.

A load balancer probe decides which backends receive new traffic. An orchestration health source tells Azure whether to advance an upgrade or initiate a repair. Uniform rolling upgrades support either an Azure Load Balancer health probe or the Application Health Extension; Flexible rolling upgrades require the extension. Select **one** source for orchestration. A load balancer can still use its own probe for routing without also registering that probe as the scale set's orchestration source.

:::image type="content" source="../media/3-traffic-orchestration-health.svg" alt-text="Diagram that shows routing probes selecting traffic destinations and orchestration health checks guiding upgrades or repairs.":::

The quote service pulls requests from the private queue, so it needs neither a public listener nor a load balancer. On each VM, the extension probes `127.0.0.1:8080/health` over HTTP every five seconds. It changes the reported health state only after three consecutive probes indicate the same new state. About 15 seconds of consistent responses is a useful expectation, not a guarantee of when the portal will reflect the change.

The extension's health report doesn't stop the quote service from consuming queue messages. The application must stop acquiring work when it isn't ready, or an operator must isolate that consumer using the approved application procedure. A load-balancer probe wouldn't control this private queue-consumer path. Interpret the HTTP response according to the extension's health mode:

| Observation | Binary health (`1.0`) | Rich health (`2.0`) over HTTP |
|---|---|---|
| The quote service is ready | With binary health, the extension uses the HTTP status code, not the response body. HTTP 200 signals `Healthy`. | A 2xx response must also declare `{"ApplicationHealthState":"Healthy"}`. |
| The quote service reports a fault | HTTP 503 or another non-200 response signals `Unhealthy`. | To declare `Unhealthy`, return 2xx with `{"ApplicationHealthState":"Unhealthy"}`. A 503 instead means `Unknown`. |
| Wrong port, timeout, or unreachable endpoint | `Unhealthy`; check the probe configuration before concluding that the application failed. | `Unknown`; a missing or invalid state in a 2xx response also gives `Unknown`. |
| Extension starts | No separate `Initializing` state; wait for stable observations. | `Initializing` applies at extension startup and doesn't trigger repairs. `Unknown` can block rolling upgrades and trigger repairs if otherwise eligible. |

The rich HTTP response mappings assume the extension has left `Initializing`. At startup, the configured number of consecutive results reporting the same `Healthy` or `Unhealthy` state can end initialization early. If the endpoint returns only HTTP 503, the extension remains `Initializing` until its startup `gracePeriod` expires, then reports `Unknown`. This extension setting is measured in seconds and is separate from the automatic-repair grace period that starts after a qualifying VM state change completes.

:::image type="content" source="../media/3-binary-rich-health.svg" alt-text="Diagram that shows the same HTTP 503 producing Unhealthy in binary mode and Unknown in rich mode after initialization.":::

Use the Application Health extension to decide whether the next batch can proceed. To confirm recovery, also check that `/work` reports `v1` and returns 49 tiles on every VM. For example, an operator can use **Instances > selected instance > Run command > RunShellScript** to run this read-only diagnostic inside a Linux guest. It reads both endpoints, even when `/health` returns 503, so the operator can tell a bad release from a wrong tile count.

```bash
python3 - <<'PY'
import json
from contextlib import closing
from http.client import HTTPConnection

def get(path):
    with closing(HTTPConnection("127.0.0.1", 8080, timeout=5)) as client:
        client.request("GET", path)
        response = client.getresponse()
        return response.status, response.read()

health, _ = get("/health")
status, body = get("/work")
quote = json.loads(body)
print(f"/health: {health}; /work: {status}; release: {quote['release']}; tiles: {quote['result']}")
if (health, status, quote["release"], quote["result"]) != (200, 200, "v1", 49):
    raise SystemExit("The quote service on this VM doesn't meet the approved v1 quote contract.")
PY
```

A passing `/work` check shows that the service on this VM can calculate the reference quote. To test Contoso's full order path, submit a fresh request through the queue and look up its ID in the order system. For applications behind a load balancer, test routing and connection draining separately. If Azure never reports the VM as healthy, inspect extension provisioning status and handler settings, then read the Linux service log with `journalctl -u quote-worker.service` before enabling disruptive automation.

Define what the health endpoint measures before letting it drive repairs. A responsive process can still be unable to use the queue or order system. A readiness failure is a reason to stop a rollout, but it isn't proof that rebuilding the VM will help. Keep business-path and dependency evidence alongside the configured orchestration signal.

:::image type="content" source="../media/3-quote-recovery-evidence.svg" alt-text="Diagram that shows how local quote checks, a queued request, and the age of outstanding work answer different recovery questions.":::
