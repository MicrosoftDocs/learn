In this module, you train and evaluate regression models in Microsoft Fabric notebooks. You reserve held-out data so your comparison measures more than training performance.

You use MLflow experiments to group related work and runs to record each training attempt. You log parameters, numeric metrics, and model packages, then search runs to compare their evaluation results.

You register a selected model as a versioned ML model item and use its returned version and signature for reuse. In MLflow 3, a LoggedModel represents a logged model linked to a run. Registration is a separate step that creates a registered model version.

For more information, see [Machine learning experiments](/fabric/data-science/machine-learning-experiment), [Machine learning models](/fabric/data-science/machine-learning-model), and [MLflow 3 in Fabric](/fabric/data-science/mlflow-3-overview). Existing compatible MLflow 2 workflows remain supported.
