# File: resource-group.ps1
#
# Description: Creates a Resource Group.

# Get common functions and variables.
. $PSScriptRoot\..\common.ps1

# Create a Resource Group.
Write-Host "Creating a Resource Group"

az deployment sub create `
  --name "$($resourceNamePrefix)_$($location)_resource_group" `
  --location $location `
  --template-file "resource-group.bicep" `
  --parameters name="$resourceGroupName" `
               location="$location"