// File: sql-server.bicep
//
// Description: Creates a SQL Server.

@description('The user principal name of the signed-in Azure CLI user.')
@minLength(1)
param administratorLogin string

@description('The object ID of the signed-in Azure CLI user.')
@minLength(36)
@maxLength(36)
param administratorObjectId string

@description('Indicates whether to allow all Azure IPs through the firewall.')
param allowAzureIps bool

@description('The IP address of the current client to allow through the firewall.')
param clientIpAddress string

@description('The location of the resources.')
param location string

@description('Indicates whether public endpoint access is allowed.')
@allowed([
    'Disabled'
    'Enabled'
    'SecuredByPerimeter'
])
param publicNetworkAccess string

@description('The name of the SQL Server.')
param sqlServerName string

@description('The tags to apply to the SQL Server.')
param tags object = {}

// Create a SQL Server.
resource sqlServer 'Microsoft.Sql/servers@2025-01-01' = {
  name: sqlServerName
  location: location
  tags: tags
  properties: {
    administrators: {
      administratorType: 'ActiveDirectory'
      azureADOnlyAuthentication: true
      login: administratorLogin
      principalType: 'User'
      sid: administratorObjectId
      tenantId: subscription().tenantId
    }
    publicNetworkAccess: publicNetworkAccess
  }
}

// Existing servers require the dedicated API to change authentication mode.
resource entraOnlyAuthentication 'Microsoft.Sql/servers/azureADOnlyAuthentications@2025-01-01' = {
  parent: sqlServer
  name: 'Default'
  properties: {
    azureADOnlyAuthentication: true
  }
}

// Allow Azure services and resources to access the server.
resource allowAllWindowsAzureIps 'Microsoft.Sql/servers/firewallRules@2025-01-01' = if (allowAzureIps) {
  parent: sqlServer
  name: 'AllowAllWindowsAzureIps'
  properties: {
    endIpAddress: '0.0.0.0'
    startIpAddress: '0.0.0.0'
  }
}

// Allow the current client IP address to access the server.
resource allowCurrentClientIp 'Microsoft.Sql/servers/firewallRules@2025-01-01' = if (!empty(clientIpAddress)) {
  parent: sqlServer
  name:  'ClientIPAddress_${uniqueString(clientIpAddress)}'
  properties: {
    startIpAddress: clientIpAddress
    endIpAddress: clientIpAddress
  }
}
