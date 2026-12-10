With a registered model version and prepared features, you can generate batch predictions with PREDICT. In Microsoft Fabric, you can write the scoring code yourself or generate it from the model's item page.

## Generate scoring code with the wizard

The guided experience helps you map table columns to a model's signature:

1. Open the intended model version in your Fabric workspace.
1. From **Apply this version**, select **Apply this model in wizard**.
1. Select the input table from a lakehouse in the current workspace.
1. Map source columns to all required model inputs, and verify that the data types match.
1. Specify a new output table and names for the prediction columns.
1. Configure the generated notebook, review the settings, and select **Create notebook**.

The wizard generates code. You still need to run the notebook to produce predictions. Review its model version, column mappings, destination, and write mode before you run it.

Alternatively, select **Copy code to apply** from **Apply this version** and customize the template in an existing notebook. For the complete guided procedure, see [Model scoring with PREDICT](/fabric/data-science/model-scoring-predict).

## Apply a specific model version

Continue the earlier example with the prepared Spark DataFrame `df` and the model version returned in `registered_model`. Create an `MLFlowTransformer` with these parameters:

- `inputCols`: The ordered feature column names passed to the model.
- `outputCol`: The name of the new column that contains predictions.
- `modelName`: The registered model's name in the Fabric workspace.
- `modelVersion`: The specific registered version to apply.

```python
from synapse.ml.predict import MLFlowTransformer

batch_model = MLFlowTransformer(
    inputCols=feature_columns,
    outputCol="prediction",
    modelName=registered_model.name,
    modelVersion=int(registered_model.version),
)
scored_df = batch_model.transform(df)
scored_df.select("row_id", "prediction").show(5)
```

Use the singular parameter `outputCol`, not `outputCols`. The model's signature describes the prediction output. For this single-output regression model, each row receives one numeric prediction. `row_id` stays in the output but isn't passed to the model as a feature.

The call to `transform` returns a new DataFrame. It doesn't add predictions to the original `df`. Keep the returned `scored_df` for validation and storage. Confirm that the output contains the expected rows and that the predictions are numeric before you use them downstream.

The notebook needs a compatible runtime and the model's required libraries. Don't assume that a custom library used during training is present in every scoring session. Configure additional dependencies in a Fabric environment when necessary. See [Manage Apache Spark libraries](/fabric/data-engineering/library-management).

## Save the scored DataFrame

Save the returned DataFrame, including its features, row identifiers, and predictions, to a different Delta table from the input:

```python
output_table = "diabetes_batch_predictions"
scored_df.write.format("delta").mode("overwrite").saveAsTable(output_table)
saved_predictions = spark.table(output_table)
saved_predictions.select("row_id", "prediction").show(5)
```

This example uses `overwrite` to replace the demonstration output on each run. Use `append` only when you intend to add rows and have a strategy to avoid duplicate batches. Don't overwrite a table that the same scoring query reads as its input.

The output table is ready for downstream analysis, such as a Power BI report. For a repeatable batch job, retain the input batch identity and the model name and version alongside the scoring results.

Batch scoring doesn't require an active real-time endpoint. [Model endpoints (preview)](/fabric/data-science/model-endpoints) address request-response serving and aren't part of this table-scoring procedure.
