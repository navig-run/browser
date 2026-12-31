<h1 align="center">NAVIG Browser</h1>

<p align="center"><b>A quiet browser for Windows that splits the screen, groups your tabs by task, and can do a whole job for you while you watch.</b></p>

<p align="center">
  <a href="https://github.com/navig-run/browser/releases/latest"><b>Download for Windows</b></a> ·
  <a href="docs/guide.md">Guide</a> ·
  <a href="docs/privacy.md">Privacy</a> ·
  <a href="https://navig.run/browser">navig.run/browser</a>
</p>

![Three pages side by side in NAVIG Browser, in a workspace called Trip to Hydra](screenshots/split-dark.png)

> **This is a preview.** It is new, it is not signed yet, and it does not update itself. Keep your other browser installed. See [what is missing](#what-is-missing).

## Download and install

1. Download `navig-browser-<version>-windows-x64.zip` from [Releases](https://github.com/navig-run/browser/releases/latest).
2. Unpack it.
3. Double-click `navig-browser.exe`. It needs no installation.

To have it in the Start menu, run this in the unpacked folder:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

It installs for you alone, needs no admin rights and leaves your default browser as it is. `uninstall.ps1`
removes it again.

Windows shows a blue warning the first time, because the program has no signature yet.
[How to check the file and go on](docs/install.md#the-blue-warning).

**You need** Windows 11 on a normal (x64) computer. Windows 10 and Windows on ARM were not tested.

## What it does

| | |
|---|---|
| **Splits the screen** | Drag a tab to an edge of the page. Up to eight pages side by side or one above the other |
| **Workspaces** | Tabs of one task stand together under a name. Put them away, and bring them back tomorrow |
| **Tabs in order** | Search all tabs, close duplicates, group by site. Tabs on top or on the left. Old ones move to an archive |
| **Windows** | Close a window and open it again with its tabs. A private window keeps nothing |
| **Sleeping tabs** | Pages out of sight go to sleep and take less memory. You can see how much each part uses |
| **Panels** | One on each side of the page, wherever you drag them |
| **Save with proof** | Keeps a page with its address, the time, your passage, and checksums that show the copy was not changed since |
| **Pages you read** | Find a page again by any word you remember from it. Off until you turn it on, and never sent anywhere |
| **Everyday things** | Tabs come back after a restart, downloads, find, zoom, print, full screen, light and dark |

### With NAVIG, if you want

The browser is complete without it. If you also have [NAVIG](https://navig.run), it can:

- **answer questions about the page** you are on. You see exactly what is sent, and you say yes first;
- **do a whole task** in a window of its own, while you go on in yours. It is built to ask before it buys something
  or sends a message;
- **offer logins** from your NAVIG vault, only on the exact site they belong to;
- **run Lenses**, small scripts that change a website, after you approved them.

![NAVIG stops and asks before it pays for two tickets](screenshots/work-dark.png)

[How to connect it, and what to watch out for](docs/navig.md)

## Compared with other browsers

It uses the same engine as Edge, so pages look and run as they do there. The rest differs. Medians of three rounds
with five small pages, on one of GitHub's Windows Server machines (2 processors, 8 GB), 25 December 2026:

| | NAVIG Browser | Edge 159 | Chrome 159 | Brave 159 | Firefox 162 |
|---|---:|---:|---:|---:|---:|
| Memory, no page open | **109 MB** | 334 | 246 | 208 | 600 |
| Memory, 5 pages, after 80 s alone | **369 MB** | 386 | 407 | 392 | 805 |
| Memory, 5 pages in use | **419 MB** | 425 | 458 | 487 | 750 |
| Start with an address, until it is drawn | 1.42 s | 1.16 | **0.99** | 1.21 | 2.81 |
| Switch to another tab | 28 ms | 27 | **21** | 25 | 23 |
| Speedometer 3.1 | 16.0 | **16.5** | 16.2 | 15.9 | 12.8 |

So: less memory when it has little to do, about the same with pages in use, and Chrome starts faster. The memory is
"private" memory. Later builds drew that first page in about 1.2 s on the same kind of machine.

## What is missing

- No signature, and no automatic updates of the browser itself. Windows updates the web engine, which is where most
  security fixes are.
- No extensions. Lenses cover part of that.
- No second profile.
- It cannot save a password, only use those of the NAVIG vault.
- No import from another browser.
- Windows only.

## Help

- [Guide](docs/guide.md) and [keys](docs/guide.md#keys)
- [Report a problem or suggest something](https://github.com/navig-run/browser/issues/new/choose)
- Found a security problem? Please [tell us privately](SECURITY.md).

## Licence

Free to use, for private and commercial work. The source code is not published: this repository has the downloads, the
documentation and the issues. [LICENSE](LICENSE) · The open-source software inside is listed in
`navig-browser-notices.txt`, which comes with the program.
