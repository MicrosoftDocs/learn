The warehouse addresses coordinated sales updates, but the operations team asks a different question: which distribution centers show unusual sensor readings in the last few minutes? The team needs to ingest events continuously and investigate patterns over time.

An eventhouse groups one or more Kusto Query Language (KQL) databases and shares compute resources across them. It is designed for **event and time-series investigation**. Choose it because ingestion and query patterns fit, rather than assuming any frequently updated data requires an eventhouse.

## Investigate events in useful time windows

The operations team needs to compare recent sensor readings with earlier behavior, not repeatedly update a sales model. Routing incoming readings through Eventstream into a KQL database gives the team event data to investigate as it arrives. Eventhouse is an item within a Fabric workspace, not a workspace itself.

KQL time-window aggregations help the team compare readings by distribution center and identify unusual patterns. Eventhouse's event-oriented storage and indexing support this investigation without requiring the team to turn every reading into a dimensional reporting model first.

The same reasoning applies to historical logs loaded nightly: batch arrival doesn't rule out an eventhouse when text searches and time-series comparisons are the main task. Choose for how the team investigates data, not just how frequently it arrives.

In the following diagram, sensor readings and application or audit logs enter an eventhouse through streaming or batch ingestion, allowing the team to use KQL to investigate patterns over time. Enabling OneLake availability also lets other Fabric engines access the data in Delta format, but that shared access follows the source database's retention policy. The team gains another way to use the events, not an independent archive.

:::image type="complex" source="../media/eventhouse-analysis-whiteboard.png" alt-text="Diagram of eventhouse ingestion, KQL investigation, and optional Delta access." lightbox="../media/eventhouse-analysis-whiteboard.png":::
   Temperature, pressure, and vibration readings, application logs, and audit logs enter an eventhouse through streaming or batch ingestion. The eventhouse contains two KQL databases, not sequential storage tiers. One path leads to a KQL time-window query and a pattern chart. An optional OneLake availability path leads to Delta access, with a note that source retention still applies.
:::image-end:::

## Reuse event data without confusing access and retention

Other teams might need the same events for historical analysis or feature preparation. Turning on **OneLake availability** exposes selected KQL database or table data in Delta format for other Fabric engines. This provides shared access, not an independently retained archive: the KQL retention policy also applies to the exposed data.

If operations retains 30 days but finance needs a year, compare two ways to preserve the required history:

- **Extend source retention.** Keep the required history in the KQL database so shared access can still reach it. Account for the resources needed to retain that data.
- **Retain a separate copy.** Route incoming events through Eventstream to both eventhouse and lakehouse destinations. The lakehouse copy can have an independent lifecycle, but adds storage and another dataset to manage.

## Weigh the investigation benefit against the alternatives

For operations, event-oriented queries and continuous ingestion justify eventhouse. It is optimized for append-heavy analysis, not the sales team's coordinated T-SQL updates. It supports data management operations, but a warehouse is a better fit for that multi-table write requirement. If the main work is mixed-format transformations and feature engineering with Spark, evaluate a lakehouse instead.

Before accepting the monitoring design, check two outcomes beyond the query itself:

- **Can the team act on the result?** Calculating an anomaly doesn't automatically send a notification. Connect the results to an appropriate alerting process when the business needs a response.
- **Does the result arrive in time?** Test ingestion freshness and query response under representative load. Keeping compute available can reduce delays after inactivity but consumes resources; a real-time workload doesn't guarantee a particular latency.

The operations recommendation now has a reason: event ingestion and time-based queries fit together. Historical retention and notifications remain explicit design decisions.

> [!TIP]
> Operations retains events for 30 days, but finance needs a year of history. Why wouldn't turning on OneLake availability alone satisfy finance's requirement?
