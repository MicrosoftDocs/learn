Feature transformations change how a model represents and compares data. Use the pandas examples in this unit to inspect categorical encodings and numerical scaling before you export the generated code.

## Use one-hot encoding operator

Many estimators require numerical input features. One-hot encoding represents categories with indicator columns without imposing an artificial numerical order on nominal values such as pet types.

In [one-hot encoding](/dotnet/machine-learning/how-to-guides/prepare-data-ml-net#work-with-categorical-data), each category has an indicator column containing a one when the category is present and a zero otherwise.

For example, with columns ordered as *dog*, *cat*, and *bird*, the corresponding vectors are `[1, 0, 0]`, `[0, 1, 0]`, and `[0, 0, 1]`. Inspect the actual generated column names and order rather than assuming this illustrative order.

:::image type="content" border="false" source="../media/5-one-hot-encoding.png" alt-text="Diagram representing the one-hot encoding process.":::

> [!NOTE]
> One-hot encoding can lead to increased dimensionality, which is when the number of features in the dataset becomes very large. This is particularly the case when the categorical variable has many unique values.

Create a DataFrame and use Data Wrangler to generate the encoding:

```python
import pandas as pd

data = {'pet': ['dog', 'dog', 'cat', 'cat', 'bird', 'bird']*8 + ['bird', 'cat']}
pets = pd.DataFrame(data)

print(pets.head(10))
```

The following steps show how to use the one-hot encode operator for the `pet` variable.

1. Open **Data Wrangler** from the notebook **Home** tab and select `pets`.

1. Select the `pet` variable.

1. In the **Operations** panel, search for **One-hot encode**.

    :::image type="content" border="false" source="../media/5-one-hot-encoding-operator.png" alt-text="Screenshot showing how to apply a one-hot encode operator in Data Wrangler.":::

1. Select **Apply**.

1. Select **Add code to notebook**, review the generated function, and run the new cell.

Use this equivalent pandas calculation to inspect the indicator columns:

```python
encoded_pets = pd.get_dummies(pets, columns=["pet"], dtype=int)
print(encoded_pets.head())
```

The result has 50 rows and three indicator columns. `dtype=int` explicitly requests numeric zero and one values for this check.

## Use the multi-label binarizer operator

For a single categorical feature, one-hot encoding represents one category per row. Use a multi-label encoding when a row contains several labels.

The multi-label binarizer operator allows you to split categorical data into a new column for each category using a text split delimiter, where each new column contains a one in rows that match that category, and 0 otherwise.

Create a small pandas DataFrame in which a pipe character separates multiple labels:

```python
import pandas as pd

data = {
    'food': ['Pasta', 'Burger', 'Ice Cream', 'Salad'],
    'category': ['Italian|Fine dining', 'American|Fast Food', 'Dessert', 'Healthy']
}

restaurant = pd.DataFrame(data)
```

Then, the following steps show how to use the multi-label binarizer operator for the `category` variable.

1. Open **Data Wrangler** from **Home** and select `restaurant`.

1. Select the `category` variable.

1. In the **Operations** panel, search for **Multi-label binarizer**.

1. Enter `|` as the delimiter.

    :::image type="content" border="false" source="../media/5-multi-label.png" alt-text="Screenshot showing how to apply a multi-label binarizer operator in Data Wrangler.":::

    The result has indicator columns for *American*, *Dessert*, *Fast Food*, *Fine dining*, *Healthy*, and *Italian*. Both **Pasta** and **Burger** have two active labels.

1. Select **Apply**.

1. Select **Add code to notebook**, inspect the generated function, and run the new cell.

To check the expected six indicator columns with pandas:

```python
category_indicators = restaurant["category"].str.get_dummies(sep="|")
print(category_indicators)
```

For a Spark DataFrame, the corresponding delimiter-based operation is named **One-hot encode with delimiter**. Review the exported PySpark code instead of assuming the pandas and Spark operator labels are identical.

## Use min-max scaling operator

[Min-max scaling](/dotnet/machine-learning/how-to-guides/prepare-data-ml-net#min-max-normalization) changes a numerical feature's range. It doesn't make a skewed distribution normal.

For a nonconstant feature and an output range from zero to one, subtract the minimum and divide by the range: `(value - minimum) / (maximum - minimum)`.

Scaling can reduce the effect of different units and ranges on distance-based calculations. It doesn't guarantee that all features are equally predictive.

Create a DataFrame with four columns: `Student`, `Math_Grade`, `English_Grade`, and `Hours_Studied`.

```python
import pandas as pd

data = {
    'Student': ['Bob', 'Mark', 'Anna', 'David', 'Sam'],
    'Math_Grade': [85, 90, 78, 92, 88],
    'English_Grade': [80, 85, 92, 88, 90],
    'Hours_Studied': [250, 500, 355, 245, 199]
}

students = pd.DataFrame(data)

print(students)
```

The output is:

```text
  Student  Math_Grade  English_Grade  Hours_Studied
0     Bob          85             80            250
1    Mark          90             85            500
2    Anna          78             92            355
3   David          92             88            245
4     Sam          88             90            199
```

Open `students` in Data Wrangler. Select `Math_Grade`, `English_Grade`, and `Hours_Studied`, find **Scale min/max values** in **Operations**, and set the output range from zero to one.

:::image type="content" border="false" source="../media/5-min-max-scaler.png" alt-text="Screenshot showing how to apply min-max scaler operator in Data Wrangler.":::

For this sample, the minimum in each selected column maps to zero and the maximum maps to one. Other values fall proportionally between them. Don't scale the `Student` identifier.

Use this equivalent calculation to check the selected nonconstant columns:

```python
numeric_columns = ["Math_Grade", "English_Grade", "Hours_Studied"]
minimums = students[numeric_columns].min()
ranges = students[numeric_columns].max() - minimums
scaled_students = students.copy()
scaled_students[numeric_columns] = (students[numeric_columns] - minimums) / ranges
print(scaled_students)
```

Select **Apply**, then export and review the code before you run it in the notebook.

## Reuse transformations consistently

Generated code is a starting point for a modeling pipeline, not a guarantee of valid evaluation. Before you use it for training and scoring:

- Determine imputation values, scaling parameters, and category mappings from training data only.
- Reuse those fitted parameters and the same output column schema for validation, test, and scoring data.
- Define how to handle constant numerical columns, missing categories, and previously unseen categories.
- Check that exported code doesn't independently infer a different set of encoded columns for every batch.

A value outside the training range can scale below zero or above one when you reuse training minimums and maximums. Don't recompute those parameters on each scoring batch merely to force all results into the interval.

For more about fitted transformations, see [Data transformations](/dotnet/machine-learning/resources/transforms#normalization-and-scaling).
