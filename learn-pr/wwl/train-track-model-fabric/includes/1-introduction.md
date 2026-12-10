You train machine learning models in Microsoft Fabric notebooks and use MLflow to track how you train and evaluate them. For example, you compare regression models that predict a quantitative measure of diabetes progression.

## Understand the data science process

A data science project commonly includes the following phases:

:::image type="content" source="../media/data-science-process.png" alt-text="Diagram of sequential steps in the data science process.":::

1. **Define the problem**: Agree with business users and analysts on the prediction task and success criteria.
1. **Get the data**: Access relevant data, for example from a lakehouse.
1. **Prepare the data**: Explore, clean, and transform the data for the model. Reserve held-out data for evaluation.
1. **Train the model**: Compare algorithms and hyperparameters, which are model configuration values, and track your results with MLflow.
1. **Generate predictions**: Register a suitable model and apply it to new data.

In this module, you train and evaluate models with Python, compare experiment runs, and register a model in your workspace. You also distinguish the experiment and run tracking structure from MLflow 3 LoggedModels and registered model versions.
