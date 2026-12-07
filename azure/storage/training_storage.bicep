// *****************************************************************************
//
// File:        key_vault.bicep
//
// Description: Creates a Key Vault.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.
//
// *****************************************************************************

@description('The access tier for the Storage Account.')
@allowed([
  'Cold'
  'Cool'
  'Hot'
  'Premium'
])
param accessTier string

@description('Indicates if public access is allowed to blobs and containers.')
param allowBlobPublicAccess bool

@description('Indicates if replication across Entra tenants is allowed.')
param allowCrossTenantReplication bool

@description('Indicates if access by the shared key is allowed.')
param allowSharedKeyAccess bool

@description('Indicates if OAuth is the default authentication method.')
param defaultToOAuthAuthentication bool

@description('The DNS endpoint type of the Storage Account.')
@allowed([
  'AzureDnsZone'
  'Standard'
])
param dnsEndpointType string

@description('The kind of the Storage Account.')
@allowed([
  'BlobStorage'
  'BlockBlobStorage'
  'FileStorage'
  'Storage'
  'StorageV2'
])
param kind string

@description('Indicates if large file shares are enabled.')
@allowed([
  'Disabled'
  'Enabled'
])
param largeFileSharesState string

@description('The local IP address of the developer machine.')
param localIpAddress string

@description('The location of the resources.')
param location string

@description('The minimum version of TLS.')
@allowed([
  'TLS1_0'
  'TLS1_1'
  'TLS1_2'
  'TLS1_3'
])
param minimumTlsVersion string

@description('Indicates if traffic is bypassed for specific scenarios. Either None or combination of AzureServices, Logging, and/or Metrics.')
param networkAclsBypass string

@description('The default action when no other rules match.')
@allowed([
  'Allow'
  'Deny'
])
param networkAclsDefaultAction string

@description('Indicates if public network access is allowed.')
@allowed([
  'Disabled'
  'Enabled'
  'SecuredByPerimeter'
])
param publicNetworkAccess string

@description('The name of the SKU.')
@allowed([
  'Premium_LRS'
  'Premium_ZRS'
  'Standard_GRS'
  'Standard_GZRS'
  'Standard_LRS'
  'Standard_RAGRS'
  'Standard_RAGZRS'
  'Standard_ZRS'
])
param skuName string

@description('The name of the Storage Account.')
param storageAccountName string

@description('Indicates if only https traffic is allowed.')
param supportsHttpsTrafficOnly bool

// Create a Storage Account.
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  kind: kind
  // properties: {
  //   accessTier: accessTier
  //   allowBlobPublicAccess: allowBlobPublicAccess
  //   allowCrossTenantReplication: allowCrossTenantReplication
  //   allowSharedKeyAccess: allowSharedKeyAccess
  //   defaultToOAuthAuthentication: defaultToOAuthAuthentication
  //   dnsEndpointType: dnsEndpointType
  //   largeFileSharesState: largeFileSharesState
  //   minimumTlsVersion: minimumTlsVersion
  //   networkAcls: {
  //     bypass: networkAclsBypass
  //     defaultAction: networkAclsDefaultAction
  //     ipRules: [
  //       {
  //         action: 'Allow'
  //         value: localIpAddress
  //       }
  //     ]
  //   }
  //   publicNetworkAccess: publicNetworkAccess
  //   supportsHttpsTrafficOnly: supportsHttpsTrafficOnly
  // }
  sku: {
    name: skuName
  }
}
/*
// Create CORS rules.
resource blobServices 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  name: 'default'
  parent: storageAccount
  properties: {
    cors: {
      corsRules: [
        {
          allowedHeaders: [
            '*'
          ]
          allowedMethods: [
            'DELETE'
            'GET'
            'HEAD'
            'MERGE'
            'OPTIONS'
            'PATCH'
            'POST'
            'PUT'
          ]
          allowedOrigins: [
            'https://documentintelligence.ai.azure.com'
          ]
          exposedHeaders: [
            '*'
          ]
          maxAgeInSeconds: 120
        }
      ]
    }
    deleteRetentionPolicy: {
      allowPermanentDelete: false
      days: 7
      enabled: true
    }
  }
}

// Create a container for training files.
resource trainContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  name: 'train'
  parent: blobServices
  properties: {
    publicAccess: 'None'
  }
}
*/
