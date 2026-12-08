// File: monitor.bicep
//
// Description: Creates a Log Analytics Workspace.

@description('The daily quota for ingestion in GB.')
param dailyQuotaInGB int

@description('The location of the resources.')
param location string

@description('The name of the Log Analytics Workspace.')
param logAnalyticsWorkspaceName string

// Create a Log Analytics Workspace.
resource logAnalyticsWorkspace 'Microsoft.OperationalInsights/workspaces@2026-03-01' = {
  name: logAnalyticsWorkspaceName
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    workspaceCapping: {
      dailyQuotaGb: dailyQuotaInGB
    }
  }
}
