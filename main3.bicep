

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


var uniquesuffix = substring(uniqueString(resourceGroup().id, storageAccountName), 0, 8)
var storageAccountNameWithSuffix = 'st${storageAccountName}${uniquesuffix}'


 module storage 'modules/storage.bicep' = {
  name: 'stroragedeployment'
  params: {
    storageAccountName: storageAccountNameWithSuffix
    location: location
    skuName: skuName
    kind: kind
  }
}

module webapp 'modules/webapp.bicep' = {
  name: 'webappdeployment'
  params: {
    name: 'app-${uniquesuffix}'
    location: location
    storageEndpoint: storage.outputs.endpoint
  }
}

output url string = webapp.outputs.webAppUrl
