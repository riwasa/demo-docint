# File: common.ps1
#
# Description: Common functions and variables for Azure resource management scripts.

# **************************************************
# Global values.
# **************************************************

# Azure region.
$location = "westus3"
$locationName = "West US 3"

# Resource name prefix.
$resourceNamePrefix = "rie-demo-docint"
$resourceNameRawPrefix = "riedemodocint"

# Resource Group.
$resourceGroupName = "$($resourceNamePrefix)-rg"

# ***********************************************
# Resource values.
# ***********************************************

# Application Insights Component.
$applicationInsightsComponentName = "$($resourceNamePrefix)-appi"

# Log Analytics Workspace.
$logAnalyticsWorkspaceName = "$($resourceNamePrefix)-log"

# SQL Database and server.
$sqlDatabaseName = "$($resourceNamePrefix)-sqldb"
$sqlServerName = "$($resourceNamePrefix)-sql"




# Storage.
$trainingStorageAccountName = "$($resourceNameRawPrefix)trainst"

# ***********************************************
# Utility functions.
# ***********************************************

# Function to get the public IP address of the local machine.
function Get-LocalPublicIp {
  $localPublicIp = $(Invoke-RestMethod -Uri https://ipinfo.io/ip)
  return $localPublicIp
}

# Function to ask the user to enter a password for use in a resource.
function Get-Password {
  param (
    $message
  )

  $password = Read-Host "Please enter a password to use for $message" -MaskInput
  $confirmPassword = Read-Host "Please re-enter the password to confirm" -MaskInput

  if ($password -ceq $confirmPassword) {
      $password
   } else {
      Write-Host "ERROR: Passwords do not match"
      exit
  }
}
