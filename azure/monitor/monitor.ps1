# File: monitor.ps1
#
# Description: Creates Azure Monitor resources.

# Get common functions and variables.
. "$PSScriptRoot/../common.ps1"

# Create a Log Analytics Woprkspace.
Write-Host "Creating a Log Analytics Workspace"

az deployment group create `
  --name "logAnalyticsWorkspace" `
  --resource-group "$resourceGroupName" `
  --template-file "log-analytics.bicep" `
  --parameters 'log-analytics.parameters.json' `
  --parameters logAnalyticsWorkspaceName="$logAnalyticsWorkspaceName" `
               location="$location"

# Create an Application Insights Component.
Write-Host "Creating an Application Insights Component"

az deployment group create `
  --name "applicationInsightsComponent" `
  --resource-group "$resourceGroupName" `
  --template-file "application-insights.bicep" `
  --parameters 'application-insights.parameters.json' `
  --parameters applicationInsightsComponentName="$applicationInsightsComponentName" `
               location="$location" `
               logAnalyticsWorkspaceName="$logAnalyticsWorkspaceName"
