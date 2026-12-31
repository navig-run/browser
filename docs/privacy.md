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
| Archived tabs | address, name, and the day they were archived | after 30 days without use; Settings → General changes that |
| Windows you closed | address and name of their tabs, for the last 10 and those with a name | when you close one |
| Saved pages | text, a copy of the page, address, time | when you save one |
| Pages you read | their text, for 90 days | only after you turn it on |
| Website data | cookies, cache, sign-ins | as in every browser, until you delete it |

There is no list of the pages you visited, unless you turn on "Pages you read". Recently closed tabs are forgotten when you
quit. Deleting "Closed and archived tabs" empties the archive and forgets closed windows without a name. An address that may have a key in it is not written to disk.

A private window writes none of this. What websites store there is kept in memory, or in a folder that is deleted when you
close the window; after a crash, at the next start.

Your other browsers are not read, and nothing is imported from them.

Removing the browser keeps these files. `uninstall.ps1 -DeleteMyData` deletes them.
