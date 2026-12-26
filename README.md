# Hex Launcher

**English** · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Not affiliated with Riot Games.** Riot Games does not endorse or sponsor this project. League of Legends and Riot Games are trademarks or registered trademarks of Riot Games, Inc.

> **Use at your own risk.** This tool is not Riot software and is used at your own risk: the author cannot be held liable for any sanction applied to your Riot account (suspension, ban), nor for any other damage.

**Windows only, for now** (Windows 10/11, PowerShell 5.1 included — macOS is not supported).

League of Legends launcher helper for Windows: start the game in the language of your choice
(Japanese, French…) from a desktop shortcut with a small animated splash and no black console window,
and manage your **companion apps** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) — tick the ones you want,
they get installed for you, and you get one shortcut per language × companion app
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **No data collected, no telemetry, no account.** The tool only talks to the Riot Client on your PC, only goes online for
> a companion app you ticked, to install League of Legends if you ask for it and to check whether a new version exists
> (can be turned off), refuses to run as administrator and installs nothing without your click. `setup.bat` is one line; all the code is plain text. Details: [Trust](#trust).

## Install

1. Open the **[latest release](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, then, in the *Assets* section at the bottom of the page, download **`hex-launcher-setup-x.y.z.exe`**.
2. Double-click it. If Windows shows "Windows protected your PC" (the installer is not signed): *More info* → *Run anyway*.
3. At the end, the assistant opens: detection, companion apps, shortcuts. Then start the game from the "League of Legends XX" shortcuts on the desktop or in the Start menu.

**Portable version** (no installation, for instance on a USB stick): download **`hex-launcher-portable-x.y.z.zip`**, unzip it wherever you like, then double-click `setup.bat`.

Later updates are offered automatically at launch. Details: [Setting up on a new machine](#setting-up-on-a-new-machine).

## Setting up on a new machine

0. **[Download the latest release](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, either:
   - **Installer** `hex-launcher-setup-x.y.z.exe` (recommended): installs into `%LOCALAPPDATA%\Programs\hex-launcher`
     without administrator rights, adds **Hex Launcher** to the Start menu and an entry to *Installed apps*.
     Windows SmartScreen may show "Windows protected your PC": the installer is not signed (a code-signing
     certificate costs money). Check its SHA-256 hash, then *More info* → *Run anyway*;
   - **Portable version** `hex-launcher-portable-x.y.z.zip`: unzip it anywhere (Documents, USB stick). Nothing is
     installed; the settings stay in `data\`, next to `setup.bat`, and travel with the folder.

   Or clone the repository.
1. Portable version: copy the folder anywhere — **without** its `data\` folder if it comes from another machine, so
   detection can run.
2. Double-click **`setup.bat`**, or **Hex Launcher** in the Start menu (installed version) — never
   "Run as administrator": the tool refuses, on purpose. One window, three steps:
   - **[1/3] Detection** — finds the Riot Client (via `RiotClientInstalls.json`, Riot's official file) and every
     companion app of the catalogue already installed, then writes `config.json` (never overwritten if it already
     exists: manual settings are preserved). Both Riot paths are shown in editable fields with a *Browse…* button:
     a wrong path is fixed right there and saved on *Next*, and stays flagged in red until it points to a real file.
     If League of Legends is not installed, a button offers to do it: Riot's official installer is downloaded, its
     signature checked, then it is started. The game is then installed from the Riot Client, once you are signed in to
     your account;
   - **[2/3] Companion apps** — a dialog lists every app of the catalogue with checkboxes, pre-ticked from your
     previous choice (or from what is installed). Ticked apps that are missing get installed. A separate box,
     **unticked by default**, lets you also uninstall the unticked apps that are present. A confirmation lists
     exactly what will happen; "Annuler" keeps everything as is;
   - **[3/3] Shortcuts** — a dialog to tick the languages (the first time: JP and the language picked at the bottom left of the wizard are pre-ticked, French if it has no LoL voice-over; the forced-text list also offers that language by default) and the companion
     apps to combine. One shortcut per language × companion app is created on the desktop, in the Start menu
     (Hex Launcher folder) or in both, according to the "Shortcut locations" boxes (both by default). Unticking a
     location removes this launcher's shortcuts from it. Name: `League of Legends JP - Blitz`; with no companion
     ticked, plain `League of Legends JP`. Obsolete shortcuts of this launcher are removed. If a location is not
     writable (protected folder, OneDrive…), they are created in the settings folder instead. In the Start menu, the
     shortcuts only show up in "All apps" and in search. To pin them: right-click → Pin to Start. A **Hex Launcher** shortcut (gear icon) is placed alongside: it
     reopens this wizard.
3. Double-click the shortcut of the language and companion you want.

To add or remove languages or companion apps later: double-click **Hex Launcher** (or run
`setup.bat` again).

The wizard itself speaks **French, English, Japanese, Spanish, German, Italian, Portuguese (Brazil), Polish, Turkish,
Russian and Korean**: it opens in the display language of Windows
(English for any other language) and the selector at the bottom of the left column switches at any time
without losing what you ticked. To force a language: `powershell -File app\setup.ps1 -Language ja`
(same `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` on `detect-config.ps1`, `manage-companion-app.ps1` and `create-shortcuts.ps1`).

If detection got it wrong: run `setup.bat` again and fix the path on the *Welcome* page — you never have to open
`config.json`. To force a fresh detection: delete `config.json` from the settings folder and run again.

The first time you launch in a new language, the Riot Client downloads the text + voice pack
(a few hundred MB). This is expected.

## Updates

On every launch (game shortcut or wizard), Hex Launcher asks GitHub for the latest published version: a single
request to `api.github.com`, with no data sent, 2 seconds at most, during the loading screen. If a newer version
exists, a window offers to install it. *Install* downloads it, checks its SHA-256 hash published by GitHub, installs
it, then resumes the launch. *Later* launches the game as is. The "Don't ask me again until the next version" box
silences that version; the next one will be offered.

The installed version updates through its installer. The portable version replaces its files in place without
touching `data\`; if its folder is not writable, a button opens the download page.

To stop checking altogether: untick "Check for updates at launch" on the *Welcome* page. Without a network,
nothing is shown. A clone of the repository checks nothing.

## Uninstall

Installed version: *Settings → Installed apps → Hex Launcher → Uninstall*. The desktop and Start menu shortcuts are
removed; the settings (`%LOCALAPPDATA%\hex-launcher\`) stay, for a reinstall. Portable version: delete the desktop
shortcuts, the Hex Launcher folder of the Start menu, then the launcher folder.

## Companion apps

Several companion apps can live side by side; each shortcut starts exactly one of them after the game, and
**closes the others first** (two overlays at once conflict) — a shortcut without companion closes them all.
For Porofessor this means closing the Overwolf client.
Nothing is ever uninstalled unless you tick the "uninstall" box (or pass `-UninstallOthers`).

| App | Install | Uninstall |
|---|---|---|
| **Porofessor** (Overwolf) | Official Overwolf installer, silent (~10 s) when Overwolf is already present. Without Overwolf, its setup window shows up: follow it (~1 min, a UAC prompt is likely) | **Interactive**: Overwolf opens its own uninstall menu with *Overwolf* **and** *Porofessor* ticked. Untick Overwolf if you use it for other apps, then click Uninstall. The tool never decides for you |
| **Blitz** | `winget install Blitz.Blitz`, silent (~15 s) | Silent |
| **OP.GG** | Official installer from `op.gg`, silent (~10 s) | Silent |
| **Mobalytics** | Official standalone installer from `mobalytics.gg`, silent (~10 s) | Silent |
| **DPM** | Official standalone installer from `dpm.lol`, silent (~12 s) | Silent |

Safety rules, all enforced by the code:
- the tool refuses to run elevated (administrator) — installers are per-user, and uninstall commands are read
  from the user registry, which any program of yours could alter;
- every binary it runs — a downloaded installer **or** an uninstaller read from the registry — must carry a
  valid Authenticode signature issued to the publisher named in the catalogue (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US for Blitz, `GAMERS NET, INC.`/US for Mobalytics, `DPMLOL SAS`/FR for DPM), or to `Riot Games, Inc.`/US for the League of Legends installer. Unsigned or unexpected →
  refused, with a message telling you to use Windows' own "Installed apps";
- the tool itself never writes to the Windows registry: it only **reads** the `Uninstall` keys;
- if a setup starts the app afterwards (Mobalytics), it is closed again — the app starts with the game.

If automatic installation is impossible (winget missing, network down), the official download page opens in
your browser instead: install the app yourself, the launcher picks it up as soon as it exists.

After an Overwolf app is uninstalled, Overwolf opens a feedback page in the browser; just close it.

Scripted usage (deployment):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # confirmation dialog
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # no dialog at all
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # shows what would happen
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Ids: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Exit codes: 0 ok · 1 error · 2 cancelled or refused.

### Adding an app to the catalogue

One entry in `companion-apps.json`; list order is the detection priority.

```json
{
  "id": "opgg",
  "name": "OP.GG",
  "signer":       { "organization": "OP.GG", "country": "KR" },
  "badge":        { "glyph": "O", "color": "#1FA8D8" },
  "processNames": ["OP.GG"],
  "launch":    { "path": "%LOCALAPPDATA%\\Programs\\OP.GG\\OP.GG.exe", "arguments": "" },
  "detect":    { "registryDisplayNamePattern": "^OP\\.GG", "path": "%LOCALAPPDATA%\\Programs\\OP.GG\\OP.GG.exe" },
  "install":   { "strategy": "download", "url": "https://op.gg/desktop/download/latest", "arguments": "/S /currentuser",
                 "timeoutSeconds": 180, "fallback": "browser", "browserUrl": "https://op.gg/desktop" },
  "uninstall": { "mode": "silent" }
}
```

| Key | Description |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Badge on this app's shortcuts: one letter (two at most) on a `#RRGGBB` coloured disc, drawn by the launcher — never a third-party logo. `glyphColor` (optional) sets the letter colour; otherwise it is dark on a light disc, white on a dark one. Missing or invalid badge: the shortcut keeps the plain flag icon |
| `signer.organization` / `signer.country` | `O=` and `C=` of the publisher's code-signing certificate, exact and case-sensitive. Read them with `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Required for every app: installers and uninstallers are refused otherwise |
| `processNames` | Processes closed before uninstalling, and after an install that started the app |
| `launch.path` / `launch.arguments` | What the launcher starts after the game. `%VAR%` environment variables are expanded |
| `detect.registryDisplayNamePattern` | Regex matched against `DisplayName` of the `Uninstall` registry keys (HKLM, HKLM\WOW6432Node, HKCU). OP.GG and Mobalytics embed their version in the name, hence prefix patterns |
| `detect.path` | Fallback: the app is considered installed if this path exists |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` in https, `arguments`) or `browser` (+ `browserUrl` in https) |
| `install.fallback` | Strategy used when the main one fails (usually `browser`); its own fields are required too |
| `install.notice` | Text shown in the confirmation before installing (e.g. the Overwolf setup note) |
| `install.timeoutSeconds` | How long to wait for the app to appear after the installer returns (exit codes are unreliable: NSIS uninstallers are asynchronous, Overwolf returns 1223 even on success). Required, > 0 |
| `uninstall.mode` | `silent` (uses `QuietUninstallString`, or `UninstallString` + `/S`) or `interactive` (runs `UninstallString` as is, the publisher shows its own dialog) |
| `uninstall.dialogProcessNames` | Interactive mode: processes of the publisher's dialog to wait for (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Text shown in the confirmation before uninstalling (e.g. the Overwolf warning) |

## `config.json`

In the settings folder: `%LOCALAPPDATA%\hex-launcher\config.json` (installed version), `data\config.json`
(portable version). An earlier version kept it in `app\`: it is picked up on first launch.

```json
{
  "riotClientPath": "C:\\Riot Games\\Riot Client\\RiotClientServices.exe",
  "productSettingsPath": "C:\\ProgramData\\Riot Games\\Metadata\\league_of_legends.live\\league_of_legends.live.product_settings.yaml",
  "companionApps": [
    { "id": "porofessor", "name": "Porofessor", "path": "C:\\Program Files (x86)\\Overwolf\\OverwolfLauncher.exe",
      "arguments": "-launchapp pibhbkkgefgheeglaeemkkfjlhidhcedalapdggh -from-startmenu" },
    { "id": "blitz", "name": "Blitz", "path": "C:\\Users\\<user>\\AppData\\Local\\Programs\\Blitz\\Blitz.exe", "arguments": "" }
  ]
}
```

Backslashes must be doubled (`\\`) — it's JSON. `companionApps` is written by `manage-companion-app.ps1` from the
catalogue; you can still add an entry by hand for an app that is not in the catalogue (any `id` of your choice,
used by `-Companion`). A `config.json` from an older version (single `companionApp` block) is migrated
automatically the next time it is read.

| Key | Description |
|---|---|
| `riotClientPath` | Path to `RiotClientServices.exe`. By default in `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | The yaml file where Riot stores the LoL language. Always under `C:\ProgramData\Riot Games\Metadata\…` unless the install is unusual. |
| `companionApps[].id` | Identifier used by the shortcuts (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Name shown in the splash. Cosmetic. |
| `companionApps[].path` | Executable to start. |
| `companionApps[].arguments` | Launch arguments. Empty string `""` if none. |
| `checkForUpdates` | Update check at launch (checkbox on the *Welcome* page). Missing → `true`. |
| `forcedTextLocale` | Forced text language chosen in `setup.bat` (e.g. `fr_FR`), empty otherwise. Used to preselect it on the *Shortcuts* page; the shortcuts are what carry the choice (`-TextLocale`). |

If a `path` does not exist on the machine, the launcher skips it and shows a warning in the splash —
the game starts anyway. Same if a shortcut asks for an `id` that is not in the list.

**Another Overwolf app**: keep `OverwolfLauncher.exe` and replace the identifier after `-launchapp`
(visible in the properties of the shortcut the app created in the Start menu).

## Languages

Every language Riot offers is in `locales.json` and can be ticked at install time. The shortcut is
named `League of Legends XX` (XX = country part of the code: `ja_JP` → JP, `ko_KR` → KR), followed by
` - <companion app>` when one is attached.

Icon: each shortcut gets the flag variant of its language from the chosen icon set (`app/ico/<set>/hex-launcher-xx.ico`,
e.g. `hex-launcher-jp.ico` for `ja_JP`); missing flag → the set's base icon, then the default set. The set is picked on
the *Shortcuts* page of `setup.bat` (with a preview of its base icon) and remembered in `config.json` (`iconSet`);
in script mode: `create-shortcuts.ps1 -IconSet classic`. Any folder dropped in `app/ico/` that contains a
`hex-launcher.ico` becomes a selectable set. Shipped sets are listed in a fixed order under a translated label
("Official LoL + badges", "Official LoL, plain", "HL logo + badges", "HL logo", "Classic (embossed)", "Flat flag + HL logo"); an added set comes after,
under its folder name. On a fresh install `original-badges` is preselected; `flat` remains the fallback set (window
icon, missing flag, LoL not found).
A shortcut with a companion app also carries a coloured badge in the top-right corner — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — composed at install time into the settings folder (`icons\<set>\companion\`) (the letter is dropped below 32 px, the colour stays).
Badge colours are those of the catalogue; a set can style them with a `badge-style.json` in its folder:
`{ "nightVeil": true, "reducedPalette": false }` — the flags' night veil and/or their reduced palette (`flat` uses the veil,
`classic` neither). Both shipped sets carry the file with every key spelled out, as a template for new sets.

Two “external” sets use the official League of Legends icon, referenced from the installed `LeagueClient.exe`
(folder read from `RiotClientInstalls.json`) — never copied into the project, never distributed:
- `original`: the bare icon (`IconLocation` points at the binary). Shortcuts then differ by their name only.
- `original-badges`: the icon topped with a country badge (miniature flag, raw official colours) and, below it, the
  companion badge; below 32 px only the country badge remains. The composed `.ico` is written to
  `icons\original-badges\companion\` in the settings folder, local to this machine and outside the release.
Such a set is a folder without any `.ico`, marked by `icon-source.json`: `{ "source": "league-client", "badges": true }`.
If `LeagueClient.exe` cannot be found, shortcuts get the default set's icons.

The `logo-badges` set has no flag: its base icon is the HL logo alone, without a frame, enlarged and aligned to the bottom.
Each shortcut gets the country badge (split diagonally in forced text mode) and the companion badge, composed on this
machine as for `original-badges`; marker `{ "source": "set-base", "badges": true }`. Rebuild the icon with
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` required).
The `logo` set is its plain version: the installer icon (HL logo centred, without a frame), no badge; shortcuts differ by
their name only. Marker `{ "source": "set-base", "badges": false }`.

For a language missing from the catalogue (new Riot locale):
1. add a line to `locales.json` with the exact code as it appears in `available_locales` of the yaml file;
2. (optional) add the flag drawing to `$FlagDrawings` in `app/lib/flag.lib.ps1` (used by the icons and the country
   badge) and run `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Forced text (voice and text in two languages)

Voices in one language, in-game text in another: on the *Shortcuts* page of `setup.bat`, tick
"Force the in-game text in:" and pick the text language. Every ticked language remains the voice language and keeps its
normal shortcut; a second shortcut, `League of Legends JP-FR`, starts the game with the forced text, its icon split
diagonally (voice at the top, text at the bottom).

> ⚠️ This mode replaces game files. Riot does not allow file modifications: the account can be
> sanctioned, up to a ban. At your own risk.

During a launch with forced text, the splash shows "MODIFIED GAME FILES — TEXT: …" in yellow under the title, followed by the name of the text language (e.g. "TEXT: 日本語").

How: no Riot setting separates text and voice. Once the LoL client is open and its file check has passed (about fifteen
seconds, the splash shows "Texte du jeu en …"), the launcher replaces the two
text files of the voice language (`Global`, `UI`) with those of the chosen language, downloaded from Riot's official
CDN for the exact installed version (~4 MB per language and per patch, cached in `%LOCALAPPDATA%\hex-launcher\text\`).
These are the original files signed by Riot, identical to those of a player in that language. The original files
are put back at the next launch.

Limits:
- the LoL client (menus, store) stays in the voice language: only the in-match game changes;
- placing the files earlier is useless: the client repairs any modified file during its check;
- LoL started without a Hex Launcher shortcut (Riot Client, then Play): when it opens, the LoL client checks its files
  and puts the original ones back; the match is then played entirely in the voice language;
- offline or on error, the match is played in the voice language (`TEXT` line in `launch.log`, settings folder);
- with the manual start, the text is placed as soon as you press **Play** (10 min at most).

In script mode: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (the launcher then receives
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Icons

The `flat` set is built from the vector logo `tools/logo/hex-launcher-logo.svg` (gold frame + HL monogram + gem,
transparent background): `tools/make-flag-icons.ps1` renders it with `resvg` at 256/128/64/48/32/16 px and composes it
over a flat, muted flag drawn in GDI+ (`$FlagDrawings` in `app/lib/flag.lib.ps1`) and clipped to the inside of the frame, into `app/ico/flat/`. Requires `resvg` in the PATH
(`scoop install resvg`); regenerate everything with `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` for the plain blue/green icons only, `-PreviewDir` to also get 256 px PNGs). The SVG itself is produced by
`python tools\logo\make-logo-svg.py` from the reference drawing `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` and `resvg` in the PATH; `--preview DIR` writes control sheets). The flag is toned down so the
logo stands out: every flag colour is snapped to an 8-colour palette (`$FlagPalette`), then `$Background`
applies `Saturation` 0.72 and a night veil (`VeilAlpha` 60/255).

## How it works

The Riot Client's "Language" setting only changes the launcher, not the game. The LoL language is read
from `settings.locale` in `product_settings.yaml`, which the Riot Client rewrites every time it closes.
So the launcher does, in order:

1. Close the game client if it is running — through the Riot Client's local API, which ends the game session
   cleanly (killing the process while Vanguard is attached to it is what triggers VAN 216 after a few quick
   restarts); killing it is the last resort. The Riot Client is started if it is not running.
2. Set the language through the Riot Client's local API, so that it writes `settings.locale` itself
   (writing that file behind its back does not hold: it rewrites it from memory within seconds).
3. Ask it for the game through the same API — what the **Play** button does — then check that the game
   client really shows up before calling it a success.
4. Otherwise the manual start takes over: all Riot processes closed, `settings.locale` rewritten
   (`default_locale`, managed by Riot, is never touched), relaunch with `--launch-product`, and you press
   **Play** in the Riot Client yourself: the launcher never fails hard. `-NoLocalApi` forces that manual start.
   When the wait drags on (more than 2 min), the splash offers **Force manual start**: one click switches to the
   manual start for this launch only — nothing is remembered. The ✕ at the top right of the splash stops the
   launcher without doing anything else — nothing is closed, Riot and the game stay as they are, try again later.
   From four game starts in less than five minutes, Vanguard shows error VAN 216 and closes the client, however
   the game was closed. A Windows restart is then required — the splash warns from the third launch.
5. Close the other companion apps of `config.json`, then start the one named by `-Companion`, if any.

Forced text (`-TextLocale`): before step 1, a previous placement is put back (before any language change);
after step 3 — or 4, once **Play** is pressed — the text files of the chosen language are placed.

The launcher keeps no memory: the direct launch is attempted every time. If it keeps failing on your machine,
tick "Manual start" (Riot compatibility section) in `setup.bat` — the launcher then goes straight to it.

## Troubleshooting

- **The game stays in the old language**: the Riot Client was still running during the rewrite.
  The launcher closes it itself, but if a process is stuck, close it by hand (tray icon → Quit) and retry.
- **Nothing happens on double-click**: open a PowerShell terminal in the folder and run
  `.\app\launch-lol.ps1 -Locale ja_JP` to see the error (config file not found, wrong path…).
- **Garbled characters in the splash or the dialogs** (`Ã©`, `â€¦`): a `.ps1` was re-saved without a BOM.
  Every script (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) must be
  **UTF-8 with BOM** (VS Code: status bar → encoding → "Save with Encoding").
- **The text is not in the forced language**: read the `TEXT` lines of `launch.log` (settings folder) (offline, patch in
  progress, voice language not installed yet…).
- **Shortcut icon not up to date**: Windows icon cache. Right-click → Refresh in the folder,
  otherwise sign out/in.
- **"Do not run as administrator"**: you started `setup.bat` elevated. Start it normally.
- **"winget is unavailable"**: App Installer is missing from this Windows. Install it from the Microsoft Store,
  or let the tool open the Blitz download page in your browser.
- **"uninstaller … not signed"**: the uninstaller found in the registry is not signed by the expected publisher;
  the tool will not run it. Uninstall the app from Windows' "Installed apps" instead.
- **The companion app is still there after "Désinstaller"**: you closed the publisher's dialog without
  confirming (Overwolf), or the uninstall took longer than expected. Nothing else was installed; run `setup.bat` again.
- **Test without launching the game**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  shows the splash and rewrites the copy, without closing or launching anything.
  `app\manage-companion-app.ps1 -DryRun` shows the companion app actions without executing them.

## Trust

- **Open code.** All the code is plain text (PowerShell) in `app\`, identical to this repository; `setup.bat` is one line.
- **Nothing leaves your PC.** No account, no telemetry, no server. The internet is only used to download a companion
  app you ticked, the official League of Legends installer if you ask for it, the text files of forced text mode (Riot's official CDN), and to check GitHub for updates (can be
  turned off).
- **Never as administrator.** The Windows registry is read, never written. The tool only writes its settings
  (`%LOCALAPPDATA%\hex-launcher\` or `data\`), the shortcuts (desktop, Start menu) and, in forced text mode, two of the
  game's text files.
- **Nothing without your click.** League of Legends is only installed if you click its button. A companion app is only installed or uninstalled after *Apply*, and the list of
  actions is shown beforehand.
- **The game is not modified**, except in forced text mode: the language goes through the Riot Client's local API,
  like its own setting.
- **Verifiable.** The SHA-256 of the installer and of the zip is published with every release, and the automatic
  update refuses any file that does not match. Only binary dependency: the official `libzstd.dll`, whose hash is
  checked before loading.

## Folder contents

| File | Role |
|---|---|
| `setup.bat` | **Double-click this** (formerly `install.bat`): opens the setup wizard (one window: detection, companion apps, shortcuts). Installed version: the **Hex Launcher** shortcut in the Start menu |
| `data/` | Portable version only: the settings (`config.json`, log, composed icons), next to `setup.bat`. Installed version: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Quick start (11 languages) |
| `app/` | The engine — nothing to edit there |
| `app/setup.ps1` | The setup wizard (LoL-themed single window) |
| `app/locales.json` | Catalogue of languages offered at install time (Riot code + displayed label) |
| `app/companion-apps.json` | Catalogue of companion apps: how to detect, install, uninstall and launch each one, and who signs its binaries |
| `app/launch-lol.ps1` | The launcher: closes the Riot Client, forces the language, relaunches the game (+ the companion app given by `-Companion`) |
| `app/detect-config.ps1` | Called by `setup.bat`: detects Riot and the companion apps already installed |
| `app/manage-companion-app.ps1` | Called by `setup.bat`: companion app picker, installs the missing ones, uninstalls on request |
| `app/create-shortcuts.ps1` | Called by `setup.bat`: language + companion picker, then one `.lnk` per combination on the desktop and/or in the Start menu (falls back to the settings folder if a location is not writable) |
| `app/remove-shortcuts.ps1` | Called by the uninstaller: removes this copy's shortcuts from the desktop and the Start menu |
| `app/lib/app-data.lib.ps1` | Settings folder (installed or portable), kind of copy, pickup of a `config.json` left in `app\` by an earlier version |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Updates: latest GitHub release, "Update available" window, SHA-256-checked download then install |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | `.ico` read/write, a binary's icon read in memory, composition of the companion and country badges |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Flags drawn in GDI+ (a single definition for icons and country badges); Riot Client and `LeagueClient.exe` read from Riot's official files |
| `app/lib/riot-game-install.lib.ps1` | League of Legends installation: official installer for your country's server, signature checked before it runs |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Wizard and console translations: one dictionary per language (`fr.json`, `en.json`, `ja.json`…), same keys everywhere |
| `app/lib/companion-app.lib.ps1` | Shared functions: catalogue, detection through the registry (read-only), uninstall command, Authenticode signature check |
| `app/lib/launch-config.lib.ps1` | Shared functions: reading/writing `config.json`, migration of the old single-app format |
| `app/lib/splash.lib.ps1` | Shared animated splash (game launch, companion app install) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Forced text: placing and restoring the text files; reading `Game.ok` and `Game.manifest` (read only) and cache; ranged downloads from Riot's CDN |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | zstd decompression (official DLL, hash checked) and reading of the Riot patcher's RMAN manifest |
| `app/lib/icon-split.lib.ps1` | Diagonally split icon of forced text shortcuts |
| `tests/` | Pester tests (`Invoke-Pester -Path tests`) |
| `tools/` | Development only, not shipped: `make-release.ps1`, `fetch-libzstd.ps1` (downloads `libzstd.dll` again from the official release and checks its hashes), `make-flag-icons.ps1` (rebuilds the `flat` icon set from the vector logo), `make-logo-icon.ps1` (rebuilds the icon of the `logo-badges` set), `watch-launch.ps1` (real-world test: launches the game and records writes to the text files), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (the original HL logo, source of truth) |
| `app/ico/` | Icon sets, one folder each: `flat/` (default: flat flag behind the HL logo) and `classic/` (the former embossed icons); each holds the base icon + one flag variant per language (`hex-launcher-xx.ico`); the flag + badge icons composed on this machine go to the settings folder (`icons\<set>\companion\`). `original/` and `original-badges/` hold only an `icon-source.json` marker: the official game icon, referenced from the installed `LeagueClient.exe` — bare, or with country and companion badges composed on this machine; `logo-badges/`: a single base icon (HL logo without frame or flag), onto which the country and companion badges are composed on this machine; `logo/`: the same icon as the installer, no badge |

## Developing

Running the launcher needs nothing beyond Windows 10/11. Contributing does:

| Need | Tool | Where it comes from |
|---|---|---|
| Run the scripts, WinForms UI, GDI+ drawing | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | built into Windows |
| Tests | Pester 3.4 | ships with Windows PowerShell 5.1 |
| Rebuild the `flat` icon set (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Rebuild the icon of the `logo-badges` set (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Rebuild the logo SVG (`tools/logo/make-logo-svg.py`) | Python 3 with Pillow and numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Build the installer (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Publish a release (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, signed in | `scoop install gh` or https://cli.github.com |
| Change the `libzstd.dll` version (`tools/fetch-libzstd.ps1`) | none (PowerShell) | official release https://github.com/facebook/zstd/releases |

Everything in `tools/` and `tests/` stays out of the release zip. Flag colours go through the reduced palette and muting of
`app/lib/palette.lib.ps1`; companion badges take its night veil and/or its reduced palette only in sets that ask for it (`badge-style.json`).

## Tests

Pester 3.4 ships with Windows PowerShell 5.1 — nothing to install:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Installers, uninstallers, network and registry are mocked: the tests never touch the machine.

## Built with claude_forge

This launcher was developed with [Claude Code](https://claude.com/claude-code) and the
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** skill: a branch-based development workflow —
brief validated before the first line of code, structured plan, decision log kept in real time, tests written
alongside the code. The tracking files live in `.forge/`: every branch keeps its brief, plan and log there, readable
by anyone.
