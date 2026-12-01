# Runs the Verification scenarios against a Development Player. See run_verification.py for options.
# Example from the repository root:
#   ./HVMRework/Tools/run_verification.ps1 -Player Builds/BattleArena-Dev-x64/BattleArena.exe
param(
    [Parameter(Mandatory = $true)][string]$Player,
    [string]$Service = '',
    [int]$Jobs = 3,
    [switch]$Discover,
    [switch]$WriteManifest,
    [string[]]$Only = @()
)
$ErrorActionPreference = 'Stop'
$script = Join-Path $PSScriptRoot 'run_verification.py'
$arguments = @('-I', $script, '--player', $Player, '--jobs', $Jobs)
if ($Service) { $arguments += @('--service', $Service) }
if ($Discover) { $arguments += '--discover' }
if ($WriteManifest) { $arguments += '--write-manifest' }
if ($Only.Count -gt 0) { $arguments += @('--only') + $Only }
& python @arguments
exit $LASTEXITCODE
