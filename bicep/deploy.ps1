param(
  [string]$Location = 'eastus',
  [string]$DeploymentName = "bicep-setup-$(Get-Date -Format 'yyyyMMddHHmmss')"
)

$ErrorActionPreference = 'Stop'

Write-Host "Deploying tenant-scoped Bicep template for the Entra app registration..."
az deployment tenant create `
  --location $Location `
  --template-file (Join-Path $PSScriptRoot 'main.bicep') `
  --parameters (Join-Path $PSScriptRoot 'main.parameters.json') `
  --name $DeploymentName
