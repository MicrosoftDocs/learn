
MLflow experiments allow data scientists to track training runs in a collection called an **experiment**. Experiment runs are useful for comparing changes over time or comparing the relative performance of models with different hyperparameter values.

## Running an experiment

If you haven't selected an experiment, starting a run from an Azure Databricks notebook uses its notebook experiment. Here's an example of starting a run in MLflow, logging two parameters, and logging one metric:

```python
with mlflow.start_run():
    mlflow.log_param("input1", input1)
    mlflow.log_param("input2", input2)
    # Perform operations here like model training.
    mlflow.log_metric("rmse", rmse)
```

To send runs to a different experiment, call `mlflow.set_experiment("/Workspace/Users/<your-user-name>/<experiment-name>")` before starting the run.

## Reviewing an experiment run

In the Azure Databricks portal, the **Experiments** page enables you to view details of each experiment run; including logged values for parameters, metrics, and other artifacts.

![Screenshot of the experiment run page.](../media/experiment-run.png)
