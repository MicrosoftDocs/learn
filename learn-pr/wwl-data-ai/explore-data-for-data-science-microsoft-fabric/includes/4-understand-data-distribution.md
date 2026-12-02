Understanding the distribution of your data is essential for effective data analysis, visualization, and model building.

A skewed numerical distribution has a longer tail on one side. This differs from *class imbalance*, where some target classes have fewer examples, and *data drift*, where the distribution changes over time. Each issue calls for different checks.

## The importance of data distribution 

The following are key areas where understanding the distribution of your data can enhance the accuracy of your machine learning models.

| Step | Description |
| --- | --- |
| **Exploratory Data Analysis (EDA)** | Understanding the distribution of data makes exploring a new dataset and finding patterns easier. |
| **Data preprocessing** | Min-max scaling changes the range of values, and standardization centers and scales them. Neither operation alone makes a skewed distribution normal. |
| **Model selection** | Check the assumptions of the selected algorithm or statistical method. Don't assume every model requires normally distributed input features. |
| **Model evaluation** | Inspect rare values and target-class frequencies to choose suitable validation data and metrics. |
| **Model relevance** | Compare production data with training data to detect drift and investigate its effect on predictions. |

Understanding the data distribution can enhance your model-building process. It allows you to establish more accurate assumptions by identifying the average, spread, and range of a random variable in your features and target.

Let's explore some of the most common data distribution types such as normal, binomial, and uniform distributions. 

## Normal distribution

A normal distribution is represented by two parameters: the mean and the standard deviation. The mean indicates where the bell curve is centered, and the standard deviation indicates the spread of the distribution.

The following code generates a simulated normally distributed feature. A fixed random seed makes this example reproducible.

```python
import seaborn as sns
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
var = rng.normal(loc=0, scale=0.1, size=1000)

sns.histplot(var, bins=30, kde=True)
plt.title('Histogram of Normally Distributed Variable')
plt.xlabel('Value')
plt.ylabel('Frequency')
plt.show()
```

:::image type="content" border="false" source="../media/4-normal-distribution.png" alt-text="Diagram showing a histogram of a normally distributed feature.":::

For a normal distribution, the mean and median coincide. In a finite sample, they are usually close rather than identical. For skewed distributions, the mean tends to move toward the longer tail.

A histogram helps you inspect the shape, but visual similarity to a bell curve doesn't prove that real data follows a normal distribution.

## Binomial distribution

A binomial distribution describes the **number of successes** in a fixed number of independent trials, each with the same probability of success.

For a simulated example, assume each observation has a 0.75 probability of being an Adelie penguin. Count the Adelie observations in each of 1,000 simulated groups of 200. These probabilities and independence assumptions illustrate the distribution; they aren't conclusions about the actual penguin dataset.

```python
import seaborn as sns
import matplotlib.pyplot as plt
import numpy as np

rng = np.random.default_rng(42)
adelie_counts = rng.binomial(n=200, p=0.75, size=1000)

sns.histplot(adelie_counts, discrete=True)
plt.title('Simulated Binomial Distribution')
plt.xlabel('Adelie observations per group of 200')
plt.ylabel('Number of simulated groups')
plt.show()
```

The expected count is `200 * 0.75 = 150`, but individual groups vary. A 0/1 indicator for a single observation is a Bernoulli variable, which is the special case of a binomial distribution with one trial.

## Uniform distribution

A uniform distribution, also known as a rectangular distribution, is a type of probability distribution in which all outcomes are equally likely. Each interval of the same length on the distribution’s support has the same probability.

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
uniform_data = rng.uniform(-1, 1, 1000)

plt.hist(uniform_data, bins=20, density=True)
plt.title('Uniform Distribution')
plt.xlabel('Value')
plt.ylabel('Probability density')
plt.show()
```

In this code, `rng.uniform` generates 1,000 random numbers between -1 and 1. The `bins=20` argument divides the sample into 20 bins, and `density=True` scales the histogram so its total area is 1. The bars aren't exactly the same height because this is a finite random sample.

> [!NOTE]
> Each example creates a generator with `np.random.default_rng(42)`. Rerunning the example with the same seed reproduces its results in the same software environment. Change the seed to explore another sample.
