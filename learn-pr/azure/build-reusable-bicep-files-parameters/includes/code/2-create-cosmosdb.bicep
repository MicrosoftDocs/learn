resource account 'Microsoft.DocumentDB/databaseAccounts@2026-07-15' = {
  name: accountName
  location: location
  properties: {
    locations: cosmosDBAccountLocations
    databaseAccountOfferType: 'Standard'
  }
}
