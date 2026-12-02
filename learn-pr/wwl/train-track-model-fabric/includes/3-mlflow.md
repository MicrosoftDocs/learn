You use MLflow to record how you train a model and how it performs. Fabric integrates MLflow tracking with experiment items in your workspace.

## Organize training with experiments and runs

An **experiment** groups related training attempts for a prediction task. A **run** records one execution of your code, including its parameters, metrics, and output files, which are called artifacts. You control run boundaries with `mlflow.start_run()`.

Fabric notebook runtimes include MLflow and configure tracking for your workspace. Set an experiment before you start the runs that you want to compare:

```python
import mlflow
import mlflow.sklearn

experiment_name = "diabetes-training"
experiment = mlflow.set_experiment(experiment_name)
```

`set_experiment()` selects an existing experiment or creates it if the name doesn't exist. Group models for the same task under one experiment so you can compare their results. For more information, see [Machine learning experiments in Fabric](/fabric/data-science/machine-learning-experiment).

## Choose automatic or explicit logging

Fabric enables **autologging** by default unless your workspace or session configuration disables it. Supported framework integrations record parameters, metrics, and model packages when you train a model. The exact values depend on the framework and its supported version.

When you combine autologging with runs that you create explicitly, set `mlflow.autolog(exclusive=False)` so automatic logging also captures information in those runs. Alternatively, disable autologging and log the information explicitly, as in the following example. See [Autologging in Data Science](/fabric/data-science/mlflow-autologging) for configuration details.

Use the appropriate API for each kind of information:

- `mlflow.log_param()` or `mlflow.log_params()` records configuration values, such as an algorithm name or maximum tree depth.
- `mlflow.log_metric()` or `mlflow.log_metrics()` records numeric evaluation results.
- `mlflow.log_artifact()` uploads a local file, such as a saved chart.
- A framework-specific method, such as `mlflow.sklearn.log_model()`, logs the trained model package. There isn't a generic top-level `mlflow.log_model()` function for these models.

Continue with the data split from the previous unit. This example trains two regressors in separate runs, logs their held-out scores, and keeps the model URIs returned by MLflow:

```python
from mlflow.models import infer_signature
from sklearn.linear_model import LinearRegression
from sklearn.metrics import r2_score
from sklearn.tree import DecisionTreeRegressor

mlflow.autolog(disable=True)
candidates = []
estimators = [
    ("LinearRegression", LinearRegression()),
    ("DecisionTreeRegressor", DecisionTreeRegressor(max_depth=5, random_state=0)),
]

for estimator_name, model in estimators:
    with mlflow.start_run(run_name=estimator_name) as run:
        model.fit(X_train, y_train)
        predictions = model.predict(X_test)
        test_r2 = r2_score(y_test, predictions)

        mlflow.log_param("estimator", estimator_name)
        mlflow.log_params(model.get_params())
        mlflow.log_metric("test_r2", test_r2)
        model_info = mlflow.sklearn.log_model(
            sk_model=model,
            artifact_path="model",
            signature=infer_signature(X_train, model.predict(X_train)),
            input_example=X_train.head(3),
        )
        candidates.append(
            {"model_uri": model_info.model_uri, "test_r2": test_r2}
        )
```

The **signature** describes the expected input and output schema. The input example illustrates that schema. Only log examples that you're authorized to store, because these rows become part of the model package.

`test_r2` measures performance on held-out data, unlike a training metric. Both runs use the same split, so the scores provide a consistent comparison. The `candidates` list retains the exact model URIs for registration in the next unit.

## Search and compare tracked runs

Use the Fabric experiment page to inspect runs, or query them in a notebook. For example, list up to two active experiments and retrieve your experiment by name:

```python
experiments = mlflow.search_experiments(max_results=2)
for exp in experiments:
    print(exp.name)

exp = mlflow.get_experiment_by_name(experiment_name)
print(exp.experiment_id)
```

Search runs in that experiment, ranked by the held-out metric:

```python
runs = mlflow.search_runs(
    experiment_ids=[exp.experiment_id],
    order_by=["metrics.test_r2 DESC"],
    max_results=10,
)
print(runs[["run_id", "params.estimator", "metrics.test_r2"]])
```

This query returns up to ten runs, with higher held-out R-squared scores first. You choose acceptance criteria for your task. By default, `search_runs()` orders runs by their start time in descending order, not by model quality.

To find a particular algorithm, filter a parameter that the example actually logs:

```python
tree_runs = mlflow.search_runs(
    experiment_ids=[exp.experiment_id],
    filter_string="params.estimator = 'DecisionTreeRegressor'",
    order_by=["start_time DESC"],
    max_results=2,
)
print(tree_runs[["run_id", "metrics.test_r2"]])
```

## Recognize the MLflow 3 tracking experience

MLflow 3 adds a **LoggedModel** entity linked to a source run. In an upgraded Fabric workspace, use the **ML experiment** view for these traditional machine learning workflows. The experiment's **Logged Models** section and the run's **Logged models** tab expose these entities.

MLflow 3 requires the enhanced workspace tracking experience and compatible MLflow and Fabric integration packages. Follow the current [MLflow 3 prerequisites](/fabric/data-science/mlflow-3-overview#prerequisites) and [tracking system upgrade guidance](/fabric/data-science/mlflow-upgrade) if you choose to adopt it.

Existing compatible MLflow 2 notebooks and runs remain supported. The example uses `artifact_path="model"` for compatibility with MLflow 2. MLflow 3 also accepts this parameter, although `name` is preferred for new MLflow 3 code. An upgrade isn't a prerequisite for the existing exercise, and a LoggedModel isn't the same as a registered model version.
