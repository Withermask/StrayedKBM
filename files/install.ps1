# Copies StrayedKBM into your user folder and adds shortcuts. Needs no administrator rights.
# Run it again to update; your settings and gun positions are kept.
param([string]$Target = (Join-Path $env:LOCALAPPDATA 'Programs\StrayedKBM'),
      [string]$StartMenu = [Environment]::GetFolderPath('Programs'),
      [string]$Desktop = [Environment]::GetFolderPath('Desktop'),
      [switch]$SkipChecks)  # SkipChecks is for testing
$ErrorActionPreference = 'Stop'
$files = 'StrayedKBM.exe', 'on.ps1', 'off.ps1', 'play.ps1', 'run.ps1', 'uninstall.ps1', 'strayedkbm\driver.vrdrivermanifest',
    'strayedkbm\bin\win64\driver_strayedkbm.dll', 'strayedkbm\resources\settings\default.vrsettings', 'strayedkbm\settings.ini'
foreach ($f in $files) { if (-not (Test-Path "$PSScriptRoot\$f")) { throw "$f is missing. Extract the whole zip first, then run Install again." } }
if (-not $SkipChecks) {
    if (Get-Process StrayedKBM, vrserver, vrmonitor -ErrorAction SilentlyContinue) { throw 'Close Strayed, SteamVR and StrayedKBM first, then run Install again.' }
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
    if (-not $steam) { throw 'Steam was not found. Install Steam, SteamVR and Strayed first.' }
    if (-not (Test-Path (Join-Path $steam 'steamapps\common\SteamVR\bin\win64\vrpathreg.exe'))) { throw 'SteamVR was not found in the main Steam folder. Install SteamVR there, start it once, then run Install again.' }
}
foreach ($f in $files) {
    $to = Join-Path $Target $f
    if ($f -like '*settings.ini' -and (Test-Path $to)) { continue }  # keep the owner's settings
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    Copy-Item "$PSScriptRoot\$f" $to -Force
}
$shell = New-Object -ComObject WScript.Shell
function Add-Shortcut($path, $action) {
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    $s = $shell.CreateShortcut($path)
    $s.TargetPath = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    $s.Arguments = "-NoProfile -ExecutionPolicy Bypass -File `"$Target\run.ps1`" $action"
    $s.WorkingDirectory = $env:SystemRoot  # not the install folder, so Uninstall can remove it
    $s.IconLocation = "$Target\StrayedKBM.exe,0"
    $s.Save()
}
Add-Shortcut "$Desktop\Strayed (mouse and keyboard).lnk" play
Add-Shortcut "$StartMenu\StrayedKBM\Strayed (mouse and keyboard).lnk" play
Add-Shortcut "$StartMenu\StrayedKBM\Use my real headset.lnk" off
Add-Shortcut "$StartMenu\StrayedKBM\Uninstall StrayedKBM.lnk" uninstall
Write-Host "Installed in $Target"
Write-Host 'Start it with the "Strayed (mouse and keyboard)" shortcut on your desktop.'
