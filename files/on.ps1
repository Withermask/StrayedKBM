# Turns the pretend headset on. Close SteamVR first.
param([string]$SettingsPath, [switch]$SettingsOnly)
$ErrorActionPreference = 'Stop'
$driver = Join-Path $PSScriptRoot 'strayedkbm'
$backup = Join-Path $PSScriptRoot 'backup'
$saved = Join-Path $backup 'forcedDriver.json'
$utf8 = New-Object System.Text.UTF8Encoding($false)

$steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam').SteamPath
$vrpathreg = Join-Path $steam 'steamapps\common\SteamVR\bin\win64\vrpathreg.exe'
if (-not $SettingsPath) { $SettingsPath = Join-Path $steam 'config\steamvr.vrsettings' }
if (-not $SettingsOnly) {
    if (Get-Process vrserver, vrmonitor -ErrorAction SilentlyContinue) { throw 'SteamVR is running. Close it and try again.' }
    if (-not (Test-Path $vrpathreg)) { throw "SteamVR was not found at $vrpathreg" }
    if (-not (Test-Path "$driver\bin\win64\driver_strayedkbm.dll")) { throw 'The driver files are missing.' }
}
$text = [IO.File]::ReadAllText($SettingsPath)
$json = $text | ConvertFrom-Json
if (-not (Test-Path $saved)) {
    New-Item -ItemType Directory -Force $backup | Out-Null
    Copy-Item $SettingsPath (Join-Path $backup 'steamvr.vrsettings')
    $had = ($null -ne $json.steamvr) -and ($json.steamvr.PSObject.Properties.Name -contains 'forcedDriver') -and
        ($json.steamvr.forcedDriver -ne 'strayedkbm')  # left by another copy of this tool, not the owner's setting
    $value = if ($had) { [string]$json.steamvr.forcedDriver } else { '' }
    [IO.File]::WriteAllText($saved, (@{ had = $had; value = $value } | ConvertTo-Json), $utf8)
}
if ($json.steamvr.forcedDriver -ne 'strayedkbm') {
    # Edit only this one value so the rest of the file stays exactly as it was.
    if ($json.steamvr.PSObject.Properties.Name -contains 'forcedDriver') {
        $new = [regex]::Replace($text, '("forcedDriver"\s*:\s*)"(?:[^"\\]|\\.)*"', '$1"strayedkbm"')
    } elseif ($json.steamvr) {
        $new = ([regex]'"steamvr"\s*:\s*\{').Replace($text, '$0"forcedDriver" : "strayedkbm",', 1)
    } else { throw 'Start SteamVR once normally so it creates its settings, then try again.' }
    if (($new | ConvertFrom-Json).steamvr.forcedDriver -ne 'strayedkbm') { throw 'Could not update the SteamVR settings; nothing was changed.' }
    [IO.File]::WriteAllText($SettingsPath, $new, $utf8)
}
if (-not $SettingsOnly) {
    # Only one copy may be registered, so drop any older one.
    $paths = Join-Path $env:LOCALAPPDATA 'openvr\openvrpaths.vrpath'
    if (Test-Path $paths) {
        foreach ($d in @((Get-Content $paths -Raw | ConvertFrom-Json).external_drivers)) {
            if ($d -and (Split-Path $d -Leaf) -eq 'strayedkbm' -and $d.TrimEnd('\') -ne $driver) { & $vrpathreg removedriver $d }
        }
    }
    & $vrpathreg adddriver $driver
    if ($LASTEXITCODE) { throw "vrpathreg failed with code $LASTEXITCODE. Run off.ps1 to undo." }
}
Write-Host 'StrayedKBM is ON. SteamVR will use the pretend headset until you turn it off.'
