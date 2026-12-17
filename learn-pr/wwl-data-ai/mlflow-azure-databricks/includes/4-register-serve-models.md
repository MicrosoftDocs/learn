
Model registration allows MLflow and Azure Databricks to keep track of models; which is important for two reasons:

- Registering a model makes it available for deployment. Registration doesn't create an endpoint or run batch or streaming inference by itself.
- Registering a model allows you to create new versions of that model over time; giving you the opportunity to track model changes and even perform comparisons between different historical versions of models.

## Registering a model

With MLflow 3, you can log a trained model as part of an experiment run. For Models in Unity Catalog, include a model signature that describes the inputs and outputs. In this example, `model` is a trained Spark model and `signature` is its MLflow model signature. Replace the example volume path with a Unity Catalog volume where you have write access. MLflow uses it for temporary Spark model files.

```python
import mlflow.spark

temp_path = "/Volumes/my_catalog/my_schema/my_volume/mlflow-tmp"

with mlflow.start_run():
    mlflow.spark.log_model(
        spark_model=model,
        artifact_path="my_model",
        signature=signature,
        dfs_tmpdir=temp_path,
    )
```

When you review the experiment run, you can open the associated logged model and register it.

To register the model during logging, pass a three-part `catalog.schema.model` name as `registered_model_name`. Use an existing catalog and schema where you have permission to create a model.

```python
mlflow.set_registry_uri("databricks-uc")

with mlflow.start_run():
    mlflow.spark.log_model(
        spark_model=model,
        artifact_path="my_model",
        signature=signature,
        dfs_tmpdir=temp_path,
        registered_model_name="my_catalog.my_schema.my_model",
    )
```

You can register multiple versions of a model, enabling you to compare the performance of model versions over a period of time before moving all client applications to the best performing version.

## Using a model for inferencing

The process of using a model to predict labels from new feature data is known as *inferencing*. You can use MLflow in Azure Databricks to make models available for inferencing in the following ways:

- Host the model as a real-time service with an HTTP endpoint to which client applications can make REST requests.
- Use the model to perform perpetual streaming inferencing of labels based on a delta table of features, writing the results to an output table.
- Use the model for batch inferencing based on a delta table, writing the results of each batch operation to a specific folder.

Use [Model Serving](/azure/databricks/machine-learning/model-serving/) to expose a supported model through an endpoint. For batch or streaming inference, load the registered model in your scoring code.
