# Privacy

**NAVIG Browser sends us nothing.** No statistics, no crash reports, no account. It does not even look for updates.

## What leaves your computer

| To whom | What | When |
|---|---|---|
| The websites you open | what every browser sends | when you open them |
| The search page you chose | what you typed | when you press Enter |
| Microsoft | addresses and downloads that SmartScreen checks, and what the web engine reports under your Windows diagnostic settings | while you browse. The engine is a part of Windows: [Microsoft's page about it](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/data-privacy) |
| Your own NAVIG, and the AI provider you chose there | the page and your question | only when you connected it, asked, and said yes. "Do it for me" sends the pages it works on, without asking for each |

## What stays on it

Everything is in `%LOCALAPPDATA%\com.navig-run.navig-browser`. **These files are not encrypted**: whoever can open your
Windows account can read them.

| | What | When |
|---|---|---|
| Open tabs | address and name | unless you turn it off in Settings → General |
| Workspaces | their names, and the addresses in them | once you have one |
| Saved pages | text, a copy of the page, address, time | when you save one |
| Pages you read | their text, for 90 days | only after you turn it on |
| Website data | cookies, cache, sign-ins | as in every browser, until you delete it |

There is no list of the pages you visited, unless you turn on "Pages you read". Recently closed tabs are forgotten when you
quit. An address that may have a key in it is not written to disk.

Your other browsers are not read, and nothing is imported from them.

Removing the browser keeps these files. `uninstall.ps1 -DeleteMyData` deletes them.
