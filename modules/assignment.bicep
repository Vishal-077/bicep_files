
targetScope = 'resourceGroup'

param policyDefinitionId string
param tagName string

resource assignment 'Microsoft.Authorization/policyAssignments@2023-04-01' = {
  name: 'require-environment-tag-assignment'
  properties: {
    displayName: 'Require Environment tag'
    description: 'Enforces the required tag in this Resource Group.'
    policyDefinitionId: policyDefinitionId
    parameters: {
      tagName: {
        value: tagName
      }
    }
    nonComplianceMessages: [
      {
        message: 'Every resource must contain the required Environment tag.'
      }
    ]
  }
}

output assignmentId string = assignment.id
