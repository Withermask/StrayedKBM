# Restores the real headset, then removes the program, its settings and its shortcuts.
param([string]$StartMenu = [Environment]::GetFolderPath('Programs'),
      [string]$Desktop = [Environment]::GetFolderPath('Desktop'),
      [switch]$SkipChecks, [switch]$Yes)  # for testing
$ErrorActionPreference = 'Stop'
if (-not (Test-Path "$PSScriptRoot\StrayedKBM.exe")) { throw 'StrayedKBM is not installed here.' }
if (-not $Yes -and (Read-Host 'Remove StrayedKBM, its settings and saved gun positions? (y/n)') -notmatch '^y') { Write-Host 'Nothing was removed.'; return }
if (-not $SkipChecks) {
    if (Get-Process StrayedKBM -ErrorAction SilentlyContinue) { throw 'Close StrayedKBM and try again.' }
    & "$PSScriptRoot\off.ps1"
}
Remove-Item "$Desktop\Strayed (mouse and keyboard).lnk" -Force -ErrorAction SilentlyContinue
foreach ($n in 'Strayed (mouse and keyboard)', 'Use my real headset', 'Uninstall StrayedKBM') { Remove-Item "$StartMenu\StrayedKBM\$n.lnk" -Force -ErrorAction SilentlyContinue }
# Only our own files, in case something else was put in these folders.
Remove-Item "$PSScriptRoot\strayedkbm" -Recurse -Force
foreach ($n in 'StrayedKBM.exe', 'capture.log', 'on.ps1', 'off.ps1', 'play.ps1', 'run.ps1', 'uninstall.ps1') { Remove-Item "$PSScriptRoot\$n" -Force -ErrorAction SilentlyContinue }
foreach ($d in "$StartMenu\StrayedKBM", $PSScriptRoot) { if ((Test-Path $d) -and -not (Get-ChildItem $d -Force)) { Remove-Item $d } }
Write-Host 'StrayedKBM was removed.'
