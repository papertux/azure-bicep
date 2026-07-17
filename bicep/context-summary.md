# Bicep context summary

## Purpose

- Create a simple Entra app registration and service principal.
- Optionally grant Reader access for subscription-scoped Azure queries such as Resource Graph.

## Files

- main.bicep: tenant-scoped entry point.
- app-registration.bicep: creates the app registration and service principal.
- role-assignment.bicep: creates the Reader role assignment at subscription scope.
- main.parameters.json: deployment parameter values.

## Behavior

- Creates an Entra application registration.
- Creates a service principal for that application.
- Outputs appId and servicePrincipalId.
- Optionally assigns Reader access when a subscription ID is supplied.

## Constraints

- Uses Microsoft Graph Bicep dynamic types.
- App registration is deployed at tenant scope.
- Role assignment is deployed at subscription scope.
- This is not an OIDC/federated identity setup.

## Deploy

```powershell
az deployment tenant create `
  --location eastus `
  --template-file .\bicep\main.bicep `
  --parameters @.\bicep\main.parameters.json `
  --name "bicep-app-registration-$(Get-Date -Format 'yyyyMMddHHmmss')"
```

## Notes

- To include the optional Reader role assignment, pass a subscription ID as a parameter.
- The deployment account must have permission to create app registrations and role assignments in Entra ID/Azure.
