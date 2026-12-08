// File: application-insights.bicep
//
// Description: Creates an Application Insights Component in Azure.

@description('The name of the Application Insights Component.')
param applicationInsightsComponentName string

@description('The type of application being monitored.')
@allowed([
  'other'
  'web'
])
param applicationType string

@description('Indicates whether non-Entra ID based authentication is disabled.')
param disableLocalAuth bool

@description('The ingestion mode for data.')
@allowed([
  'ApplicationInsights'
  'ApplicationInsightsWithDiagnosticSettings'
  'LogAnalytics'
])
param ingestionMode string

@description('The kind of application that this component refers to, used to customize UI.')
@allowed([
  'ios'
  'java'
  'other'
  'phone'
  'store'
  'web'
])
param kind string

@description('The location of the resources.')
param location string

@description('The name of the Log Analytics Workspace.')
param logAnalyticsWorkspaceName string

// Create an Application Insights Component.
resource applicationInsightsComponent 'Microsoft.Insights/components@2020-02-02' = {
  name: applicationInsightsComponentName
  location: location
  kind: kind
  properties: {
    Application_Type: applicationType
    DisableLocalAuth: disableLocalAuth
    Flow_Type: 'Bluefield'
    IngestionMode: ingestionMode
    Request_Source: 'rest'
    WorkspaceResourceId: resourceId('Microsoft.OperationalInsights/workspaces', logAnalyticsWorkspaceName)
  }
}
