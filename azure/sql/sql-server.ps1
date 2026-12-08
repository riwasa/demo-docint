# File: sql-server.ps1
#
# Description: Creates a SQL Server.

# Get common functions and variables.
. "$PSScriptRoot\..\common.ps1"

$signedInUserJson = az ad signed-in-user show --output json
if ($LASTEXITCODE -ne 0) {
  throw "Unable to resolve the signed-in Azure CLI user. Run 'az login' with a user account in the deployment tenant."
}

$signedInUser = $signedInUserJson | ConvertFrom-Json -ErrorAction Stop
if ([string]::IsNullOrWhiteSpace($signedInUser.id) -or [string]::IsNullOrWhiteSpace($signedInUser.userPrincipalName)) {
  throw "The signed-in Azure CLI user must have an object ID and user principal name."
}

$clientIpAddress = ([string](Get-LocalPublicIp)).Trim()
$parsedIpAddress = $null
if (-not [System.Net.IPAddress]::TryParse($clientIpAddress, [ref]$parsedIpAddress) -or
    $parsedIpAddress.AddressFamily -ne [System.Net.Sockets.AddressFamily]::InterNetwork) {
  throw "Unable to resolve a valid public IPv4 address for the SQL Server firewall."
}

# Create a SQL Server.
Write-Host "Creating a SQL Server"

az deployment group create `
  --name "sqlServer" `
  --resource-group "$resourceGroupName" `
  --template-file "$PSScriptRoot\sql-server.bicep" `
  --parameters "@$PSScriptRoot\sql-server.parameters.json" `
  --parameters administratorLogin="$($signedInUser.userPrincipalName)" `
               administratorObjectId="$($signedInUser.id)" `
               clientIpAddress="$clientIpAddress" `
               location="$location" `
               sqlServerName="$sqlServerName"
               