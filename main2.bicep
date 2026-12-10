

@minLength(3)
@maxLength(14)
param storageAccountName string


@description('location of the storage account')
param location string = resourceGroup().location

@allowed([
  'Standard_LRS'
  'Standard_GRS'
  ]
)
param skuName string = 'Standard_LRS'

param kind string = 'StorageV2'

param blobContainerName bool = true

var uniquesuffix = substring(uniqueString(resourceGroup().id, storageAccountName), 0, 8)
var storageAccountNameWithSuffix = 'st${storageAccountName}${uniquesuffix}'


resource storageAccount 'Microsoft.Storage/storageAccounts@2021-04-01' = {

  name: storageAccountNameWithSuffix
  location: location
  sku: {
    name: skuName
  }
  kind: kind
}
 
resource blobContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2021-04-01' = if (blobContainerName) {
  name: '${storageAccount.name}/default/mycontainer'
  properties: {
    publicAccess: 'None'
  }
}
