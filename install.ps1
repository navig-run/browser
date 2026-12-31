#Requires -Version 5
<#
  Installs NAVIG Browser for the current user. No admin rights, no network access.
  Your default browser stays as it is. Run it again with a newer version to update.
#>
[CmdletBinding()]
param([switch]$DryRun)

$ErrorActionPreference = 'Stop'
$here  = Split-Path -Parent $MyInvocation.MyCommand.Path
$dir   = Join-Path $env:LOCALAPPDATA 'Programs\NAVIG Browser'
$exe   = Join-Path $dir 'navig-browser.exe'
$link  = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\NAVIG Browser.lnk'
$files = 'navig-browser.exe', 'navig-browser-notices.txt', 'LICENSE', 'uninstall.ps1'

foreach ($f in $files) {
    if (-not (Test-Path -LiteralPath (Join-Path $here $f))) { throw "$f is missing. Unpack the whole ZIP first, then run install.ps1 from that folder." }
}

# The web engine is a part of Windows 11, and of nearly every Windows 10.
$id = '{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}'
$engine = 'HKLM:\SOFTWARE\WOW6432Node', 'HKLM:\SOFTWARE', 'HKCU:\Software' | ForEach-Object {
    (Get-ItemProperty -Path "$_\Microsoft\EdgeUpdate\Clients\$id" -Name pv -ErrorAction SilentlyContinue).pv
} | Where-Object { $_ -and $_ -ne '0.0.0.0' } | Select-Object -First 1

Write-Host ('NAVIG Browser' + $(if ($DryRun) { ' (dry run, nothing is written)' }))
Write-Host "  program    $dir"
Write-Host "  shortcut   $link"
Write-Host ('  web engine ' + $(if ($engine) { "WebView2 $engine" } else { 'WebView2 was not found' }))
if (-not $engine) { Write-Warning 'NAVIG Browser needs the Microsoft WebView2 Runtime: https://developer.microsoft.com/microsoft-edge/webview2/' }

if (Get-Process -Name 'navig-browser' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe }) {
    throw 'NAVIG Browser is running. Quit it with the menu, then run this again.'
}
if ($DryRun) { return }

New-Item -ItemType Directory -Force -Path $dir | Out-Null
foreach ($f in $files) { Copy-Item -LiteralPath (Join-Path $here $f) -Destination $dir -Force }

$shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($link)
$shortcut.TargetPath = $exe
$shortcut.WorkingDirectory = $dir
$shortcut.Description = 'NAVIG Browser'
$shortcut.Save()

Write-Host 'Done. NAVIG Browser is in the Start menu.'
