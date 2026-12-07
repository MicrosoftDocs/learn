After you train a machine learning model, you apply it to new data to generate predictions. In Microsoft Fabric, batch scoring lets you process a dataset and save its predictions for further analysis.

## Understand the data science process

A data science project commonly includes the following phases:

:::image type="content" source="../media/data-science-process.png" alt-text="Diagram showing problem definition, data collection, data preparation, model training, and prediction generation.":::

1. **Define the problem**: Work with business users and analysts to decide what the model predicts and how you measure success.
1. **Get the data**: Identify data sources and make the data available in a lakehouse.
1. **Prepare the data**: Explore, clean, and transform the data in a notebook.
1. **Train the model**: Compare algorithms and hyperparameters, and track your experiments with MLflow.
1. **Generate predictions**: Apply a trained model to new data and evaluate the results.

For example, you might score customer records each night to identify customers at risk of leaving a service. You process the records together rather than respond to an individual request as it arrives.

## Follow the batch scoring workflow

In this module, you log a model with a signature that describes its inputs and outputs, and register a model version in your Fabric workspace. You prepare new data with the same features and transformations as the training data, apply the registered version with PREDICT, and save the scored data to a Delta table.

The examples use a regression model with one numeric prediction per row. The same workflow of checking the model signature, selecting a version, and validating the scored output applies to other supported batch scoring models.

Batch scoring doesn't require you to activate an online endpoint. Fabric also offers [real-time model endpoints (preview)](/fabric/data-science/model-endpoints) for request-response predictions, but endpoint serving is separate from the batch workflow in this module.
