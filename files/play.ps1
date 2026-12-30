# Turns the pretend headset on if needed, then starts the control app and Strayed.
$ErrorActionPreference = 'Stop'
if (Get-Process vrserver, vrmonitor -ErrorAction SilentlyContinue) {
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam').SteamPath
    $now = (Get-Content (Join-Path $steam 'config\steamvr.vrsettings') -Raw | ConvertFrom-Json).steamvr.forcedDriver
    if ($now -ne 'strayedkbm') { throw 'SteamVR is running with your real headset. Close SteamVR and try again.' }
} else { & "$PSScriptRoot\on.ps1" }
if (-not (Get-Process StrayedKBM -ErrorAction SilentlyContinue)) { Start-Process "$PSScriptRoot\StrayedKBM.exe" }
Start-Process 'steam://rungameid/2359470'
