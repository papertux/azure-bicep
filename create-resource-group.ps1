param(
  [Parameter(Mandatory = $true)]
  [string]$ResourceGroupName,

  [Parameter(Mandatory = $true)]
  [string]$Location
)

$ErrorActionPreference = 'Stop'

Write-Host "Creating resource group '$ResourceGroupName' in '$Location'..."
New-AzResourceGroup -Name $ResourceGroupName -Location $Location -Force
Write-Host "Resource group created successfully."

