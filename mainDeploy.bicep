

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

param deployBlobContainer bool = true

param subnetNames array = [
  'frontend'
  'backend'
  'database'
]


var uniquesuffix = substring(uniqueString(resourceGroup().id, storageAccountName), 0, 8)
var storageAccountNameWithSuffix = 'st${storageAccountName}${uniquesuffix}'

module nsg 'modules/nsg.bicep' = {
  name: 'nsgdeployment'
  params: {
    nsgName: 'nsg-${uniquesuffix}'
    location: location
  }
}

module network 'modules/network.bicep' = {
  name: 'networkdeployment'
  params: {
    VnetName: 'vnet-${uniquesuffix}'
    location: location
    subnetNames: subnetNames
    nsgId: nsg.outputs.id
  }
}

module storage 'modules/storage.bicep' = {
  name: 'stroragedeployment'
  params: {
    storageAccountName: storageAccountNameWithSuffix
    location: location
    skuName: skuName
    kind: kind
    blobContainerName: deployBlobContainer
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
