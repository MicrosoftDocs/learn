
If you want to run an AutoML experiment as part of an automated machine learning operations (*ML Ops*) process, you can write code to configure and initiate an AutoML experiment.

The AutoML Python API provides `classify`, `regress`, and `forecast` methods for configuring an experiment. Run the example on compute with a runtime that includes AutoML, such as Databricks Runtime 17.3 LTS ML.

For example, the following code runs a classification AutoML experiment.

```python
from databricks import automl

# Get the training data
train_df = spark.sql("SELECT * FROM penguins")

# Configure and initiate the AutoML experiment
summary = automl.classify(train_df, target_col="Species",
                          primary_metric="precision", timeout_minutes=5)

# Get the best model
model_uri = summary.best_trial.model_path
```

> [!TIP]
> For supported parameters, see the [AutoML Python API reference](/azure/databricks/machine-learning/automl/automl-api-reference).
