Data Wrangler provides a visual interface for exploring and preparing DataFrames in Fabric [notebooks](/fabric/data-engineering/how-to-use-notebook). It generates code for the operations you select, so you can review and reuse those steps in a notebook.

## Work with Data Wrangler

Use Data Wrangler to investigate data quality issues and preview changes before you apply them:

- **Explore data:** Inspect a grid, column distributions, and summary statistics.

- **Clean data:** Handle missing values, duplicate rows, and incorrect data types.

- **Transform features:** Encode categories, scale numerical values, and derive columns.

Data Wrangler supports both pandas and Spark DataFrames. The interactive preview and the exported code serve different purposes:

| DataFrame | Interactive preview | Exported code | Custom code operations |
| --- | --- | --- | --- |
| pandas | A sample of the pandas data | pandas-based Python | Supported |
| Spark | A sample temporarily converted to pandas | PySpark | Not supported |

For Spark data, Data Wrangler translates the cleaning steps into PySpark when you export them. A responsive sample preview doesn't mean the entire distributed dataset is loaded into the grid.

## Launch Data Wrangler from a notebook

To open a pandas example in Data Wrangler:

1. Create a notebook in a Fabric workspace and use a PySpark code cell.

1. Run this code to create a small DataFrame:

    ```python
    import pandas as pd

    housing = pd.DataFrame({
        "Size": [1500, 2200, 1800],
        "Bedrooms": [3, 4, 3],
        "YearBuilt": [1995, 2005, 2010],
        "Price": [180000.0, 265000.0, 225000.0],
        "Type": ["Single Family", "Townhouse", "Condo"]
    })
    housing.head()
    ```

1. Wait until the cell finishes. Data Wrangler can't open while the notebook kernel is busy.

1. On the notebook **Home** tab, open the **Data Wrangler** dropdown and select `housing`.

You can also open Data Wrangler from the cell-level prompt after a supported DataFrame output, such as `housing.head()`. Select **Open in Data Wrangler**. The cell-level submenu lists DataFrames defined in that cell, while the **Home** dropdown lists active DataFrames across the notebook session.

For an existing Spark DataFrame, use the same **Home** dropdown and select its Spark variable. You don't need to collect the full DataFrame into pandas yourself.

For current entry points, see [Data Wrangler in Microsoft Fabric](/fabric/data-science/data-wrangler).

## Choose a sample and an operation

By default, Data Wrangler samples the first 5,000 rows. Use **Choose custom sample** to select a sample size and choose first records, last records, or random sampling. A first-records sample can miss patterns elsewhere in a sorted dataset.

Use the searchable **Operations** panel to find an operation rather than relying on a particular category layout:

| Task | Example operations |
| --- | --- |
| Clean records | Drop missing values, fill missing values, drop duplicate rows |
| Adjust the schema | Change column type, rename column, select column |
| Prepare text | Strip whitespace, split text, convert text to lowercase |
| Transform features | One-hot encode, scale min/max values |
| Summarize data | Group by column and aggregate |

Select target columns and configure the parameters. Inspect the preview and generated code, then select **Apply** to commit the step within Data Wrangler or **Discard** to try another operation.

## Export and run the generated code

Applied steps appear in the **Cleaning steps** panel. They update the working preview, not the original notebook variable.

Use **Add code to notebook** to export the steps as a function. Review and run the new cell, then use its returned DataFrame for subsequent work. Exporting code alone doesn't execute it or overwrite the original DataFrame.

For Spark inputs, review the translated PySpark code before you run it on the full dataset. Custom code operations remain pandas-only. For details, see [Use Data Wrangler on Spark DataFrames](/fabric/data-science/data-wrangler-spark).
