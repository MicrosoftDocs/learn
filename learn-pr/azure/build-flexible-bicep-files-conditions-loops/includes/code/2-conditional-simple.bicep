param deployStorageAccount bool

resource storageAccount 'Microsoft.Storage/storageAccounts@2026-09-01' = if (deployStorageAccount) {
  name: 'teddybearstorage'
  location: resourceGroup().location
  kind: 'StorageV2'
  // ...
}
