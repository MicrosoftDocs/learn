New-AzResourceGroupDeployment `
  -ResourceGroupName YOUR_RESOURCE_GROUP_NAME `
  -Name main `
  -TemplateFile main.bicep `
  -TemplateParameterFile main.parameters.json `
  -appServicePlanInstanceCount 5