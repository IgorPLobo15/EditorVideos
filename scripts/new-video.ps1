param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_-]*$')]
    [string]$Name
)

$ErrorActionPreference = "Stop"
$projectPath = Join-Path "work" $Name

if (Test-Path $projectPath) {
    throw "O projeto '$projectPath' ja existe."
}

New-Item -ItemType Directory -Force -Path "work" | Out-Null
npx hyperframes init $projectPath

Write-Host "Projeto criado em $projectPath" -ForegroundColor Green
Write-Host "Coloque o material bruto dentro dele e siga AGENTS.md. A pasta work nao deve ser enviada ao GitHub."

