
param storageAccountName string 
param location string 
param skuName string = 'Standard_LRS'
param kind string = 'StorageV2'
param blobContainerName bool = true


resource storageAccount 'Microsoft.Storage/storageAccounts@2021-04-01' = [for i in range(0,3):{

  name: '-${storageAccountName}${i}-cws'
  location: location
  sku: {
    name: skuName
  }
  kind: kind
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
}
}]
resource blobContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2021-04-01' = if (blobContainerName) {
  name: '${storageAccount[0].name}/default/mycontainer'
  properties: {
    publicAccess: 'None'
  }
}
 
output id string = storageAccount[0].id
output endpoint string = storageAccount[0].properties.primaryEndpoints.blob
