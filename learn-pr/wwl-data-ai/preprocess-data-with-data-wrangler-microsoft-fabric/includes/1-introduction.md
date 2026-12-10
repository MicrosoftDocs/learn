Data preprocessing addresses data quality issues and prepares features for modeling. [Data Wrangler](/fabric/data-science/data-wrangler) provides a visual interface that generates code for these tasks in Microsoft Fabric notebooks.

## Connect exploration to preparation

Exploratory data analysis (EDA) helps you identify patterns, anomalies, and data quality problems. Use those findings to choose preprocessing steps, such as handling missing values, encoding categories, and scaling numerical features.

For example, when you prepare house data, you might find missing construction years, categories stored as text, and features with different numerical ranges. Data Wrangler helps you preview changes, inspect the generated code, and export reusable steps. You still need to validate whether those choices suit the model and the prediction problem.

## Understand the data science process

Data preparation is one part of a [data science workflow](/fabric/data-science/data-science-overview):

:::image type="content" source="../media/1-data-science-process.png" alt-text="Diagram of sequential steps in the data science process.":::

1. **Define the problem**: Together with business users and analysts, decide on what the model should predict and when it's successful.
1. **Get the data**: Identify accessible sources, including lakehouse files and tables.
1. **Prepare the data**: Explore the data in a notebook and select transformations based on data quality and model requirements.
1. **Train the model**: Evaluate algorithms and hyperparameters with an appropriate validation strategy, and track experiments with MLflow.
1. **Generate insights**: Use model batch scoring to generate the requested predictions.

In this module, you open pandas and Spark DataFrames in Data Wrangler, interpret sample-based profiles, handle missing values, and transform features. You also review and execute generated code, and identify the additional checks needed to reuse transformations consistently for training and scoring.
