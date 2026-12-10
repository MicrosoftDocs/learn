Data visualization is a key aspect of data exploration. It involves presenting data in a graphical format, making complex data more understandable and usable. 

## Use built-in notebook visualizations

Use `display(df)` to render a DataFrame in a Fabric notebook. The default output is a table. From the output controls, select a suggested chart or create a chart and configure the columns you want to compare.

:::image type="content" border="false" source="../media/8-chart-notebooks.gif" alt-text="Animation of switching notebook output from a table to a chart.":::

The output widget displays a limited number of rows: 1,000 by default and up to 10,000. Treat charts and profiles of that preview as an initial inspection, not proof that the full dataset has the same characteristics. Compute full-data aggregates in Spark when you need population-level statistics.

> [!TIP]
> Open-source libraries such as [matplotlib](https://matplotlib.org/?azure-portal=true) and [plotly](https://plotly.com/?azure-portal=true) among others can also be used to enhance the data exploration experience.

## Summarize categorical and numerical variables

For categorical variables, it's important to understand the different categories or levels in the variable. This involves identifying how many observations there are in each category, which is referred to as counts or frequencies. Additionally, understanding what proportion or percentage of the observations each category represents is crucial.

When it comes to numerical variables, several aspects need to be considered. The central tendency of the variable, which can be the mean, median, or mode, provides a summary of the variable. 

Dispersion measures such as the range, interquartile range (IQR), standard deviation, or variance give insights into the spread of the variable. Lastly, understanding the distribution of the variable is key. This involves determining whether the variable is normally distributed or follows some other distribution and identifying any outliers.

These are often referred to as summary statistics of numerical and categorical variables.

### Summary statistics

For an Apache Spark DataFrame, pass `summary=True` to `display`. For example:

```python
spark_df = spark.createDataFrame(
    [(170, 65), (180, 75), (175, 70)],
    ["HeightInCm", "WeightInKg"]
)
display(spark_df, summary=True)
```

:::image type="content" border="false" source="../media/8-summary-statistics.png" alt-text="Screenshot of column summary statistics in a notebook output.":::

Alternatively, you can generate the summary statistics using Python.

```python
import pandas as pd

df = pd.DataFrame({
    'Height_in_cm': [170, 180, 175, 185, 178],
    'Weight_in_kg': [65, 75, 70, 80, 72],
    'Age_in_years': [25, 30, 28, 35, 32]
})

desc_stats = df.describe()
print(desc_stats)
```

## Univariate analysis 

Univariate analysis is the simplest form of data analysis where the data being analyzed contains only one variable. The main purpose of univariate analysis is to describe the data and find patterns that exist within it.

These are common plots used to perform univariate analysis.

- **Histograms:** Group numerical values into intervals, or bins, and show how many observations fall in each interval. They help you inspect shape and spread.

- **Box plots:** Show the median, quartiles, whiskers, and potential outliers of a numerical variable. With the common 1.5-IQR rule, whiskers extend to observations within 1.5 times the IQR of the lower and upper quartiles.

- **Bar charts:** These are similar to histograms but are typically used for categorical variables. Each bar represents a category, and the height or length of the bar corresponds to its frequency or proportion.

The following code creates a box plot and histogram using Python.

```python
import matplotlib.pyplot as plt

heights_in_inches = [63, 64, 66, 67, 68, 69, 71, 72, 73, 55, 75]

fig, axs = plt.subplots(1, 2, figsize=(10, 5))

axs[0].boxplot(heights_in_inches, whis=1.5)
axs[0].set_title('Box plot of heights')

bins = range(min(heights_in_inches), max(heights_in_inches) + 5, 5)
axs[1].hist(heights_in_inches, bins=bins, alpha=0.5)
axs[1].set_title('Frequency distribution of heights')
axs[1].set_xlabel('Height (in)')
axs[1].set_ylabel('Frequency')

plt.tight_layout()
plt.show()
```

For these values, the median is **68 inches**, and the quartiles are **65** and **71.5**. The IQR is **6.5**, so the lower and upper fences are **55.25** and **81.25**.

Only **55 inches** falls outside those fences. The value **75 inches** isn't an outlier under this rule. An outlier flag is a prompt to investigate, not proof that the value is wrong. With only 11 observations, avoid strong conclusions about the population's distribution.

## Bivariate and multivariate analysis 

Bivariate and multivariate analysis helps understand the relationships and interactions between different variables in a dataset, and are often presented using scatter plots, correlation matrices, or cross-tabulations.

### Scatter plots

The following code uses the `scatter()` function from [matplotlib](https://matplotlib.org/?azure-portal=true) to create the scatter plot. Specify `house_sizes` for the x-axis and `house_prices` for the y-axis.

```python
import matplotlib.pyplot as plt
import numpy as np

# Sample data
np.random.seed(0)  # for reproducibility
house_sizes = np.random.randint(1000, 3000, size=50)  # Size of houses in square feet
house_prices = house_sizes * 100 + np.random.normal(0, 20000, size=50)  # Price of houses in dollars

# Create scatter plot
plt.scatter(house_sizes, house_prices)

# Set plot title and labels
plt.title('House Prices vs Size')
plt.xlabel('Size (square feet)')
plt.ylabel('Price ($)')

# Display the plot
plt.show()

```

In this scatter plot, each point represents a house. You see that as the size of the house increases (moving right along the x-axis), the price also tends to increase (moving up along the y-axis). 

Here, house size is an explanatory or input variable and price is the target, or dependent variable. The plot suggests an association worth investigating for prediction; it doesn't demonstrate that changing size causes a specific price change.

Use plots to identify candidate features and unusual observations, then validate any predictive relationship on held-out data.

### Line plot

The following example plots simulated monthly house prices over three years. `pd.date_range` with `freq="MS"` creates actual month-start dates rather than approximating every month as 30 days.

The x-axis of the plot is formatted to display dates in '*Year-Month*' format and set the interval of the ticks on the x-axis to every six months. 

```python
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import matplotlib.dates as mdates

dates = pd.date_range("2020-01-01", periods=36, freq="MS")
rng = np.random.default_rng(42)
prices = 200000 + 5000 * np.arange(36) + rng.integers(-5000, 5001, size=36)

plt.figure(figsize=(10,5))

# Plot data
plt.plot(dates, prices)

# Format x-axis to display dates
plt.gca().xaxis.set_major_formatter(mdates.DateFormatter('%Y-%m'))
plt.gca().xaxis.set_major_locator(mdates.MonthLocator(interval=6)) # set interval to 6 months
plt.gcf().autofmt_xdate() # Rotation

# Set plot title and labels
plt.title('House Prices Over Years')
plt.xlabel('Year-Month')
plt.ylabel('House Price ($)')

# Show the plot
plt.show()
```

Line plots are simple to understand and read. They provide a clear, high-level overview of the data’s progression over time, making them a popular choice for time series data.

### Pair plot

A pair plot can be useful when you want to visualize the relationship between multiple variables at once. 

```python
import seaborn as sns
import pandas as pd

# Sample data
data = {
    'Size': [1000, 2000, 3000, 1500, 1200],
    'Bedrooms': [2, 4, 3, 2, 1],
    'Age': [5, 10, 2, 6, 4],
    'Price': [200000, 400000, 350000, 220000, 150000]
}

df = pd.DataFrame(data)

# Create a pair plot
sns.pairplot(df)
```

:::image type="content" border="false" source="../media/8-pair-plot.png" alt-text="Screenshot of a pair plot in a notebook.":::

This creates a grid of plots where each feature is plotted against every other feature. On the diagonal are histograms showing the distribution of each feature. The off-diagonal plots are scatter plots showing the relationship between two features.

Use this grid to compare possible relationships and spot unusual observations. Five sample houses illustrate the chart type, but aren't enough to establish reliable pricing rules.

For more built-in options, see [Notebook visualization in Microsoft Fabric](/fabric/data-engineering/notebook-visualization).