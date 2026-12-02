Data Wrangler displays summary statistics and column distributions for the selected sample. Use these results to investigate data quality and plan transformations, rather than assuming a sample describes the whole dataset.

## View summary statistics

Generate 500 simulated house records for this example. The values illustrate data exploration, not a validated relationship between house features and prices.

```python
import pandas as pd
import numpy as np

np.random.seed(0)
size = 500

data = {
    'Size': np.random.randint(1000, 4001, size, dtype=int) // 10 * 10,
    'Bedrooms': np.random.choice([2, 4, 3, 2, 1], size),
    'YearBuilt': np.random.randint(1980, 2021, size),
    'Price': np.random.normal(loc=110000, scale=20000, size=size),
    'Type': np.random.choice(['Single Family', 'Townhouse', 'Condo', 'Duplex'], size)
}

df = pd.DataFrame(data)
```

After the cell finishes, open **Data Wrangler** from the notebook **Home** tab and select `df`.

For numerical columns, inspect the histogram, missing-value counts, unique values, and minimum and maximum values. For categorical columns, inspect the distribution of categories. Column statistics and visualizations depend on the data type, so check that numeric measurements aren't stored as text.

The **Summary** panel provides detailed descriptive statistics and dynamically updates as you select different columns in the grid.

All 500 rows in this example fit in the default sample. For a larger DataFrame, use **Choose custom sample** to compare samples. A sample with no missing values doesn't prove that the full dataset has none.

For Spark inputs, the grid profiles a pandas sample. Validate full-data counts and aggregates in Spark before you make decisions about the whole population.

## Group and aggregate data

To compare average prices by house type, find **Group by column and aggregate** in the **Operations** panel. Group by `Type`, choose `Price` as the value column, and select the mean aggregation.

Inspect the preview and the generated code. Aggregation changes the level of detail: instead of one row per house, the result has one row per house type. Don't substitute that result for the original house-level training records unless the modeling problem calls for it.

Select **Apply** to add the operation to **Cleaning steps** and update the grid.

Use this equivalent pandas calculation in the notebook to check the four group means:

```python
average_prices = df.groupby("Type", as_index=False)["Price"].mean()
print(average_prices)
```

In a larger dataset, an aggregate computed from the Data Wrangler sample can differ from the same operation on the full DataFrame.

## Generate code

An operation applied in Data Wrangler changes its working preview, not the original `df` variable in the notebook.

After you finish the transformations, select **Add code to notebook**. This exports a function and closes Data Wrangler. Review the function and its call before you run the cell. Keep a separate variable for the transformed result if you need to preserve the original records.

The pandas experience also offers a CSV download of the cleaned data. For a Spark input, review the exported PySpark function and run it against the intended Spark DataFrame rather than treating the interactive sample as the full result.

For more exploration concepts, see [Explore data for data science with notebooks](/training/modules/explore-data-for-data-science-microsoft-fabric).
