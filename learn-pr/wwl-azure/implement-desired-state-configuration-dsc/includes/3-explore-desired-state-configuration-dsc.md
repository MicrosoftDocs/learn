**Desired State Configuration (DSC)** is a configuration management approach that you can use for configuration, deployment, and management of systems to ensure that an environment is maintained in a state that you specify (**defined state**) and doesn't deviate from that state.

**DSC** helps eliminate **configuration drift** and ensures the state is maintained for compliance, security, and performance.

## What is Windows PowerShell DSC?

**Windows PowerShell DSC** is a management platform in **PowerShell** that provides desired state configuration capabilities for Windows machines. The configuration scripts, resources, and **Local Configuration Manager (LCM)** discussed in this module use this model.

Legacy **DSC for Linux** also existed, but it's no longer supported. Support for Linux machines in Azure Automation DSC retired on September 30, 2023. Don't interpret the Windows PowerShell examples in this module as a supported Linux onboarding procedure.

Modern **Microsoft DSC** is a separate, cross-platform implementation that runs on Linux, macOS, and Windows. It uses JSON or YAML configuration documents and runs as a command rather than a built-in LCM service. Its configuration documents aren't interchangeable with the PowerShell configuration scripts shown here.

For more information, visit [Microsoft DSC overview](/powershell/dsc/overview?view=dsc-3.0&preserve-view=true).

## DSC components

The **Windows PowerShell DSC** model consists of three primary components:

### Configurations

**Configurations** are declarative **PowerShell** scripts that define instances of resources and their desired settings. Running a configuration script generates node configuration files. Applying those files to a target node is a separate step.

DSC resources should be **idempotent:** Applying the same desired state repeatedly shouldn't introduce further changes once that state is reached.

### Resources

**Resources** contain the code that puts and keeps the target of a configuration in the specified state. **Resources** are in **PowerShell modules** and can be written to a model as generic as a file or a **Windows** process or as specific as a **Microsoft Internet Information Services (IIS)** server or a VM running in **Azure**.

### Local Configuration Manager (LCM)

The **Local Configuration Manager (LCM)** runs on the target Windows nodes. It processes configurations and invokes resources to evaluate the node's state. Depending on its configured mode, the LCM can reapply the configuration when drift is detected. Automatic correction depends on the LCM settings; authoring a configuration alone doesn't enable it.

## DSC implementation methods

There are two deployment modes in the **Windows PowerShell DSC** model:

### Push mode

**Push mode:** A user actively applies a configuration to a target node and pushes out the configuration. This method is useful for testing and immediate configuration application.

### Pull mode

**Pull mode:** Pull clients are automatically configured to get their desired state configurations from a remote pull service. This remote pull service is provided by a **pull server** that acts as central control and manager for the configurations, ensures that nodes conform to the desired state, and reports on their compliance status.

The **pull server** can be set up as an **SMB-based pull server** or an **HTTPS-based server**. **HTTPS-based pull server** uses the **Open Data Protocol (OData)** with the **OData Web service** to communicate using **REST APIs**. This is the preferred model, as it can be centrally managed and controlled. The following diagram provides an outline of the workflow of **DSC pull mode:**

Azure Automation State Configuration provides a managed pull server, but the service will retire on September 30, 2027. Plan the transition to [Azure Machine Configuration](/azure/governance/machine-configuration/overview) rather than treating that service as a long-term destination for new deployments.

:::image type="content" source="../media/dsc2-6e218006.png" alt-text="Diagram showing DSC pull mode with clients requesting configurations from pull server.":::
