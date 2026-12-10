Correlation analysis and dimensionality reduction help you investigate relationships between features before choosing inputs for a model.

## Correlation

Pearson correlation measures the strength and direction of the linear relationship between two quantitative variables. The correlation coefficient ranges from -1 to 1.

| Correlation Coefficient | Description |
|-------------------------|-------------|
| **1**   | Indicates a perfect **positive linear correlation**. As one variable increases, the other variable also increases. |
| **-1**  | Indicates a perfect **negative linear correlation**. As one variable increases, the other variable decreases. |
| **0**   | Indicates **no linear correlation**. A nonlinear relationship can still exist. |

Let's use the penguins dataset to explain how correlation works.

> [!NOTE]
> The penguins dataset used is a subset of data collected and made available by [Dr. Kristen Gorman](https://www.uaf.edu/cfos/people/faculty/detail/kristen-gorman.php?azure-portal=true) and the Palmer Station, Antarctica LTER, a member of the [Long Term Ecological Research Network](https://lternet.edu/?azure-portal=true).

```python
import seaborn as sns
import matplotlib.pyplot as plt
import pandas as pd

# Load the penguins dataset
penguins = pd.read_csv('https://raw.githubusercontent.com/MicrosoftLearning/dp-data/main/penguins.csv')

feature_columns = ["CulmenLength", "CulmenDepth", "FlipperLength", "BodyMass"]
corr = penguins[feature_columns].corr()

# Create a heatmap
sns.heatmap(corr, annot=True)
plt.show()
```

This calculation includes the four measurement features. It excludes `Species`, which is a categorical label even though the CSV encodes it with numbers.

The strongest positive correlation among these features is between `FlipperLength` and `BodyMass`, with a coefficient of about **0.87**. In this dataset, penguins with longer flippers tend to have greater body mass.

The identification and analysis of correlations are important for the following reasons.

- **Predictive analysis:** Use a strong correlation as a reason to investigate a feature, then validate predictive performance on held-out data.
- **Feature selection:** Investigate whether highly correlated features provide redundant information before deciding to remove one.
- **Understanding relationships:** Compare the heatmap with scatter plots to identify outliers, groups, or nonlinear patterns that a coefficient can hide.

> [!IMPORTANT]
> Fundamentally, correlation doesn't imply causation. Just because two variables are correlated doesn't mean that changes in one variable cause changes in the other.

## Principal component analysis (PCA)

Principal component analysis (PCA) creates new variables that are linear combinations of the input features. You can use these components to visualize high-dimensional data in fewer dimensions.

PCA finds directions of greatest variance. When features use different units, scaling them first helps prevent a large numerical scale from dominating the result. In the penguin data, body mass is measured in grams and the length measurements are in millimeters.

The following example standardizes the **four measurement features** and reduces them to two components. The species label is used only to color the plot, not to calculate the components.

```python
import pandas as pd
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler
import matplotlib.pyplot as plt

penguins = pd.read_csv('https://raw.githubusercontent.com/MicrosoftLearning/dp-data/main/penguins.csv')
feature_columns = ["CulmenLength", "CulmenDepth", "FlipperLength", "BodyMass"]
penguins = penguins.dropna(subset=feature_columns + ["Species"])
X = penguins[feature_columns]
y = penguins['Species']

X_scaled = StandardScaler().fit_transform(X)
pca = PCA(n_components=2)
X_pca = pca.fit_transform(X_scaled)
print(f"Variance retained: {pca.explained_variance_ratio_.sum():.1%}")

plt.figure(figsize=(8, 6))
for species in sorted(y.unique()):
    mask = y == species
    plt.scatter(X_pca[mask, 0], X_pca[mask, 1], alpha=0.8,
                label=f"Species {species}")
plt.xlabel('Principal component 1')
plt.ylabel('Principal component 2')
plt.legend()
plt.title('PCA of standardized penguin measurements')
plt.show()
```

After removing rows with missing measurements, this example uses 342 penguins. The two components retain about **88.2%** of the variance in the standardized features. Reducing the number of dimensions loses some information, so inspect the explained variance rather than assuming two components are always sufficient.

Each point on the plot represents a penguin from the dataset. The values for the first and second principal components (*x* and *y*) determine the position of a point.

PCA creates the components from `CulmenLength`, `CulmenDepth`, `FlipperLength`, and `BodyMass` only. The first component captures the most variance, and the second captures the greatest remaining variance along an orthogonal direction.

The plot helps you inspect overlap and separation between species. Separation in an exploratory plot isn't a substitute for evaluating a classification model.

> [!NOTE]
> Removing incomplete rows keeps this example short; it isn't a general missing-data strategy. For predictive modeling, fit scaling and PCA on training data only, then use those fitted transformations for validation and test data.
