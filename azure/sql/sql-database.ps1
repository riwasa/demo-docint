# File: sql-database.ps1
#
# Description: Creates a SQL Database.

# Get common functions and variables.
. "$PSScriptRoot\..\common.ps1"

# Create a SQL Database.
Write-Host "Creating a SQL Database"

az deployment group create `
  --name "sqlDatabase" `
  --resource-group "$resourceGroupName" `
  --template-file "$PSScriptRoot\sql-database.bicep" `
  --parameters "@$PSScriptRoot\sql-database.parameters.json" `
  --parameters location="$location" `
               sqlDatabaseName="$sqlDatabaseName" `
               sqlServerName="$sqlServerName"               
