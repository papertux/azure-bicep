targetScope = 'tenant'

extension 'br:mcr.microsoft.com/bicep/extensions/microsoftgraph/v1.0:1.0.0'

@description('Display name for the Entra application registration.')
param appDisplayName string

resource appRegistration 'Microsoft.Graph/applications@v1.0' = {
  uniqueName: toLower(replace(appDisplayName, ' ', '-'))
  displayName: appDisplayName
  signInAudience: 'AzureADMyOrg'
  web: {
    redirectUris: []
  }
}

resource servicePrincipal 'Microsoft.Graph/servicePrincipals@v1.0' = {
  appId: appRegistration.appId
}

output appRegistrationId string = appRegistration.id
output appRegistrationAppId string = appRegistration.appId
output servicePrincipalId string = servicePrincipal.id
