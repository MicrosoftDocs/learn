[Notebooks](/fabric/data-engineering/how-to-use-notebook) combine executable code, results, visualizations, and explanatory Markdown in one document. You can use a notebook to inspect a dataset, test an assumption, and explain what the results mean without switching tools.

For example, when you investigate customer loyalty data, you can place the question in a Markdown cell, load the data in a code cell, and display a chart below it. Keeping the explanation beside the code helps colleagues understand and reproduce your analysis.

## Choose a notebook kernel

The kernel determines how your code runs. Fabric supports Python, Spark, and T-SQL kernels. For data exploration, two common choices are:

- **Python:** Runs Python on a single machine. Use it for pandas-based analysis when the data fits in memory and you don't need Spark APIs.
- **Spark:** Supports distributed data processing and lakehouse integration. Its supported languages include PySpark (Python), Spark SQL, Scala, and SparkR.

Use a **Spark notebook with PySpark (Python)** for the lakehouse examples in this module. You can also use pandas, NumPy, seaborn, and scikit-learn in a PySpark notebook. Using these Python libraries doesn't automatically distribute their operations across Spark executors.

For more information, see [Choose a notebook kernel in Microsoft Fabric](/fabric/data-engineering/fabric-notebook-selection-guide).

## Create and explore a notebook

From your Fabric workspace, use the new-item creation experience to create a **Notebook**. You can also import an existing notebook or create one from a lakehouse. Confirm that the notebook uses the Spark kernel and that your code cells use PySpark.

The notebook contains several areas you use during exploration:

1. **Toolbar and menus:** Manage cells, run code, stop sessions, and configure the notebook.
1. **Lakehouse explorer:** Attach a new or existing lakehouse and browse its tables and files. Set a default lakehouse when your code uses relative Spark paths.
1. **Code and Markdown cells:** Run transformations and document the questions, assumptions, and conclusions behind them.
1. **Cell output:** Inspect tables, charts, and errors immediately below the code.

You can generate loading code by dragging a supported file or table from the lakehouse explorer into a code cell. Inspect the generated path and API before running it.

:::image type="content" source="../media/2-code-snippet.gif" alt-text="Animation of dragging a lakehouse file into a notebook to generate loading code.":::

Code completion and syntax highlighting help you write code. The variable explorer also lets you inspect variables defined in the current PySpark session.

:::image type="content" border="false" source="../media/2-variable-explorer.png" alt-text="Screenshot of variable names, types, and values in the notebook variable explorer.":::

Run cells in order when they depend on earlier results. For example, a chart cell needs the DataFrame created by the loading cell. Restarting a session clears its in-memory state, so rerun the cells that create the required variables.

## Manage libraries and dependencies

Fabric Spark runtimes include many data science libraries. Check the runtime's installed packages before adding or upgrading a dependency.

### Use an environment item for reusable configuration

An [environment item](/fabric/data-engineering/create-and-use-environment) defines the Spark runtime, compute settings, and libraries for notebooks and Spark job definitions. To share a repeatable configuration:

1. Create an environment in the workspace.
1. Add the required public or custom libraries.
1. Publish the environment, using Full mode for a stable library snapshot.
1. Attach the environment to the notebook before starting its Spark session.

A workspace administrator can also set an environment as the workspace default. The former workspace **Library management** feature is no longer the place to install libraries. For current options, see [Manage libraries in Fabric environments](/fabric/data-engineering/environment-manage-library).

### Use inline installation for an interactive session

For a one-time experiment, use `%pip` in a notebook cell. For example, if scikit-learn isn't available in the selected runtime, install its distribution by its package name:

```python
%pip install scikit-learn
```

In a subsequent cell, import the library by its Python module name:

```python
from sklearn.decomposition import PCA
```

The distribution name is `scikit-learn`, but the import name is `sklearn`.

> [!IMPORTANT]
> Inline installations apply only to the current session. Python library changes restart the interpreter and clear previously defined variables, so put installation cells before imports and analysis. Prefer a published environment for shared or scheduled workloads. Inline installation is disabled by default in pipeline runs.

For details and execution-mode restrictions, see [Manage Apache Spark libraries](/fabric/data-engineering/library-management).

## Collaborate and review coding assistance

With appropriate permissions, colleagues can edit the same notebook and see each other's changes. Use this capability for pair programming and reviewing an analysis. Share the notebook's code and explanations, but don't assume that sharing a document also reproduces every in-memory variable in another session.

[Copilot in notebooks (preview)](/fabric/data-engineering/copilot-notebooks-overview) can help generate code, explain results, and diagnose errors. It requires an eligible capacity and tenant configuration. Review generated code, verify column names and library calls, and check the results against your data before accepting a suggestion. Copilot is optional and isn't required for this module's exercise.

For more notebook features, see [Develop and execute Fabric notebooks](/fabric/data-engineering/author-execute-notebook).
