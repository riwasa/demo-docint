# Azure Infrastructure-as-Code files

This folder contains Infrastructure-as-Code (IaC) scripts and templates to create Azure resources.

## Files

Folder | Description
------ | ----------- 
monitor | Log Analytics and Application Insights files.
resource-group | Resource Group files.
sql | SQL Database files.

## Instructions

1. Edit common.ps1 and change the following
    - location and locationName to the desired Azure region.
    - resourceNamePrefix as a preface for all resource names.
    - resourceNameRawPrefix as a preface for all resource names that only allow alphanumeric characters, such as Storage Accounts.
2. Run resource-group\resource-group.ps1 to create the Resource Group.
3. Sign in to Azure CLI with `az login` using a user account in the deployment tenant and select the target subscription with `az account set --subscription <subscription>`.
4. Run `sql\sql-server.ps1` to create or update the SQL Server. The script sets the signed-in Azure CLI user as the Microsoft Entra administrator and enforces Entra-only authentication for every database on the server. SQL username/password authentication is disabled. It also detects the client's public IPv4 address using `Get-LocalPublicIp` and passes it as `clientIpAddress` to configure the server firewall. The deploying user needs permission to set the server administrator and Entra-only authentication (for example, SQL Server Contributor and SQL Security Manager).
