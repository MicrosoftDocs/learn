Batch scoring depends on more than a table with familiar column names. You need feature values, data types, and preprocessing that match the registered model.

## Load data for scoring

PREDICT works with Spark DataFrames. A lakehouse Delta table provides a persistent source for repeated batch jobs and is the input source for the scoring wizard. You don't need to save every intermediate DataFrame to a table before you score it programmatically.

Continue the example from the previous unit by creating a Spark DataFrame from the held-out features. Keep the original pandas index as `row_id` so that you can associate predictions with source rows:

```python
df = spark.createDataFrame(X_test.reset_index(names="row_id"))
print(df.dtypes)
```

The dataset already contains standardized features. Don't replace them with raw measurements just because the names look similar. Don't include the target label or `row_id` in `feature_columns`, because neither is an input to this model.

For your own data, preserve a stable source identifier for downstream joins. Spark doesn't guarantee that a DataFrame retains its original row order, so row position isn't a reliable way to join predictions back to records.

## Align the feature schema with the signature

A column-based signature is useful for tabular data because it identifies each feature by name and type. A tensor-based signature describes array inputs instead. The expected signature comes from the registered model version, not from assumptions about the scoring table.

MLflow distinguishes between these common data types:

- **Boolean**: Logical values, such as `True` or `False`.
- **Datetime**: Date and time values.
- **Double**: 64-bit floating-point values.
- **Float**: 32-bit floating-point values.
- **Integer**: 32-bit signed integer values.
- **Long**: 64-bit signed integer values.
- **String**: Text values.

In particular, an integer inferred from Python values in a Spark DataFrame might be a `long`, rather than the `integer` a model expects. Verify types instead of relying on automatic inference.

For the model in this module, all ten features must be doubles. The following code checks for missing columns, casts the feature columns, and rejects null, not-a-number (NaN), or infinite values as a data-quality rule for this example. Other columns, such as `row_id`, stay in the DataFrame.

```python
from pyspark.sql import functions as F

missing_columns = set(feature_columns) - set(df.columns)
if missing_columns:
    raise ValueError(f"Missing features: {sorted(missing_columns)}")

invalid_features = F.lit(False)
for name in feature_columns:
    df = df.withColumn(name, F.col(name).cast("double"))
    value = F.col(name)
    invalid_features = (
        invalid_features
        | value.isNull()
        | F.isnan(value)
        | (F.abs(value) == float("inf"))
    )

if df.filter(invalid_features).limit(1).count():
    raise ValueError("Scoring features must contain finite, non-null numbers.")
```

A cast doesn't repair an invalid measurement or apply the model's training transformations. Depending on the Spark settings, an invalid cast either fails or produces a null that the check rejects. Resolve invalid records before you run the scoring job.

For models that use categories, missing-value replacements, or scaling, reuse the fitted training transformations. Don't fit new preprocessing parameters on each scoring batch. A compatible signature checks the interface, not whether the values have the intended meaning.

## Save prepared inputs to a Delta table

With a default lakehouse attached to the notebook, save the prepared features and identifier as a Delta table:

```python
input_table = "diabetes_batch_input"
df.write.format("delta").mode("overwrite").saveAsTable(input_table)
df = spark.table(input_table)
df.printSchema()
```

This example deliberately replaces the sample input table when you rerun it. For production data, choose a write mode and table name that preserve the records you need.

Table names avoid hard-coded OneLake storage paths. In a schema-enabled lakehouse, use the appropriate schema-qualified name when you need a table outside the default schema. See [Lakehouse schemas](/fabric/data-engineering/lakehouse-schemas). You can also ingest data into a lakehouse before you prepare it, as described in [Ingest data with Spark and Microsoft Fabric notebooks](/training/modules/ingest-data-with-spark-fabric-notebooks/).
