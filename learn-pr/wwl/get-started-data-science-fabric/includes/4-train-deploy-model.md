After you prepare the sales data, you need to train and compare models, select one for use, and decide how to generate predictions. Microsoft Fabric supports code-first training, low-code AutoML, and model tracking with MLflow.

## Choose a training approach

With **code-first training**, you write the data preparation, training, and evaluation code in a notebook. This approach gives you control over the algorithm, its settings, and the evaluation process. The exercise in this module uses this approach.

With **automated machine learning (AutoML)**, you configure a training task through a low-code interface. Fabric generates a notebook that explores models and logs the results with MLflow. You can inspect and customize the generated notebook rather than treat the result as a fixed workflow.

The AutoML wizard supports regression, binary classification, multiclass classification, and forecasting. You select a lakehouse table or supported file, choose the prediction column, and configure the task and training options.

For the supermarket scenario, you might use AutoML to establish an initial forecasting model, then use code-first training to investigate a particular algorithm or preparation technique. Both approaches still require you to evaluate whether the predictions meet the business goal. For more information, see [Use the low-code AutoML interface in Fabric](/fabric/data-science/low-code-automl).

## Track training with experiments

**MLflow** is an open-source platform for tracking and managing machine learning work. In Fabric, an **experiment** organizes related training runs. A **run** records one execution of model code, such as training a forecasting model with a particular set of settings.

You can log the following information for a run:

- **Parameters**: Input settings, such as an algorithm's configuration.
- **Metrics**: Numerical measurements used to evaluate a model, such as a forecast's prediction error.
- **Artifacts**: Output files, such as plots and model files.

For example, you can group several sales-forecasting runs in one experiment. Compare their evaluation metrics to understand how changes to the training configuration affect the results.

Use the experiment interface to review runs and compare their parameters and metrics. You can also retrieve this information with MLflow in a notebook. For more information, see [Machine learning experiments in Fabric](/fabric/data-science/machine-learning-experiment).

## Manage logged and registered models

A model includes more than the trained algorithm. Its saved files and metadata describe how to load it and what inputs it expects. A **model signature** describes the model's input and output schema.

MLflow 3 introduces a **LoggedModel** entity that links a logged model to its source run, parameters, metrics, and datasets. The updated experiment experience also distinguishes **ML experiments** for traditional machine learning from **AI experiments** that emphasize traces for generative AI applications. This module focuses on traditional machine learning.

> [!NOTE]
> MLflow 3 requires a workspace upgraded to the enhanced machine learning tracking experience and compatible MLflow packages. It isn't enabled just by opening any Fabric notebook. Existing MLflow 2 workflows remain supported. Follow the documented [tracking upgrade](/fabric/data-science/mlflow-upgrade) and [MLflow 3 prerequisites](/fabric/data-science/mlflow-3-overview) when you choose to adopt the new capabilities.

When you select a model for use, save it as a **registered model** in your Fabric workspace. A registered model can contain multiple versions, so you can keep successive trained models under the same name. A logged model and a registered model version serve different purposes: the first records a model from experimentation, while the second provides a versioned model for management and consumption.

Registering a model doesn't automatically activate a real-time endpoint. Choose how to use the registered version based on the application's prediction requirements. For more information, see [Machine learning models in Fabric](/fabric/data-science/machine-learning-model).

## Choose how to generate predictions

**Scoring** means applying a trained model to new data. Fabric supports batch predictions and, for supported models, real-time model endpoints:

| Approach | When to use it | Fabric capability |
| --- | --- | --- |
| **Batch predictions** | Score a dataset periodically, such as a weekly sales forecast. | Use PREDICT with a registered MLflow model, and save the results for downstream analysis. |
| **Real-time predictions** | Return predictions in response to application requests. | Activate a supported model version's endpoint and call it from an application. Model endpoints are in preview. |

For the supermarket, batch scoring is appropriate when store managers need a forecast before they place weekly orders. You can run a scoring notebook on a schedule, save its predictions to a lakehouse table, and use them in a Power BI report. An online endpoint isn't required for this workflow.

The **PREDICT** function supports registered models packaged in MLflow format, with populated signatures and supported model flavors. It doesn't support multi-tensor inputs or outputs. Your scoring data must match the model's expected schema.

> [!IMPORTANT]
> AutoML's Spark mode currently doesn't log the input and output schema required by PREDICT for Spark-based models. For those models, the documented alternative is to load the model with MLflow and perform inference in a notebook. Check the [AutoML limitations](/fabric/data-science/low-code-automl#provide-final-details) before choosing a scoring approach.

Real-time model endpoints require a supported model flavor and a column-based schema. They don't currently support tensor-based schemas or models without schemas. The endpoint must be active before it can serve predictions, and active endpoints consume Fabric capacity.

For more information, see [Batch scoring with PREDICT](/fabric/data-science/model-scoring-predict) and [ML model endpoints (preview)](/fabric/data-science/model-endpoints).
