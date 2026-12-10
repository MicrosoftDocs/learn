In this exercise, you train and register a regression model, prepare scoring data in a lakehouse, and save batch predictions. You use sample data to predict a numeric measure of diabetes progression.

## Prepare your workspace

You need access to a workspace assigned to a **paid Fabric capacity or a Fabric trial capacity**, plus permissions to create the workspace and the notebook, lakehouse, experiment, and model in the lab. A Fabric-enabled tenant is required. You don't need a legacy Fabric preview setting or an active real-time model endpoint.

For trial eligibility and setup, see [Try Microsoft Fabric for free](/fabric/fundamentals/fabric-trial). Use a compatible Fabric notebook environment with the libraries required by the lab. You don't need an MLflow 3 upgrade for this exercise.

Open the exercise instructions. Attach the exercise lakehouse to your notebook before you run the training cells. If you attach it later and restart the session, rerun the setup, training, and registration cells to restore their variables.

[![Open the batch prediction exercise instructions.](../media/launch-exercise.png)](https://go.microsoft.com/fwlink/?linkid=2260358&azure-portal=true)

## Use matching model and scoring settings

The linked exercise uses **unscaled measurements with uppercase feature names**, unlike the lowercase, standardized scikit-learn features in the preceding units. Keep the lab's own training data, feature names, and input types together. Don't score its raw measurements with the model from the inline examples.

Apply the following adjustments to the linked instructions:

1. In the training cell, use a `double` output signature because `DecisionTreeRegressor.predict` returns floating-point values. Replace the output schema, signature creation, and model logging statements inside the run with:

    ```python
    output_schema = Schema([ColSpec("double")])
    signature = ModelSignature(inputs=input_schema, outputs=output_schema)
    model_info = mlflow.sklearn.log_model(
        model, artifact_path="model", signature=signature
    )
    ```

1. In the registration cell, register the exact artifact returned by logging instead of searching for the newest experiment run:

    ```python
    mv = mlflow.register_model(model_info.model_uri, "diabetes-model")
    print(mv.name, mv.version)
    ```

1. Create the lab's test table with its specified input types. Then replace the scoring cell with the following code. It reads the saved test table, uses the returned model version rather than assuming version `1`, and saves the predictions to a separate table:

    ```python
    from synapse.ml.predict import MLFlowTransformer

    df_test = spark.table(table_name)
    batch_model = MLFlowTransformer(
        inputCols=["AGE", "SEX", "BMI", "BP", "S1", "S2", "S3", "S4", "S5", "S6"],
        outputCol="prediction",
        modelName=mv.name,
        modelVersion=int(mv.version),
    )
    scored_df = batch_model.transform(df_test)
    output_table = f"{table_name}_predictions"
    scored_df.write.format("delta").mode("overwrite").saveAsTable(output_table)
    display(spark.table(output_table))
    ```

1. Inspect the new output table rather than the input table. Confirm that it contains the feature columns and one numeric `prediction` per input row. Follow the lab's cleanup instructions when you finish, and delete only resources you create for the exercise.
