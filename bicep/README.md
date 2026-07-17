# Entra workload identity federation with Bicep

This folder contains a tenant-scoped Bicep deployment that creates an Entra application registration and a federated identity credential for an external identity provider such as GitHub Actions.

## Files

- main.bicep: the deployment template
- main.parameters.json: example parameter values
- deploy.ps1: PowerShell wrapper to deploy the template at tenant scope

## Usage

Run the deployment script from this folder:

```powershell
./deploy.ps1 -Location eastus
```

To validate the template locally:

```bash
az bicep build --file main.bicep
```

Update the parameters in main.parameters.json to match your external identity provider, including the issuer, audience, and subject claim.
