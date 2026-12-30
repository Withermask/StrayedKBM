# Runs one of the other scripts and keeps the window open so its message can be read.
param([ValidateSet('install', 'play', 'on', 'off', 'uninstall')][string]$Action)
try { & "$PSScriptRoot\$Action.ps1"; if ($Action -eq 'play') { return } }
catch { Write-Host "`n$($_.Exception.Message)" -ForegroundColor Red }
Read-Host "`nPress Enter to close"
