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
    # The replay checks live with the Unity tests (Assets/BattleArena/Tests/Domain/Replay); the NUnit wrappers stay out.
    $replay = Join-Path $game 'Tests/Domain/Replay'
    $sources = @((Get-ChildItem $replay -File -Filter '*.cs' | Where-Object { $_.Name -notlike '*Tests.cs' }).FullName)
    $sources += (Get-ChildItem (Join-Path $game 'Domain') -File -Filter '*.cs' -Recurse | Where-Object { $_.FullName -notlike '*\Gameplay\*' }).FullName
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
