::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=1fb98f22-9a52-4311-b183-6d6770596be1]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

You assess a portal, a sensitive AI service, and a critical local system. Rather than choosing one architecture for all three, you identify each workload's obligations, dependencies, and required evidence.

## Connect the three dimensions

Data residency identifies where data is stored and processed. Data sovereignty adds legal authority, access governance, cryptographic control, and lifecycle considerations. Privacy overlaps with these requirements but doesn't replace a sovereignty assessment.

Operational sovereignty establishes who operates systems, under what authority, and with what oversight and evidence. Approval decisions, operational records, policy enforcement, and continuity procedures need to work together.

Technical and infrastructure sovereignty makes dependencies explicit. Separate data-plane execution from control-plane authority, and assess identity, keys, platforms, infrastructure, and suppliers. Local data doesn't automatically establish disconnected continuity.

## Apply a proportionate decision process

For each workload:

- Classify data sensitivity, applicable obligations, criticality, and recovery objectives.
- Map requirements to controls for location, jurisdiction, access, confidentiality, and continuity.
- Identify accountable owners and the evidence needed to demonstrate control effectiveness.
- Compare public, private, and partner options against requirements and supported capabilities.
- Test recovery and dependency behavior, document residual risk, and reassess when conditions change.

For the portal, enhanced public cloud controls might meet the requirements. The AI service might need verified processing boundaries and confidential computing. A critical local system might need supported disconnected operation and local recovery capabilities. More restrictive deployment isn't automatically a better fit.

Consider how your initial assumption changes when a local application still needs an external identity or key service. Testing that dependency exposes a risk that location evidence alone misses.

## Continue to implementation controls

The next module examines Azure Policy initiatives. Use the requirements and evidence you identify here to evaluate which supported configuration controls policy can audit or enforce. Keep legal interpretation, operational procedures, and continuity testing alongside policy rather than treating policy compliance as complete sovereignty.

For reference, review [data controls](/azure/azure-sovereign-clouds/data-controls), [operational controls](/azure/azure-sovereign-clouds/operational-controls), and [technological independence](/azure/azure-sovereign-clouds/technological-independence).

::: zone-end
