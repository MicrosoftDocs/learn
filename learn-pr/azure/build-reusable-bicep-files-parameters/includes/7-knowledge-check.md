You're deploying a Bicep file that a colleague wrote. They give you a file named _main.bicep_ with these parameter definitions:

```bicep
@maxLength(5)
param projectName string = 'dog'

@secure()
param apiKey string
```

They also give you the following parameters file named _main.parameters.production.json_:

```json
{
  "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentParameters.json#",
  "contentVersion": "1.0.0.0",
  "parameters": {
    "projectName": {
      "value": "cat"
    },
    "apiKey": {
      "reference": {
        "keyVault": {
          "id": "/subscriptions/aaaa0a0a-bb1b-cc2c-dd3d-eeeeee4e4e4e/resourceGroups/PlatformResources/providers/Microsoft.KeyVault/vaults/toysecrets"
        },
        "secretName": "KeyToAccessPartnerApi"
      }
    }
  }
}
```

::: zone pivot="cli"

You deploy the Bicep file by using this Azure CLI command:

```azurecli
az deployment group create \
  --resource-group YOUR_RESOURCE_GROUP_NAME \
  --template-file main.bicep \
  --parameters main.parameters.production.json \
               projectName=bird
```

::: zone-end

::: zone pivot="powershell"

You deploy the Bicep file by using this Azure PowerShell command:

```azurepowershell
New-AzResourceGroupDeployment `
  -ResourceGroupName YOUR_RESOURCE_GROUP_NAME `
  -TemplateFile main.bicep `
  -TemplateParameterFile main.parameters.production.json `
  -projectName bird
```

::: zone-end
