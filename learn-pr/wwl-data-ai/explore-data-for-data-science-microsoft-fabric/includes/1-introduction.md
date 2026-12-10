[Data science](/fabric/data-science/data-science-overview) uses scientific methods, algorithms, and tools to extract knowledge from structured and unstructured data.

In a data science project, exploratory data analysis (EDA) helps you understand patterns, spot anomalies, and check assumptions about the data before training a model.

The insights gained from EDA can guide data scientists in choosing the appropriate statistical or machine learning models that best fit the data. 

Microsoft Fabric notebooks combine code, explanations, and visualizations in the same document. You can use the results in a data science workflow and make prepared data available for downstream reporting, such as a Power BI report.

## Understand the data science process

Data exploration is a preliminary investigation of the data that sets the stage for all subsequent steps in the data science process.

:::image type="content" source="../media/1-data-science-process.png" alt-text="Diagram of sequential steps in the data science process.":::

1. **Define the problem**: Together with business users and analysts, decide on what the model should predict and when it's successful.
1. **Get the data**: Identify accessible sources. Use lakehouse files and tables, or supported OneLake shortcuts when copying the source data isn't necessary.
1. **Prepare the data**: Explore the data in a notebook. Clean and transform it based on data quality findings and the model's requirements.
1. **Train the model**: Choose an algorithm and hyperparameter values based on trial and error by tracking your experiments with MLflow.
1. **Generate insights**: Use model batch scoring to generate the requested predictions.

In this module, you choose a notebook kernel and load data for exploration. You use Python to inspect distributions, identify missing values, and explore relationships with correlation and principal component analysis (PCA). You also create visualizations and distinguish an exploratory observation from evidence that supports a modeling decision.
