param name string
param location string
param storageEndpoint string

resource appServicePlan 'Microsoft.Web/serverfarms@2021-02-01' = {
  name: '${name}-plan'
  location: location
  sku: {
    name: 'F1'
    tier: 'free'
  }
  kind: 'linux'
  properties: {
    reserved: true
  }
}

resource webApp 'Microsoft.Web/sites@2021-02-01' = {
  name: name
  location: location
  kind: 'app,linux'
  properties: {
    serverFarmId: appServicePlan.id
    siteConfig: {
      linuxFxVersion: 'Node/20-lts'
      appSettings: [
        {
          name: 'STORAGE_ENDPOINT'
          value: storageEndpoint
        }
      ]
    }
  }
}

output webAppUrl string = 'https://${webApp.properties.defaultHostName}'
