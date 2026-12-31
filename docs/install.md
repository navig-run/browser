# Install, update and remove

## You need

- Windows 11 on an x64 computer. Windows 10 and Windows on ARM were not tested.
- The Microsoft WebView2 Runtime. Windows 11 has it. If it is missing, get the
  [Evergreen version from Microsoft](https://developer.microsoft.com/microsoft-edge/webview2/).

## Install

Unpack the ZIP. Then either start `navig-browser.exe` from where it is, or run the installer in that folder:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

| What it writes | Where |
|---|---|
| The program, its notices and `uninstall.ps1` | `%LOCALAPPDATA%\Programs\NAVIG Browser` |
| A shortcut | your Start menu |

Nothing else: no service, no scheduled task, no change to your default browser. Add `-DryRun` to only see what it
would do.

## The blue warning

The first time, Windows says **"Windows protected your PC"**. It says that about every program that has no signature
from a known publisher. NAVIG Browser does not have one yet.

Check first that you have the file we published. In the folder of the download:

```powershell
Get-FileHash .\navig-browser-0.2.0-windows-x64.zip
```

The number has to be the one in `SHA256SUMS.txt` on the
[release page](https://github.com/navig-run/browser/releases/latest). If it is, choose **More info**, then
**Run anyway**. If it is not, do not start the program, and [tell us](../SECURITY.md).

## Update

The browser does not look for new versions. **Settings → About** shows yours and opens the download page. To hear about
new ones, press **Watch → Custom → Releases** on GitHub.

Quit the browser, then start the new version, or run its `install.ps1`. Your tabs, sign-ins and settings stay.

The web engine is a part of Windows and gets its updates, security fixes included, from Microsoft.

## Remove

```powershell
powershell -ExecutionPolicy Bypass -File "$env:LOCALAPPDATA\Programs\NAVIG Browser\uninstall.ps1"
```

Your tabs, sign-ins and saved pages stay in `%LOCALAPPDATA%\com.navig-run.navig-browser`. Add `-DeleteMyData` to delete
them too. That cannot be undone.
