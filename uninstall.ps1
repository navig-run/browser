#Requires -Version 5
<#
  Removes NAVIG Browser for the current user. Your tabs, sign-ins and saved pages stay,
  unless you add -DeleteMyData.
#>
[CmdletBinding()]
param([switch]$DeleteMyData, [switch]$DryRun)

$ErrorActionPreference = 'Stop'
$dir  = Join-Path $env:LOCALAPPDATA 'Programs\NAVIG Browser'
$exe  = Join-Path $dir 'navig-browser.exe'
$link = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\NAVIG Browser.lnk'
$data = Join-Path $env:LOCALAPPDATA 'com.navig-run.navig-browser'

if (Get-Process -Name 'navig-browser' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe }) {
    throw 'NAVIG Browser is running. Quit it with the menu, then run this again.'
}

# Only what install.ps1 put there. A folder with something else in it stays.
$gone = @($link) + ('navig-browser.exe', 'navig-browser-notices.txt', 'LICENSE', 'uninstall.ps1' | ForEach-Object { Join-Path $dir $_ })
foreach ($p in $gone) {
    if (Test-Path -LiteralPath $p) {
        Write-Host "  remove $p"
        if (-not $DryRun) { Remove-Item -LiteralPath $p -Force }
    }
}
if (-not $DryRun -and (Test-Path -LiteralPath $dir) -and -not (Get-ChildItem -LiteralPath $dir -Force)) { Remove-Item -LiteralPath $dir -Force }

if (Test-Path -LiteralPath $data) {
    if ($DeleteMyData) {
        Write-Host "  remove $data"
        if (-not $DryRun) { Remove-Item -LiteralPath $data -Recurse -Force }
    } else {
        Write-Host "  kept   $data (your tabs, sign-ins and saved pages; -DeleteMyData removes it)"
    }
}
Write-Host $(if ($DryRun) { 'Dry run: nothing was removed.' } else { 'NAVIG Browser is removed.' })
