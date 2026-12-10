You choose a machine learning framework and algorithm that match your prediction task. In Microsoft Fabric, you use notebooks to prepare data, train models, and evaluate their predictions.

## Choose a framework and notebook environment

Common framework choices include:

- **Scikit-learn** for classification, regression, and clustering.
- **PyTorch** or **TensorFlow** for deep learning tasks.
- **SynapseML** for machine learning pipelines that use distributed Spark processing.

Fabric notebooks support Python and PySpark. A Spark session provides distributed data processing, but using a Spark notebook doesn't automatically distribute a scikit-learn training job. The scikit-learn examples in this module use local pandas data, which must fit in the notebook driver's memory.

Your notebook's runtime and installed libraries determine which framework versions are available. Use a [Fabric environment](/fabric/data-engineering/create-and-use-environment) when you need to choose a Spark runtime and manage reusable library dependencies. You don't need a custom environment or an MLflow upgrade just to run an existing compatible notebook.

## Split data before model training

A typical training workflow includes these steps:

1. Load and explore the data.
1. Separate the input **features** from the **label**, which is the value to predict.
1. Split the examples into training and held-out evaluation datasets.
1. Fit any learned preprocessing on the training data, and apply it to the held-out data.
1. Train a model on the training data.
1. Evaluate predictions on the held-out data.

The following example uses scikit-learn's built-in diabetes dataset, so you don't need a lakehouse or an external download. The features are numeric measurements, and the label is a quantitative measure of disease progression. Keep the feature names by using pandas DataFrames instead of converting them to NumPy arrays.

```python
from sklearn.datasets import load_diabetes
from sklearn.model_selection import train_test_split

dataset = load_diabetes(as_frame=True)
X = dataset.data
y = dataset.target

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.30, random_state=0
)
```

`X_train` and `X_test` are DataFrames with the same ten feature columns. `y_train` and `y_test` are Series containing the corresponding labels. The fixed `random_state` makes the split repeatable.

## Train and evaluate a regression model

Use the training split to fit a linear regression model, and compare its predictions with the held-out labels:

```python
from sklearn.linear_model import LinearRegression
from sklearn.metrics import r2_score

model = LinearRegression()
model.fit(X_train, y_train)
predictions = model.predict(X_test)
test_r2 = r2_score(y_test, predictions)
print(f"Held-out R-squared: {test_r2:.3f}")
```

**R-squared** compares the model with a baseline that predicts the mean label. A value of `1` indicates a perfect fit, `0` matches that baseline, and a negative value performs worse than the baseline. Higher values are better when you compare models on the same evaluation data.

A high training score alone doesn't show how well a model predicts unseen examples. Compare held-out metrics, and reserve an independent test set for final evaluation if you repeatedly use a validation set to choose algorithms or hyperparameters. In the next unit, you track this training and evaluation workflow with MLflow.
