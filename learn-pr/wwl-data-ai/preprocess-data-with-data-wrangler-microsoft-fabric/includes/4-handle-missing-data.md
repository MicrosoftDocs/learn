Missing data refers to the lack of values in certain variables within a dataset. 

Handling missing data is a crucial aspect of the preprocessing phase in a machine learning project, and the way you treat them can significantly affect the performance of your model.

## Check for missing data

Continue with the 500-row `df` from the previous unit. Create a separate DataFrame with known missing values so you can check the effect of each operation:

```python
import numpy as np

housing_missing = df.copy()
housing_missing.loc[[5, 25], "Price"] = np.nan
housing_missing.loc[[12, 40, 120], "YearBuilt"] = np.nan
print(housing_missing[["Price", "YearBuilt"]].isna().sum())
```

The output is:

```text
Price        2
YearBuilt    3
dtype: int64
```

Open `housing_missing` from **Home** > **Data Wrangler** after the cell finishes. Inspect these areas:

1. **Column header:** Shows the count and proportion of missing values for each variable at the top of the grid.
2. **Summary panel:** Highlights the summary statistics for the selected column or dataframe, including missing values.
3. **Filter operator:** Filters rows based on one or more conditions. This option is also available in the column header when you select **More options** for the column.

For this example, the default sample includes all 500 rows. For larger inputs, the displayed missing counts describe the selected sample, so also check the full dataset.

## Choose a missing-data strategy

Choose a strategy based on why values are missing, the role of the column, and the requirements of the model:

- **Retain missing values:** Use this approach only if the downstream method supports them and evaluation justifies the decision. A small missing percentage alone isn't enough.

- **Remove rows or columns:** Check how much information you lose and whether deletion changes the population represented in the data.

- **Impute values:** Replace missing measurements with a justified estimate, such as a median or a frequent category.

- **Add a missingness indicator:** Record whether a value is absent when that absence might be informative. Don't assume missingness proves a particular cause.

### Remove missing values

If `Price` is the prediction target, investigate missing labels instead of inventing target values. For this demonstration, remove the two rows without a price:

1. In the **Operations** panel, search for **Drop missing values**.
1. Select the **Price** column.

    Inspect the preview and code. Confirm that the operation targets missing values in `Price`, rather than dropping rows with a missing value in any column.

1. Select **Apply** to commit the operation to **Cleaning steps** and update the preview.

### Impute missing values

Common fill strategies have different effects:

| Method | Description |
| --- | --- |
| **Mean** | Uses the average of a numeric column. Outliers can strongly affect this estimate. |
| **Median** | Uses the middle value of a numeric column. It is less sensitive to outliers than the mean. |
| **Mode** | Uses a most frequent value, which can be appropriate for a categorical column. |
| **Custom value** | Uses a constant whose meaning is justified for the column, rather than automatically treating missing values as zero. |

The following steps show how to fill or impute missing values in the targeted columns using the median, for example.

1. In the **Operations** panel, search for **Fill missing values**.
1. Select the **YearBuilt** column, and then select the **Median** fill method.

    Review the preview to confirm that the three missing construction-year values receive the median.

1. Select **Apply**.
    
    The preview updates and the operation appears in **Cleaning steps**. The notebook's `housing_missing` variable remains unchanged.

## Export and verify the cleaning result

Select **Add code to notebook**, review the generated function, and run the cell. Keep its returned DataFrame in a separate variable.

The following pandas code provides an equivalent check for this exploratory example:

```python
housing_clean = housing_missing.dropna(subset=["Price"]).copy()
year_built_median = housing_clean["YearBuilt"].median()
housing_clean["YearBuilt"] = housing_clean["YearBuilt"].fillna(year_built_median)
print(housing_clean[["Price", "YearBuilt"]].isna().sum())
```

The result has 498 rows and no missing values in these two columns. The original `housing_missing` still contains the two missing prices and three missing years.

> [!IMPORTANT]
> For predictive modeling, calculate imputation statistics from training data only, then reuse those values for validation, test, and scoring data. Inspect generated code for statistics calculated from its input. Calling such a function separately on each dataset can recompute the median instead of reusing the training value.

Custom code operations are available for pandas DataFrames only. For a Spark input, use supported built-in operations or edit the exported PySpark code in the notebook.

For more missing-data concepts, see [Explore data for data science with notebooks](/training/modules/explore-data-for-data-science-microsoft-fabric).
