After you compare training runs, you register a suitable model for reuse. MLflow packages the model and its dependencies, while a Fabric ML model item organizes registered versions.

## Understand the logged model package

Logging only parameters and metrics doesn't necessarily save a trained model. Autologging with model logging enabled, or an explicit flavor-specific call such as `mlflow.sklearn.log_model()`, creates a model package.

The package's **`MLmodel` file** describes how compatible tools load and use the model. Depending on the flavor and logging options, the package includes:

- **Flavors** that describe supported loading interfaces, such as `sklearn` and `python_function`.
- **Model files**, such as `model.pkl` for a serialized scikit-learn estimator.
- **Environment files**, such as `conda.yaml`, `python_env.yaml`, and `requirements.txt`, that describe dependencies.
- **A signature**, when you log one, that defines the input and output schema.
- **An input example**, when you log one, that illustrates valid input.

The exact files and metadata vary by framework and MLflow version. The `model_uuid` field identifies a logged model, not a registered model name or version. A `run_id` associates model metadata with its source run. Configure signatures and dependencies when you log the model rather than editing the generated `MLmodel` file.

In an MLflow 2 workflow, `artifact_path="model"` stores the package under the run's `model` artifact path. MLflow 3 represents the logged model as a **LoggedModel** entity linked to the run, rather than only as a run artifact folder. Don't assume every model appears in an identical folder layout.

## Register a model in your workspace

An **ML model item** in Fabric contains **registered model versions**. Registration creates a named model if it doesn't exist, or adds a version to an existing model. It doesn't retrain the model.

Continue with the candidates from the previous unit. Select the higher held-out R-squared score from those two candidates, and register its model URI:

```python
best_candidate = max(candidates, key=lambda candidate: candidate["test_r2"])
model_version = mlflow.register_model(
    model_uri=best_candidate["model_uri"],
    name="diabetes-model",
)
print(f"Registered model: {model_version.name}, version: {model_version.version}")
```

Use the URI returned by `log_model()` instead of guessing an artifact location. In MLflow 2, a run-relative URI such as `runs:/<run-id>/model` identifies the package logged at `artifact_path="model"`. A registered version uses a different URI, `models:/<model-name>/<version>`.

You also register models through the Fabric user interface:

- In the MLflow 2 experiment experience, open a run with a logged model, select **Save** in **Save run as model**, and choose the model artifact folder.
- In the MLflow 3 experience, open a LoggedModel and select **Register model**.

In either experience, choose a new ML model or add a version to an existing model. Logging a model doesn't automatically register a version unless you explicitly request registration. See [Machine learning models in Fabric](/fabric/data-science/machine-learning-model) and [Register a LoggedModel](/fabric/data-science/mlflow-3-overview#register-a-loggedmodel).

## Reuse the correct version and schema

Open the ML model item to inspect a version's source run, parameters, metrics, signature, and files. Compare versions using the same evaluation data and metric definitions. Select a version based on your task's requirements, not only its creation time.

Use the version returned by registration when you load a model:

```python
model_uri = f"models:/{model_version.name}/{model_version.version}"
loaded_model = mlflow.pyfunc.load_model(model_uri)
sample_predictions = loaded_model.predict(X_test.head(3))
print(sample_predictions)
```

This version-specific URI avoids assuming that version `1` exists or that the newest version is the one you validated. A model registered from these examples expects the ten named, lowercase numeric columns from `load_diabetes(as_frame=True)`, including the dataset's scaled feature values. Preserve the same names, types, and preprocessing when you generate predictions. A model trained from different source data or NumPy arrays can have a different signature even if it predicts the same label.

The output signature inferred from `model.predict(X_train)` describes one double-valued tensor, and the loaded model returns a one-dimensional array. This unit demonstrates local MLflow loading, not a batch-scoring handoff. The batch-prediction lesson trains and registers its own model version with a named output column and uses that returned version. The shared `diabetes-model` name doesn't imply identical signatures or interchangeable versions.
