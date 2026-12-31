# Security

## Report a problem

Please do not open a public issue. Use
**[Report a vulnerability](https://github.com/navig-run/browser/security/advisories/new)**, which only we can read, or
write to support@navig.run.

Say what happens, how to repeat it, and your version (Settings → About). Leave out real passwords and keys. We will tell you when
it is fixed, and name you in the release notes if you like.

## Who fixes what

| Part | Fixed by | How it reaches you |
|---|---|---|
| The web engine (WebView2): pages, scripts, the sandbox, certificates | Microsoft | Windows updates it by itself |
| The browser around it | us | a new version on the [release page](https://github.com/navig-run/browser/releases) |

Only the latest version gets fixes. The browser does not update itself, so please watch the releases
([how](docs/install.md#update)).

## What it does to be safe

- The sandbox, certificate checks and SmartScreen of the engine are on, and there is no switch to turn them off.
- Websites cannot call the browser's own commands, or open local files.
- It opens no network port, so no other program can drive your tabs through one.
- A login is offered only on exactly the site it belongs to.

## What it cannot do

- The files in its data folder are not encrypted.
- "Do it for me" works with your sign-ins, on pages that may try to mislead an AI. [Read this first](docs/navig.md#do-it-for-me).
- The program is not signed yet. [Check the download](docs/install.md#the-blue-warning).
