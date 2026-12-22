az deployment group create \
  --resource-group YOUR_RESOURCE_GROUP_NAME \
  --name main \
  --template-file main.bicep \
  --parameters main.parameters.json \
               appServicePlanInstanceCount=5