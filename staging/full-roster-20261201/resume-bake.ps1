$staging = 'D:\Ripoff\HVMRework\staging\full-roster-20261201'
if (Get-Process -Id 65748 -ErrorAction SilentlyContinue) { Wait-Process -Id 65748 -ErrorAction SilentlyContinue }
$env:OPENBLAS_NUM_THREADS='1'
$env:OMP_NUM_THREADS='1'
$families=(Get-Content -Raw "$env:TEMP/ba-figure-rig-fix-20261201.json" | ConvertFrom-Json)
$ids=@($families.psobject.Properties | ForEach-Object { $_.Value.ids } | Sort-Object -Unique)
Set-Location 'D:\Ripoff\HVMRework\HVMRework'
python -u Tools/import_battle_figures.py --all --output $staging --jobs 8 --source-manifest "$staging/Sources.json" --rebake @ids > "$staging/final-bake.log" 2> "$staging/final-errors.log"
exit $LASTEXITCODE
