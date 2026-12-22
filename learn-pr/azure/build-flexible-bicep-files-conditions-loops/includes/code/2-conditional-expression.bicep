@allowed([
  'Development'
  'Production'
])
param environmentName string

resource auditingSettings 'Microsoft.Sql/servers/auditingSettings@2025-01-01' = if (environmentName == 'Production') {
  parent: server
  name: 'default'
  properties: {
  }
}
