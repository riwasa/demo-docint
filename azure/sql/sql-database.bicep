// File: sql-database.bicep
//
// Description: Creates a SQL Database.

@description('The location of the resources.')
param location string

@description('The maximum size of the SQL Database in bytes.')
param maxSizeBytes int

@description('The name of the SKU.')
param skuName string

@description('The tier of the SKU.')
param skuTier string

@description('The name of the SQL Database.')
param sqlDatabaseName string

@description('The name of the SQL Server.')
param sqlServerName string

// Get the existing SQL Server.
resource sqlServer 'Microsoft.Sql/servers@2025-01-01' existing = {
  name: sqlServerName
}

// Create a SQL Database.
resource sqlDatabase 'Microsoft.Sql/servers/databases@2025-01-01' = {
  parent: sqlServer
  name: sqlDatabaseName
  location: location
  properties: {
    collation: 'SQL_Latin1_General_CP1_CI_AS'
    maxSizeBytes: maxSizeBytes
  }
  sku: {
    name: skuName
    tier: skuTier
  }
}
