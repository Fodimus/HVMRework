param(
    [string]$Archive = (Join-Path $PSScriptRoot '../../Docs/Наблюдения/Арена/архив-боёв.json'),
    [string]$EventLog,
    [string]$MineLog,
    [string]$UnityEditor,
    [string]$CompanionLog,
    [string]$AccuracyLog,
    [string]$CriticalLog,
    [string]$ResourceLog,
    [string]$FactionLog,
    [string]$AllianceLog,
    [string]$EnchantmentLog,
    [string]$TaggedPetAuraLog,
    [string]$TaggedPetMatchLog,
    [string]$DefensivePetAuraLog,
    [string]$DefensivePetMatchLog,
    [string]$RavenWoundsLog,
    [string]$RavenWoundsMatchLog,
    [string]$FactionSkillMatchLog,
    [string]$CriticalPetAuraLog,
    [string]$UtilityPetAuraLog,
    [string]$UtilityPetMatchLog,
    [string]$AreaControlMatchLog,
    [string]$UltimateInjuryMatchLog,
    [string]$UltimateBypassMatchLog,
    [string]$EarlyHomingMatchLog
)
$ErrorActionPreference = 'Stop'
$project = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
if (-not $UnityEditor) {
    $versionLine = Get-Content (Join-Path $project 'ProjectSettings/ProjectVersion.txt') -TotalCount 1
    $version = $versionLine.Split(' ')[-1]
    $UnityEditor = Join-Path $env:ProgramFiles "Unity/Hub/Editor/$version/Editor"
}
$data = Join-Path $UnityEditor 'Data'
$framework = Join-Path $data 'MonoBleedingEdge/lib/mono/unityjit-win32'
$game = Join-Path $project 'Assets/BattleArena'
$tempOutput = Join-Path ([IO.Path]::GetTempPath()) ("ba-replay-" + [Guid]::NewGuid().ToString('N'))
New-Item -Path $tempOutput -ItemType Directory | Out-Null
$output = Join-Path $tempOutput 'VerifyReplay.exe'
$references = @('mscorlib.dll','System.dll','System.Core.dll','Facades/netstandard.dll') | ForEach-Object { "-r:" + (Join-Path $framework $_) }
$json = Join-Path $data 'Managed/Newtonsoft.Json.dll'
try {
    Copy-Item -LiteralPath $json -Destination $tempOutput
    $sources = @((Join-Path $PSScriptRoot 'Program.cs'), (Join-Path $PSScriptRoot 'UnityData.cs'), (Join-Path $PSScriptRoot 'PetBondChecks.cs'), (Join-Path $PSScriptRoot 'CompanionChecks.cs'), (Join-Path $PSScriptRoot 'AccuracyBondChecks.cs'), (Join-Path $PSScriptRoot 'CriticalBondChecks.cs'))
    $sources += (Get-ChildItem (Join-Path $game 'Combat') -File -Filter '*.cs').FullName
    $sources += Join-Path $PSScriptRoot 'ResourceTrace.cs'
    $sources += Join-Path $PSScriptRoot 'ResourceBondChecks.cs'
    $sources += Join-Path $PSScriptRoot 'FactionAuraReplay.cs'
    $sources += Join-Path $PSScriptRoot 'AllianceAuraReplay.cs'
    $sources += Join-Path $PSScriptRoot 'EnchantmentReplay.cs'
    $sources += Join-Path $PSScriptRoot 'TaggedPetAuraChecks.cs'
    $sources += Join-Path $PSScriptRoot 'TaggedPetMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'DefensivePetAuraChecks.cs'
    $sources += Join-Path $PSScriptRoot 'DefensivePetMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'RavenWoundsChecks.cs'
    $sources += Join-Path $PSScriptRoot 'RavenWoundsMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'FactionSkillMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'CriticalPetAuraChecks.cs'
    $sources += Join-Path $PSScriptRoot 'UtilityPetAuraChecks.cs'
    $sources += Join-Path $PSScriptRoot 'UtilityPetMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'AreaControlMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'UltimateInjuryChecks.cs'
    $sources += Join-Path $PSScriptRoot 'UltimateInjuryMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'UltimateBypassChecks.cs'
    $sources += Join-Path $PSScriptRoot 'EarlyHomingChecks.cs'
    $sources += Join-Path $PSScriptRoot 'InterruptStrikeChecks.cs'
    $sources += Join-Path $PSScriptRoot 'EarlyHomingMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'UltimateBypassMatchReplay.cs'
    $sources += Join-Path $PSScriptRoot 'EnchantressVolleyMatchReplay.cs'
    foreach ($part in @('FighterCatalog.cs','Campaign/CampaignCatalog.cs','Items/ItemCatalog.cs','Items/Enchanting/EquipmentEnchantmentCatalog.cs','Ranks/HeroRankBonuses.cs','Pets/PetCatalog.cs')) {
        $sources += (Join-Path $game $part)
    }
    & "$data/NetCoreRuntime/dotnet.exe" "$data/DotNetSdkRoslyn/csc.dll" -nologo -langversion:latest -optimize+ -nostdlib+ -nowarn:0649 "-out:$output" "-r:$json" @references @sources
    if ($LASTEXITCODE) { throw "Ошибка компиляции проверки ($LASTEXITCODE)" }
    & "$data/MonoBleedingEdge/bin/mono.exe" $output $game (Resolve-Path -LiteralPath $Archive).Path "$EventLog" "$MineLog" "$CompanionLog" "$AccuracyLog" "$CriticalLog" "$ResourceLog" "$FactionLog" "$AllianceLog" "$EnchantmentLog" "$TaggedPetAuraLog" "$TaggedPetMatchLog" "$DefensivePetAuraLog" "$DefensivePetMatchLog" "$RavenWoundsLog" "$RavenWoundsMatchLog" "$FactionSkillMatchLog" "$CriticalPetAuraLog" "$UtilityPetAuraLog" "$UtilityPetMatchLog" "$AreaControlMatchLog" "$UltimateInjuryMatchLog" "$UltimateBypassMatchLog" "$EarlyHomingMatchLog"
    if ($LASTEXITCODE) { throw "Ошибка сверки матча ($LASTEXITCODE)" }
} finally {
    foreach ($artifact in @($output, (Join-Path $tempOutput 'Newtonsoft.Json.dll'))) {
        if (Test-Path -LiteralPath $artifact) { Remove-Item -LiteralPath $artifact }
    }
    [IO.Directory]::Delete($tempOutput, $false)
}
