::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=48a50bcb-1683-4b19-919c-a90735f342f3]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

The retailer's planners need more than reports: they need to enter forecast adjustments and start business processes. Power Platform connects those activities to Databricks data and workloads.

## What does Power Apps add to the solution?

**Power Apps** provides low-code business applications. Through the Azure Databricks connector, an app can present data and support changes to it. For the retailer, a forecast-entry application lets planners work through a business interface rather than a Databricks notebook.

:::image type="content" source="../media/databricks-power-platform-integration.svg" alt-text="Diagram showing Power Apps and Power Automate using the Azure Databricks connector." border="false" lightbox="../media/databricks-power-platform-integration.svg":::

There are different ways to represent the data. A canvas app can use a direct Databricks connection. **Dataverse virtual tables** represent external data within Dataverse without storing the physical table there, making it available to applications that use Dataverse, including model-driven apps.

The concept to retain is the difference between an application's view of data and its physical storage. Representing a Databricks table in another platform doesn't necessarily mean copying it into that platform.

## How does Power Automate differ from Power Apps?

**Power Automate** connects events to actions. Its Databricks integration supports SQL operations and starting existing Databricks jobs. It links a business process to data processing rather than replacing the processing logic itself.

| Retail need | Platform role | Example |
| --- | --- | --- |
| A person enters a forecast adjustment | Power Apps provides the interface | A planner edits forecast values in a form |
| An approved change starts processing | Power Automate connects the event to an action | Approval triggers a Databricks recalculation job |
| Data undergoes a complex transformation | Databricks performs the processing | A job produces revised forecast tables |

These roles can work together. The app captures a business decision, the flow connects it to an action, and Databricks performs the data workload.

## Does application access replace data governance?

No. Databricks still evaluates the identity used to access its resources. That might be a person or an application identity, such as a service principal. An automated action doesn't necessarily run with the permissions of the person who triggered it.

Direct connections and virtual tables also have different identity capabilities. Avoiding a stored copy doesn't mean that each end user's identity automatically reaches the source. Power Platform data policies and Databricks permissions protect different parts of the overall solution.

## Which platform role explains each requirement?

- Planners need a form to adjust next month's forecast. Which platform supplies the interface?
- Approval should start an existing Databricks recalculation. Which platform connects that event to processing?

**Reasoning:** Power Apps supplies the business interface. Power Automate links approval to a Databricks action, while Databricks remains responsible for the recalculation workload.

::: zone-end
