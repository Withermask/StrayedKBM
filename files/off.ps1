# Turns the pretend headset off and puts the SteamVR setting back. Close SteamVR first.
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
    & $vrpathreg removedriver $driver
    if ($LASTEXITCODE) { Write-Warning "vrpathreg returned code $LASTEXITCODE; the driver may not have been registered." }
}
$old = if (Test-Path $saved) { Get-Content $saved -Raw | ConvertFrom-Json } else { $null }
$text = [IO.File]::ReadAllText($SettingsPath)
if (($text | ConvertFrom-Json).steamvr.forcedDriver -eq 'strayedkbm') {
    if ($old -and $old.had) {
        $value = ConvertTo-Json ([string]$old.value)
        $new = [regex]::Replace($text, '("forcedDriver"\s*:\s*)"strayedkbm"', { param($m) $m.Groups[1].Value + $value })
    } else {
        # Also handles the entry being last, in case SteamVR has rewritten the file.
        $new = [regex]::Replace($text, '"forcedDriver"\s*:\s*"strayedkbm"\s*,', '')
        $new = [regex]::Replace($new, ',\s*"forcedDriver"\s*:\s*"strayedkbm"', '')
        $new = [regex]::Replace($new, '"forcedDriver"\s*:\s*"strayedkbm"', '')
    }
    $check = ($new | ConvertFrom-Json).steamvr.forcedDriver
    if ($check -eq 'strayedkbm') { throw 'Could not restore the SteamVR setting; the backup was kept.' }
    [IO.File]::WriteAllText($SettingsPath, $new, $utf8)
}
if (Test-Path $backup) { Remove-Item $backup -Recurse -Force }
Write-Host 'StrayedKBM is OFF. SteamVR will use your real headset.'
