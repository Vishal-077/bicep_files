param VnetName string 
param location string = resourceGroup().location

@description('One subnet is created for each name in this array, address prefixes are automatically assigned from the loop index')
param subnetNames array

param addressPrefix string = '10.0.0.0/16'

@description('The ID of the network security group to associate with the subnets')
param nsgId string

resource vnet 'Microsoft.Network/virtualNetworks@2021-05-01' = {
  name: VnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [for (name ,i) in subnetNames: {
      name: name
      properties: {
        addressPrefix: '10.0.${i}.0/24'
        networkSecurityGroup: {
          id: nsgId
        }
      }
    }]
  }
}
output vnetId string = vnet.id
