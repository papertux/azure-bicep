# Deployment checklist

## 1. Confirm identity

```powershell
az account show --query "{tenantId:tenantId, subscriptionId:id, user:user.name}" -o table
az ad signed-in-user show --query "{id:id, userPrincipalName:userPrincipalName}" -o table
```

## 2. Refresh Azure CLI sign-in

```powershell
az logout
az login
```

## 3. Get your object ID

```powershell
$objectId = az ad signed-in-user show --query id -o tsv
Write-Host $objectId
```

## 4. Assign Owner at the correct scope

### If using a management group

```powershell
az role assignment create `
  --scope "/providers/Microsoft.Management/managementGroups/<management-group-id>" `
  --assignee-object-id $objectId `
  --role "Owner" `
  --assignee-principal-type User
```

### If using a subscription

```powershell
az role assignment create `
  --scope "/subscriptions/<subscription-id>" `
  --assignee-object-id $objectId `
  --role "Owner" `
  --assignee-principal-type User
```

## 5. Ensure Entra role access

Ask a tenant admin to assign one of these roles in Microsoft Entra ID:

- Application Administrator
- Cloud Application Administrator
- Global Administrator

## 6. Wait a few minutes

Role propagation can take several minutes.

## 7. Retry the deployment

```powershell
az deployment tenant create `
  --location eastus `
  --template-file ".\bicep\main.bicep" `
  --parameters "@.\bicep\main.parameters.json" `
  --name "bicep-app-registration"
```

## 8. If it still fails

Look for one of these specific errors:

- `Microsoft.Resources/deployments/validate/action` → Azure RBAC scope issue
- `Microsoft.Authorization/roleAssignments/write` → role assignment permission issue
