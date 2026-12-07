In this module, you explore how to generate batch predictions from a registered machine learning model in Microsoft Fabric.

You learn how to:

- Log a signature that describes the model's actual inputs and prediction output.
- Register the intended model artifact and retain its version for scoring.
- Align new data with the training feature names, types, and preprocessing.
- Apply PREDICT with `MLFlowTransformer` and save the returned, scored DataFrame to a Delta table.

A matching signature is necessary, but it doesn't replace consistent preprocessing or output validation. Keep the source data separate from the scoring destination, and track which model version produces each batch.

For more information, see [Model scoring with PREDICT](/fabric/data-science/model-scoring-predict) and [Machine learning models in Microsoft Fabric](/fabric/data-science/machine-learning-model).
