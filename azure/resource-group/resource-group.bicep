// File: resource-group.bicep
//
// Description: Creates a Resource Group.

targetScope = 'subscription'

@description('The name of the Resource Group.')
param name string

@description('The location of the Resource Group.')
param location string

// Create a Resource Group.
resource resourceGroup 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: name
  location: location
}
