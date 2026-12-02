In this exercise, you train regression models in a Fabric notebook, compare their results in an MLflow experiment, and register a model.

## Before you begin

You need access to a workspace on a paid or trial Fabric capacity and permission to create notebooks, experiments, and models. For trial setup, see [Fabric trial capacity](/fabric/fundamentals/fabric-trial). Fabric preview access isn't a requirement.

The exercise uses scikit-learn and MLflow from the notebook runtime. You don't need to upgrade to MLflow 3 to complete it. If you choose MLflow 3, first complete its [workspace and package prerequisites](/fabric/data-science/mlflow-3-overview#prerequisites).

## Train and compare models

Open the exercise and use the following adjustments to evaluate held-out performance and accommodate either tracking experience:

1. Follow the exercise through the data split. Its source data uses uppercase feature names and NumPy arrays. This differs from the lowercase pandas features in this module's earlier examples, so keep the exercise's own data-loading and splitting cells together.
1. Replace the two model-training cells with the following code. It uses explicit logging so it doesn't depend on workspace autologging settings:

    ```python
    import mlflow
    import mlflow.sklearn
    from mlflow.models import infer_signature
    from sklearn.linear_model import LinearRegression
    from sklearn.metrics import r2_score
    from sklearn.tree import DecisionTreeRegressor

    mlflow.set_experiment("experiment-diabetes")
    mlflow.autolog(disable=True)
    lab_candidates = []
    for estimator_name, model in [
        ("LinearRegression", LinearRegression()),
        ("DecisionTreeRegressor", DecisionTreeRegressor(max_depth=5, random_state=0)),
    ]:
        with mlflow.start_run(run_name=estimator_name):
            model.fit(X_train, y_train)
            test_r2 = r2_score(y_test, model.predict(X_test))
            mlflow.log_param("estimator", estimator_name)
            mlflow.log_params(model.get_params())
            mlflow.log_metric("test_r2", test_r2)
            model_info = mlflow.sklearn.log_model(
                model,
                artifact_path="model",
                signature=infer_signature(X_train, model.predict(X_train)),
                input_example=X_train[:3],
            )
            lab_candidates.append(
                {"model_uri": model_info.model_uri, "test_r2": test_r2}
            )
    ```

1. In the exercise's comparison chart, replace each occurrence of `metrics.training_r2_score` with `metrics.test_r2`. In the Fabric experiment page, compare **test_r2** rather than a training metric. Both models use the same held-out split.
1. Replace the exercise's **Save the model** steps with this cell to register the higher-scoring candidate. The returned URI identifies the logged model in either supported MLflow workflow:

    ```python
    best_lab_candidate = max(
        lab_candidates, key=lambda candidate: candidate["test_r2"]
    )
    lab_model_version = mlflow.register_model(
        best_lab_candidate["model_uri"], "model-diabetes"
    )
    print(lab_model_version.name, lab_model_version.version)
    ```

1. Open **model-diabetes** in your workspace and inspect the registered version and its source run. In the MLflow 3 interface, inspect the experiment's **Logged Models** section as well. A LoggedModel and a registered version are distinct entities.
1. Follow the exercise's instructions to save your notebook and stop the Spark session. Delete the exercise workspace only when you no longer need its models or other items.

The lab's registered **model-diabetes** expects the ten source features in the array order `AGE`, `SEX`, `BMI`, `BP`, `S1`, `S2`, `S3`, `S4`, `S5`, and `S6`. It isn't interchangeable with **diabetes-model** from the earlier lowercase, scaled DataFrame examples. Check the signature and reproduce the training preprocessing before you score new data.

[Open the exercise: Train and track machine learning models with MLflow](https://go.microsoft.com/fwlink/?linkid=2260159)
