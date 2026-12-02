To generate batch predictions in Microsoft Fabric, you need a saved model and a clear description of the data it accepts. A model signature connects your training workflow to the new data you score.

## Describe the model's inputs and outputs

MLflow packages a model with an `MLmodel` metadata file, the model artifacts, and environment information. The **signature** in the metadata describes the expected inputs and outputs. A column-based signature records the names and types of tabular features. A tensor-based signature describes arrays.

For batch scoring with [PREDICT](/fabric/data-science/model-scoring-predict), you need a registered, MLflow-formatted model with a populated signature and a supported model flavor. For example, PREDICT supports scikit-learn models. It doesn't support models with multi-tensor inputs or outputs.

The signature describes a model's interface. It doesn't change the model's calculations or add data transformations. If you train on standardized features, you need the same standardization at scoring time. Log a fitted preprocessing-and-model pipeline when you want those transformations to travel with the model.

Autologging behavior depends on the framework and configuration. Rather than assume that every model has the signature you need, inspect the logged signature and provide one explicitly when appropriate.

## Log a named regression signature

Consider a model that predicts a numeric measure of diabetes progression. The following example uses the scikit-learn sample dataset as a pandas DataFrame. Its ten lowercase feature columns contain standardized double-precision values. The regression target is separate from the features.

Run the examples in this unit and the following two units in order in the same Fabric notebook. Use an attached default lakehouse for the table operations.

These examples are self-contained. They don't reuse a model from another module: you train and register the model here, then score the version returned by this registration. The name `diabetes-model` alone doesn't identify that version.

```python
import mlflow
import mlflow.sklearn
import pandas as pd
from mlflow.models import infer_signature
from sklearn.datasets import load_diabetes
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeRegressor

data = load_diabetes(as_frame=True)
X_train, X_test, y_train, y_test = train_test_split(
    data.data, data.target, test_size=0.30, random_state=0
)
feature_columns = X_train.columns.tolist()

mlflow.set_experiment("batch-diabetes-example")
mlflow.sklearn.autolog(log_models=False)
with mlflow.start_run() as run:
    regressor = DecisionTreeRegressor(max_depth=5, random_state=0)
    regressor.fit(X_train, y_train)
    signature = infer_signature(
        X_train,
        pd.DataFrame({"prediction": regressor.predict(X_train)}),
    )
    model_info = mlflow.sklearn.log_model(
        regressor,
        artifact_path="model",
        signature=signature,
        input_example=X_train.head(3),
    )
```

You disable automatic model logging so that you log one model with the intended signature yourself. Autologging still captures training information, such as parameters and metrics.

Because you train with a named DataFrame, `infer_signature` records the feature names: `age`, `sex`, `bmi`, `bp`, and `s1` through `s6`. All ten features have the MLflow type `double`. You infer the output from `regressor.predict`, rather than from the training labels, to describe what the model actually returns. Wrapping those predictions in a named DataFrame produces a column-based output signature instead of a tensor-based one.

This regressor returns a one-dimensional array for a batch, with one double-precision number for each row. Its column-based output signature is a single `double`, not an integer or an array-valued column. The batch array doesn't mean that each row's prediction is itself an array.

If you define a signature manually with `Schema`, `ColSpec`, and `ModelSignature`, use these same names and types. Changing only the metadata to accept different features doesn't retrain the model.

## Register the exact model artifact

A logged model belongs to the training workflow. Register it to create an ML model in the workspace or add a new version to an existing ML model. You can save the model from the experiment interface or use the MLflow API.

Use the URI returned by the logging call so that you register the intended artifact:

```python
registered_model = mlflow.register_model(
    model_uri=model_info.model_uri,
    name="diabetes-model",
)
print(registered_model.name, registered_model.version)
```

Keep the returned version for scoring. Don't assume that the version is `1`, because registering the model again creates another version. Avoid selecting the most recent experiment run by timestamp when you already have the exact model URI. Another notebook might create a newer run in the same experiment.

Inspect the registered version's signature and model files before you score new data. For more information about versions and model metadata, see [Machine learning models in Microsoft Fabric](/fabric/data-science/machine-learning-model).

> [!NOTE]
> These examples use MLflow 2-compatible logging. Existing MLflow 2 notebooks remain supported. MLflow 3 features require an upgraded tracking workspace and the documented notebook packages, but you don't need that upgrade just to complete this batch scoring workflow. See [MLflow 3 in Fabric Data Science](/fabric/data-science/mlflow-3-overview).
