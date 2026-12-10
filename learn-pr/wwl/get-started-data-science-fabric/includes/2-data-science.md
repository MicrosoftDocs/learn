A data science project starts with a question, such as how much bread a supermarket needs next week. The question guides the data you collect, the machine learning task you choose, and how you evaluate the results.

## Explore common machine learning models

Machine learning models identify patterns in training data. Common machine learning tasks include:

:::image type="content" source="../media/machine-learning-tasks.png" alt-text="Diagram of the four common types of machine learning models.":::

1. **Classification**: Predict a category, such as whether a customer is likely to stop shopping at a store.
1. **Regression**: Predict a numerical value, such as the price of a product.
1. **Clustering**: Group similar data points, such as customers with similar purchasing patterns.
1. **Forecasting**: Predict future values from time-series data, such as bread sales for the coming week.

For the supermarket's stock-planning problem, forecasting is appropriate because the order of sales observations over time matters. A different business question, such as grouping customers by shopping behavior, calls for a different task.

## Understand the data science process

To train a machine learning model, the process commonly involves the following steps:

:::image type="content" source="../media/data-science-process.png" alt-text="Diagram of sequential steps in the data science process.":::

1. **Define the problem**: Work with business users and analysts to decide what the model predicts and how to measure success.
1. **Get the data**: Identify relevant data sources and obtain permission to access them. Use existing lakehouse data or ingest data from other sources.
1. **Prepare the data**: Explore the data, identify quality issues, and clean or transform it for modeling.
1. **Train the model**: Compare algorithms and training settings. Evaluate models on data separate from their training data, and track the results with MLflow.
1. **Generate insights**: Apply the selected model to new data through batch scoring or real-time predictions, and share the results with business users.

This process is iterative. For example, if your forecast performs poorly during holiday periods, you might revisit the available data or the features used during training.

In Fabric, notebooks support data preparation and model training with open-source libraries. Data Wrangler generates preparation code through a visual interface, and AutoML generates notebooks that compare models. Experiments help you review the results before you select a model for scoring.

For more information about the tools available at each stage, see [Data Science in Microsoft Fabric](/fabric/data-science/data-science-overview).
