targetScope = 'tenant'

extension 'br:mcr.microsoft.com/bicep/extensions/microsoftgraph/v1.0:1.0.0'

@description('Display name for the Entra application registration.')
param appDisplayName string = 'bicep-workload-identity-app'

@description('Subscription ID to grant Reader access to the service principal. Leave empty to skip role assignment.')
param subscriptionId string = ''

module appRegistration 'app-registration.bicep' = {
  name: 'app-registration-deployment'
  params: {
    appDisplayName: appDisplayName
  }
}

module roleAssignment 'role-assignment.bicep' = if (!empty(subscriptionId)) {
  name: 'role-assignment-deployment'
  scope: subscription(subscriptionId)
  params: {
    principalId: appRegistration.outputs.servicePrincipalId
    roleAssignmentName: guid(subscriptionId, appDisplayName, 'Reader')
  }
}

output appRegistrationId string = appRegistration.outputs.appRegistrationId
output appRegistrationAppId string = appRegistration.outputs.appRegistrationAppId
output servicePrincipalId string = appRegistration.outputs.servicePrincipalId
output roleAssignmentId string = empty(subscriptionId)
  ? ''
  : (roleAssignment != null ? roleAssignment.outputs.roleAssignmentId : '')
