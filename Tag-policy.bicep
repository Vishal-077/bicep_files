
targetScope = 'subscription'

@description('Resource Group where the policy must apply')
param resourceGroupName string = 'rg-dev'

@description('Mandatory tag key')
param tagName string = 'Environment'

// Create custom Azure Policy definition
resource requireTagPolicy 'Microsoft.Authorization/policyDefinitions@2023-04-01' = {
  name: 'require-environment-tag'
  properties: {
    displayName: 'Require Environment tag on resources'
    description: 'Denies resource creation or updates when the required tag is missing.'
    policyType: 'Custom'
    mode: 'Indexed'
    metadata: {
      category: 'Tags'
      version: '1.0.0'
    }
    parameters: {
      tagName: {
        type: 'String'
        metadata: {
          displayName: 'Required tag name'
          description: 'The tag that must exist on resources.'
        }
      }
    }
    policyRule: {
      if: {
        field: 'tags[${tagName}]'
        exists: 'false'
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

// Assign policy to only the specified Resource Group
module policyAssignment 'modules/assignment.bicep' = {
  name: 'assign-required-tag-policy'
  scope: resourceGroup(resourceGroupName)
  params: {
    policyDefinitionId: requireTagPolicy.id
    tagName: tagName
  }
}
