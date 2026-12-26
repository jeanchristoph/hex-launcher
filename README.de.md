# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · **Deutsch** · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Nicht mit Riot Games verbunden.** Riot Games unterstützt, billigt oder sponsert dieses Projekt nicht. League of Legends und Riot Games sind Marken oder eingetragene Marken von Riot Games, Inc.

> **Nutzung auf eigene Gefahr.** Dieses Tool ist keine Software von Riot und wird auf eigene Gefahr verwendet: Der Autor haftet weder für Sanktionen gegen deinen Riot-Account (Sperre, Bann) noch für sonstige Schäden.

**Vorerst nur für Windows** (Windows 10/11, PowerShell 5.1 enthalten – macOS wird nicht unterstützt).

Starthilfe für League of Legends unter Windows: Starte das Spiel in der Sprache deiner Wahl
(Japanisch, Französisch…) über eine Desktop-Verknüpfung, mit einem kleinen animierten Ladebildschirm und ohne schwarzes Konsolenfenster,
und verwalte deine **Begleit-Apps** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) – hake die gewünschten an,
sie werden für dich installiert, und du bekommst eine Verknüpfung pro Sprache × Begleit-App
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Keine Datensammlung, keine Telemetrie, kein Konto.** Das Tool spricht nur mit dem Riot Client auf deinem PC, geht nur online für
> eine Begleit-App, die du angehakt hast, um League of Legends zu installieren, wenn du es verlangst, und um zu prüfen, ob es eine neue Version gibt
> (abschaltbar), verweigert die Ausführung als Administrator und installiert nichts ohne deinen Klick. `setup.bat` besteht aus einer Zeile; der gesamte Code ist Klartext. Details: [Vertrauen](#vertrauen).

## Installieren

1. Öffne das **[neueste Release](https://github.com/jeanchristoph/hex-launcher/releases/latest)** und lade im Abschnitt *Assets* unten auf der Seite **`hex-launcher-setup-x.y.z.exe`** herunter.
2. Doppelklicke darauf. Falls Windows „Der Computer wurde durch Windows geschützt“ anzeigt (der Installer ist nicht signiert): *Weitere Informationen* → *Trotzdem ausführen*.
3. Am Ende öffnet sich der Assistent: Erkennung, Begleit-Apps, Verknüpfungen. Starte das Spiel danach über die Verknüpfungen „League of Legends XX“ auf dem Desktop oder im Startmenü.

**Portable Version** (ohne Installation, zum Beispiel auf einem USB-Stick): Lade **`hex-launcher-portable-x.y.z.zip`** herunter, entpacke die Datei an einem beliebigen Ort und doppelklicke dann auf `setup.bat`.

Spätere Updates werden beim Start automatisch angeboten. Details: [Einrichtung auf einem neuen PC](#einrichtung-auf-einem-neuen-pc).

## Einrichtung auf einem neuen PC

0. **[Lade das neueste Release herunter](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, entweder:
   - **Installer** `hex-launcher-setup-x.y.z.exe` (empfohlen): installiert nach `%LOCALAPPDATA%\Programs\hex-launcher`
     ohne Administratorrechte und fügt **Hex Launcher** im Startmenü sowie einen Eintrag unter *Installierte Apps* hinzu.
     Windows SmartScreen zeigt eventuell „Der Computer wurde durch Windows geschützt“ an: Der Installer ist nicht signiert (ein Zertifikat
     zur Codesignatur kostet Geld). Prüfe seinen SHA-256-Hash, dann *Weitere Informationen* → *Trotzdem ausführen*;
   - **Portable Version** `hex-launcher-portable-x.y.z.zip`: an einem beliebigen Ort entpacken (Dokumente, USB-Stick). Es wird nichts
     installiert; die Einstellungen bleiben in `data\`, neben `setup.bat`, und wandern mit dem Ordner mit.

   Oder klone das Repository.
1. Portable Version: Kopiere den Ordner an einen beliebigen Ort – **ohne** seinen Ordner `data\`, falls er von einem anderen Computer stammt, damit
   die Erkennung laufen kann.
2. Doppelklicke auf **`setup.bat`** oder auf **Hex Launcher** im Startmenü (installierte Version) – niemals
   „Als Administrator ausführen“: Das Tool verweigert das absichtlich. Ein Fenster, drei Schritte:
   - **[1/3] Erkennung** – findet den Riot Client (über `RiotClientInstalls.json`, die offizielle Datei von Riot) und jede
     bereits installierte Begleit-App des Katalogs und schreibt dann `config.json` (wird nie überschrieben, wenn sie schon
     existiert: Manuelle Einstellungen bleiben erhalten). Beide Riot-Pfade erscheinen in bearbeitbaren Feldern mit einer Schaltfläche *Durchsuchen*:
     Ein falscher Pfad wird direkt dort korrigiert und mit *Weiter* gespeichert; er bleibt rot markiert, bis er auf eine echte Datei zeigt.
     Ist League of Legends nicht installiert, bietet eine Schaltfläche die Installation an: Der offizielle Installer von Riot wird heruntergeladen, seine
     Signatur geprüft, dann wird er gestartet. Das Spiel wird anschließend über den Riot Client installiert, sobald du bei
     deinem Account angemeldet bist;
   - **[2/3] Begleit-Apps** – ein Dialog listet alle Apps des Katalogs mit Kontrollkästchen auf, vorab angehakt nach deiner
     letzten Auswahl (oder nach dem, was installiert ist). Angehakte Apps, die fehlen, werden installiert. Über ein separates Kästchen,
     **standardmäßig nicht angehakt**, kannst du außerdem die nicht angehakten, aber vorhandenen Apps deinstallieren. Eine Bestätigung listet
     genau auf, was passieren wird; „Abbrechen“ lässt alles, wie es ist;
   - **[3/3] Verknüpfungen** – ein Dialog zum Anhaken der Sprachen (beim ersten Mal sind JP und die unten links im Assistenten gewählte Sprache vorab angehakt, Französisch, falls es für diese keine LoL-Sprachausgabe gibt; auch die Liste für den erzwungenen Text schlägt diese Sprache standardmäßig vor) und der Begleit-Apps,
     die kombiniert werden sollen. Pro Sprache × Begleit-App wird eine Verknüpfung auf dem Desktop, im Startmenü
     (Ordner Hex Launcher) oder an beiden Orten erstellt, je nach den Kästchen unter „Ort der Verknüpfungen“ (standardmäßig beide). Wird ein
     Ort abgewählt, werden die Verknüpfungen dieses Launchers dort entfernt. Name: `League of Legends JP - Blitz`; ohne angehakte
     Begleit-App einfach `League of Legends JP`. Veraltete Verknüpfungen dieses Launchers werden entfernt. Ist ein Ort nicht
     beschreibbar (geschützter Ordner, OneDrive…), werden sie stattdessen im Einstellungsordner erstellt. Im Startmenü erscheinen die
     Verknüpfungen nur unter „Alle Apps“ und in der Suche. So heftest du sie an: Rechtsklick → An „Start“ anheften. Daneben wird eine Verknüpfung **Hex Launcher** (Zahnrad-Icon) abgelegt: Sie
     öffnet diesen Assistenten erneut.
3. Doppelklicke auf die Verknüpfung mit der gewünschten Sprache und Begleit-App.

Um später Sprachen oder Begleit-Apps hinzuzufügen oder zu entfernen: Doppelklicke auf **Hex Launcher** (oder starte
`setup.bat` erneut).

Der Assistent selbst spricht **Französisch, Englisch, Japanisch, Spanisch, Deutsch, Italienisch, Portugiesisch (Brasilien), Polnisch, Türkisch,
Russisch und Koreanisch**: Er öffnet sich in der Anzeigesprache von Windows
(Englisch bei jeder anderen Sprache), und die Auswahl unten in der linken Spalte wechselt die Sprache jederzeit,
ohne dass deine Häkchen verloren gehen. Um eine Sprache zu erzwingen: `powershell -File app\setup.ps1 -Language ja`
(dasselbe `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` bei `detect-config.ps1`, `manage-companion-app.ps1` und `create-shortcuts.ps1`).

Falls die Erkennung danebenlag: Starte `setup.bat` erneut und korrigiere den Pfad auf der Seite *Willkommen* – du musst
`config.json` nie öffnen. Um eine neue Erkennung zu erzwingen: Lösche `config.json` aus dem Einstellungsordner und starte erneut.

Beim ersten Start in einer neuen Sprache lädt der Riot Client das Text- und Sprachpaket herunter
(einige hundert MB). Das ist normal.

## Updates

Bei jedem Start (Spielverknüpfung oder Assistent) fragt Hex Launcher bei GitHub nach der zuletzt veröffentlichten Version: eine einzige
Anfrage an `api.github.com`, ohne Daten zu senden, höchstens 2 Sekunden, während des Ladebildschirms. Gibt es eine neuere Version,
bietet ein Fenster die Installation an. *Installieren* lädt sie herunter, prüft ihren von GitHub veröffentlichten SHA-256-Hash, installiert
sie und setzt dann den Start fort. *Später* startet das Spiel unverändert. Das Kästchen „Erst bei der nächsten Version wieder fragen“
blendet diese Version aus; die nächste wird wieder angeboten.

Die installierte Version wird über ihren Installer aktualisiert. Die portable Version ersetzt ihre Dateien direkt an Ort und Stelle, ohne
`data\` anzutasten; ist ihr Ordner nicht beschreibbar, öffnet eine Schaltfläche die Download-Seite.

Um die Prüfung ganz abzuschalten: Entferne auf der Seite *Willkommen* das Häkchen bei „Beim Start nach Updates suchen“. Ohne Netzwerk
wird nichts angezeigt. Ein Klon des Repositorys prüft nichts.

## Deinstallieren

Installierte Version: *Einstellungen → Installierte Apps → Hex Launcher → Deinstallieren*. Die Verknüpfungen auf dem Desktop und im Startmenü werden
entfernt; die Einstellungen (`%LOCALAPPDATA%\hex-launcher\`) bleiben für eine Neuinstallation erhalten. Portable Version: Lösche die
Desktop-Verknüpfungen, den Ordner Hex Launcher im Startmenü und dann den Ordner des Launchers.

## Begleit-Apps

Mehrere Begleit-Apps können nebeneinander existieren; jede Verknüpfung startet nach dem Spiel genau eine davon und
**schließt vorher die anderen** (zwei Overlays gleichzeitig vertragen sich nicht) – eine Verknüpfung ohne Begleit-App schließt alle.
Bei Porofessor bedeutet das, dass der Overwolf-Client geschlossen wird.
Es wird nie etwas deinstalliert, außer du hakst das Kästchen zum Deinstallieren an (oder übergibst `-UninstallOthers`).

| App | Installation | Deinstallation |
|---|---|---|
| **Porofessor** (Overwolf) | Offizieller Overwolf-Installer, im Hintergrund (~10 s), wenn Overwolf bereits vorhanden ist. Ohne Overwolf erscheint dessen Setup-Fenster: Folge den Anweisungen (~1 min, eine UAC-Abfrage ist wahrscheinlich) | **Interaktiv**: Overwolf öffnet sein eigenes Deinstallationsmenü, in dem *Overwolf* **und** *Porofessor* angehakt sind. Entferne das Häkchen bei Overwolf, wenn du es für andere Apps nutzt, und klicke dann auf die Schaltfläche zum Deinstallieren. Das Tool entscheidet nie für dich |
| **Blitz** | `winget install Blitz.Blitz`, im Hintergrund (~15 s) | Im Hintergrund |
| **OP.GG** | Offizieller Installer von `op.gg`, im Hintergrund (~10 s) | Im Hintergrund |
| **Mobalytics** | Offizieller eigenständiger Installer von `mobalytics.gg`, im Hintergrund (~10 s) | Im Hintergrund |
| **DPM** | Offizieller eigenständiger Installer von `dpm.lol`, im Hintergrund (~12 s) | Im Hintergrund |

Sicherheitsregeln, alle vom Code durchgesetzt:
- das Tool verweigert die Ausführung mit erhöhten Rechten (Administrator) – die Installer gelten pro Benutzer, und die Deinstallationsbefehle werden
  aus der Benutzer-Registrierung gelesen, die jedes deiner Programme verändern könnte;
- jede Binärdatei, die es ausführt – ein heruntergeladener Installer **oder** ein aus der Registrierung gelesenes Deinstallationsprogramm –, muss eine
  gültige Authenticode-Signatur tragen, ausgestellt auf den im Katalog genannten Herausgeber (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US für Blitz, `GAMERS NET, INC.`/US für Mobalytics, `DPMLOL SAS`/FR für DPM) oder auf `Riot Games, Inc.`/US für den Installer von League of Legends. Nicht signiert oder unerwartet →
  abgelehnt, mit einem Hinweis, stattdessen „Installierte Apps“ von Windows zu verwenden;
- das Tool selbst schreibt nie in die Windows-Registrierung: Es **liest** nur die `Uninstall`-Schlüssel;
- startet ein Setup die App im Anschluss (Mobalytics), wird sie wieder geschlossen – die App startet mit dem Spiel.

Ist eine automatische Installation nicht möglich (winget fehlt, Netzwerk ausgefallen), öffnet sich stattdessen die offizielle Download-Seite in
deinem Browser: Installiere die App selbst, der Launcher erkennt sie, sobald sie vorhanden ist.

Nach der Deinstallation einer Overwolf-App öffnet Overwolf eine Feedback-Seite im Browser; schließe sie einfach.

Verwendung per Skript (Bereitstellung):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # confirmation dialog
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # no dialog at all
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # shows what would happen
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
IDs: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Exit-Codes: 0 OK · 1 Fehler · 2 abgebrochen oder abgelehnt.

### Eine App zum Katalog hinzufügen

Ein Eintrag in `companion-apps.json`; die Reihenfolge der Liste ist die Priorität bei der Erkennung.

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

| Schlüssel | Beschreibung |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Badge auf den Verknüpfungen dieser App: ein Buchstabe (höchstens zwei) auf einer farbigen Scheibe `#RRGGBB`, vom Launcher gezeichnet – nie ein Logo Dritter. `glyphColor` (optional) legt die Farbe des Buchstabens fest; sonst ist er dunkel auf heller Scheibe, weiß auf dunkler. Fehlendes oder ungültiges Badge: Die Verknüpfung behält das einfache Flaggen-Icon |
| `signer.organization` / `signer.country` | `O=` und `C=` des Codesignatur-Zertifikats des Herausgebers, exakt und mit Beachtung der Groß-/Kleinschreibung. Auslesen mit `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Für jede App erforderlich: Installer und Deinstallationsprogramme werden sonst abgelehnt |
| `processNames` | Prozesse, die vor der Deinstallation und nach einer Installation, die die App gestartet hat, geschlossen werden |
| `launch.path` / `launch.arguments` | Was der Launcher nach dem Spiel startet. Umgebungsvariablen der Form `%VAR%` werden aufgelöst |
| `detect.registryDisplayNamePattern` | Regulärer Ausdruck, der mit `DisplayName` der `Uninstall`-Registrierungsschlüssel abgeglichen wird (HKLM, HKLM\WOW6432Node, HKCU). OP.GG und Mobalytics führen ihre Version im Namen, daher die Präfixmuster |
| `detect.path` | Ausweichlösung: Die App gilt als installiert, wenn dieser Pfad existiert |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` mit https, `arguments`) oder `browser` (+ `browserUrl` mit https) |
| `install.fallback` | Strategie, die verwendet wird, wenn die Hauptstrategie scheitert (meist `browser`); auch deren eigene Felder sind erforderlich |
| `install.notice` | Text, der in der Bestätigung vor der Installation angezeigt wird (z. B. der Hinweis zum Overwolf-Setup) |
| `install.timeoutSeconds` | Wie lange nach dem Ende des Installers auf das Erscheinen der App gewartet wird (Exit-Codes sind unzuverlässig: NSIS-Deinstallationsprogramme laufen asynchron, Overwolf liefert selbst bei Erfolg 1223). Erforderlich, > 0 |
| `uninstall.mode` | `silent` (verwendet `QuietUninstallString` oder `UninstallString` + `/S`) oder `interactive` (führt `UninstallString` unverändert aus, der Herausgeber zeigt seinen eigenen Dialog) |
| `uninstall.dialogProcessNames` | Interaktiver Modus: Prozesse des Herausgeber-Dialogs, auf die gewartet wird (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Text, der in der Bestätigung vor der Deinstallation angezeigt wird (z. B. die Overwolf-Warnung) |

## `config.json`

Im Einstellungsordner: `%LOCALAPPDATA%\hex-launcher\config.json` (installierte Version), `data\config.json`
(portable Version). Eine frühere Version bewahrte die Datei in `app\` auf: Sie wird beim ersten Start übernommen.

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

Backslashes müssen verdoppelt werden (`\\`) – es ist JSON. `companionApps` wird von `manage-companion-app.ps1` aus dem
Katalog geschrieben; du kannst trotzdem von Hand einen Eintrag für eine App hinzufügen, die nicht im Katalog steht (beliebige `id` deiner Wahl,
verwendet von `-Companion`). Eine `config.json` aus einer älteren Version (einzelner Block `companionApp`) wird beim
nächsten Lesen automatisch migriert.

| Schlüssel | Beschreibung |
|---|---|
| `riotClientPath` | Pfad zu `RiotClientServices.exe`. Standardmäßig in `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | Die yaml-Datei, in der Riot die LoL-Sprache speichert. Immer unter `C:\ProgramData\Riot Games\Metadata\…`, außer bei einer ungewöhnlichen Installation. |
| `companionApps[].id` | Von den Verknüpfungen verwendete Kennung (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Im Ladebildschirm angezeigter Name. Rein kosmetisch. |
| `companionApps[].path` | Zu startende ausführbare Datei. |
| `companionApps[].arguments` | Startargumente. Leere Zeichenfolge `""`, falls keine. |
| `checkForUpdates` | Update-Prüfung beim Start (Kontrollkästchen auf der Seite *Willkommen*). Fehlt der Wert → `true`. |
| `forcedTextLocale` | In `setup.bat` gewählte Sprache des erzwungenen Texts (z. B. `fr_FR`), sonst leer. Dient dazu, sie auf der Seite *Verknüpfungen* vorauszuwählen; die eigentliche Wahl steckt in den Verknüpfungen (`-TextLocale`). |

Existiert ein `path` auf dem Computer nicht, überspringt der Launcher ihn und zeigt eine Warnung im Ladebildschirm –
das Spiel startet trotzdem. Dasselbe gilt, wenn eine Verknüpfung eine `id` verlangt, die nicht in der Liste steht.

**Eine andere Overwolf-App**: Behalte `OverwolfLauncher.exe` bei und ersetze die Kennung nach `-launchapp`
(sichtbar in den Eigenschaften der Verknüpfung, die die App im Startmenü angelegt hat).

## Sprachen

Jede von Riot angebotene Sprache steht in `locales.json` und kann bei der Einrichtung angehakt werden. Die Verknüpfung heißt
`League of Legends XX` (XX = Länderteil des Codes: `ja_JP` → JP, `ko_KR` → KR), gefolgt von
` - <Begleit-App>`, wenn eine zugeordnet ist.

Icon: Jede Verknüpfung erhält die Flaggenvariante ihrer Sprache aus dem gewählten Icon-Set (`app/ico/<set>/hex-launcher-xx.ico`,
z. B. `hex-launcher-jp.ico` für `ja_JP`); fehlt die Flagge → das Basis-Icon des Sets, dann das Standard-Set. Das Set wird auf
der Seite *Verknüpfungen* von `setup.bat` gewählt (mit einer Vorschau seines Basis-Icons) und in `config.json` gespeichert (`iconSet`);
im Skriptmodus: `create-shortcuts.ps1 -IconSet classic`. Jeder in `app/ico/` abgelegte Ordner, der eine
`hex-launcher.ico` enthält, wird zu einem wählbaren Set. Die mitgelieferten Sets erscheinen in fester Reihenfolge unter einer übersetzten Bezeichnung
(„LoL-Original + Badges“, „LoL-Original, pur“, „HL-Logo + Badges“, „HL-Logo“, „Klassisch (Relief)“, „Flagge + HL-Logo“); ein hinzugefügtes Set folgt danach
unter seinem Ordnernamen. Bei einer Neuinstallation ist `original-badges` vorausgewählt; `flat` bleibt das Ausweich-Set (Fenster-Icon,
fehlende Flagge, LoL nicht gefunden).
Eine Verknüpfung mit Begleit-App trägt außerdem ein farbiges Badge in der oberen rechten Ecke – P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM –, das bei der Einrichtung im Einstellungsordner erstellt wird (`icons\<set>\companion\`) (unter 32 px entfällt der Buchstabe, die Farbe bleibt).
Die Badge-Farben sind die des Katalogs; ein Set kann sie mit einer `badge-style.json` in seinem Ordner gestalten:
`{ "nightVeil": true, "reducedPalette": false }` – der Nachtschleier der Flaggen und/oder ihre reduzierte Palette (`flat` nutzt den Schleier,
`classic` keins von beiden). Beide mitgelieferten Sets enthalten die Datei mit allen ausgeschriebenen Schlüsseln, als Vorlage für neue Sets.

Zwei „externe“ Sets verwenden das Original-Icon von League of Legends, referenziert aus der installierten `LeagueClient.exe`
(Ordner gelesen aus `RiotClientInstalls.json`) – nie ins Projekt kopiert, nie weiterverbreitet:
- `original`: das reine Icon (`IconLocation` zeigt auf die Binärdatei). Die Verknüpfungen unterscheiden sich dann nur im Namen.
- `original-badges`: das Icon mit einem Länder-Badge darüber (Miniaturflagge, unveränderte offizielle Farben) und darunter dem
  App-Badge; unter 32 px bleibt nur das Länder-Badge. Die erstellte `.ico` wird nach
  `icons\original-badges\companion\` im Einstellungsordner geschrieben, lokal auf diesem Computer und außerhalb des Releases.
Ein solches Set ist ein Ordner ohne jede `.ico`, gekennzeichnet durch `icon-source.json`: `{ "source": "league-client", "badges": true }`.
Wird `LeagueClient.exe` nicht gefunden, erhalten die Verknüpfungen die Icons des Standard-Sets.

Das Set `logo-badges` hat keine Flagge: Sein Basis-Icon ist das HL-Logo allein, ohne Rahmen, vergrößert und unten ausgerichtet.
Jede Verknüpfung erhält das Länder-Badge (bei erzwungenem Text diagonal geteilt) und das App-Badge, auf diesem
Computer erstellt wie bei `original-badges`; Kennzeichnung `{ "source": "set-base", "badges": true }`. Das Icon neu erzeugen mit
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` erforderlich).
Das Set `logo` ist die schlichte Version davon: das Icon des Installers (HL-Logo zentriert, ohne Rahmen), kein Badge; die Verknüpfungen unterscheiden sich
nur im Namen. Kennzeichnung `{ "source": "set-base", "badges": false }`.

Für eine Sprache, die im Katalog fehlt (neue Riot-Locale):
1. füge `locales.json` eine Zeile mit dem genauen Code hinzu, wie er in `available_locales` der yaml-Datei steht;
2. (optional) füge die Flaggenzeichnung zu `$FlagDrawings` in `app/lib/flag.lib.ps1` hinzu (verwendet von den Icons und dem
   Länder-Badge) und führe `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX` aus.

## Erzwungener Text (Stimmen und Text in zwei Sprachen)

Stimmen in einer Sprache, Text im Spiel in einer anderen: Hake auf der Seite *Verknüpfungen* von `setup.bat`
„Text im Spiel erzwingen:“ an und wähle die Textsprache. Jede angehakte Sprache bleibt die Sprache der Stimmen und behält ihre
normale Verknüpfung; eine zweite Verknüpfung, `League of Legends JP-FR`, startet das Spiel mit dem erzwungenen Text, ihr Icon ist
diagonal geteilt (Stimmen oben, Text unten).

> ⚠️ Dieser Modus ersetzt Spieldateien. Riot erlaubt keine Änderungen an Dateien: Der Account kann
> bestraft werden, bis hin zum Bann. Auf eigene Gefahr.

Bei einem Start mit erzwungenem Text zeigt der Ladebildschirm „MODIFIED GAME FILES — TEXT: …“ in Gelb unter dem Titel, gefolgt vom Namen der Textsprache (z. B. „TEXT: 日本語“).

So funktioniert es: Keine Riot-Einstellung trennt Text und Stimmen. Sobald der LoL-Client geöffnet ist und seine Dateiprüfung abgeschlossen hat (etwa fünfzehn
Sekunden, der Ladebildschirm zeigt „Texte du jeu en …“), ersetzt der Launcher die beiden
Textdateien der Stimmensprache (`Global`, `UI`) durch die der gewählten Sprache, heruntergeladen vom offiziellen
CDN von Riot für genau die installierte Version (~4 MB pro Sprache und Patch, zwischengespeichert in `%LOCALAPPDATA%\hex-launcher\text\`).
Es sind die von Riot signierten Originaldateien, identisch mit denen eines Spielers in dieser Sprache. Die ursprünglichen Dateien
werden beim nächsten Start wiederhergestellt.

Einschränkungen:
- der LoL-Client (Menüs, Shop) bleibt in der Sprache der Stimmen: Nur das Spiel während der Partie ändert sich;
- die Dateien früher einzusetzen ist zwecklos: Der Client repariert bei seiner Prüfung jede geänderte Datei;
- LoL ohne Hex-Launcher-Verknüpfung gestartet (Riot Client, dann Spielen): Beim Öffnen prüft der LoL-Client seine Dateien
  und stellt die ursprünglichen wieder her; die Partie läuft dann vollständig in der Sprache der Stimmen;
- offline oder bei einem Fehler läuft die Partie in der Sprache der Stimmen (Zeile `TEXT` in `launch.log`, Einstellungsordner);
- beim manuellen Start wird der Text eingesetzt, sobald du auf **Spielen** klickst (höchstens 10 min).

Im Skriptmodus: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (der Launcher erhält dann
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Icons

Das Set `flat` wird aus dem Vektorlogo `tools/logo/hex-launcher-logo.svg` erzeugt (goldener Rahmen + HL-Monogramm + Edelstein,
transparenter Hintergrund): `tools/make-flag-icons.ps1` rendert es mit `resvg` in 256/128/64/48/32/16 px und setzt es
über eine flache, gedämpfte Flagge, die mit GDI+ gezeichnet (`$FlagDrawings` in `app/lib/flag.lib.ps1`) und auf das Innere des Rahmens zugeschnitten wird, nach `app/ico/flat/`. Benötigt `resvg` im PATH
(`scoop install resvg`); alles neu erzeugen mit `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` nur für die einfachen blauen/grünen Icons, `-PreviewDir`, um zusätzlich PNGs mit 256 px zu erhalten). Das SVG selbst wird mit
`python tools\logo\make-logo-svg.py` aus der Referenzzeichnung `tools/logo/hex-launcher-logo-drawing.png` erzeugt
(Python 3, Pillow, numpy, `potrace` und `resvg` im PATH; `--preview DIR` schreibt Kontrollbögen). Die Flagge ist abgeschwächt, damit das
Logo hervorsticht: Jede Flaggenfarbe wird auf eine Palette mit 8 Farben abgebildet (`$FlagPalette`), dann wendet `$Background`
eine `Saturation` von 0.72 und einen Nachtschleier an (`VeilAlpha` 60/255).

## Funktionsweise

Die Einstellung „Sprache“ des Riot Client ändert nur den Launcher, nicht das Spiel. Die LoL-Sprache wird
aus `settings.locale` in `product_settings.yaml` gelesen, die der Riot Client bei jedem Schließen neu schreibt.
Der Launcher macht deshalb der Reihe nach Folgendes:

1. Den Spielclient schließen, falls er läuft – über die lokale API des Riot Client, die die Spielsitzung
   sauber beendet (den Prozess abzuschießen, während Vanguard daran hängt, ist genau das, was nach ein paar schnellen
   Neustarts VAN 216 auslöst); ihn abzuschießen ist das letzte Mittel. Der Riot Client wird gestartet, falls er nicht läuft.
2. Die Sprache über die lokale API des Riot Client setzen, damit er `settings.locale` selbst schreibt
   (die Datei hinter seinem Rücken zu schreiben hält nicht: Er überschreibt sie innerhalb von Sekunden aus dem Speicher).
3. Das Spiel über dieselbe API anfordern – das, was die Schaltfläche **Spielen** macht – und dann prüfen, dass der Spielclient
   wirklich erscheint, bevor es als Erfolg gilt.
4. Andernfalls übernimmt der manuelle Start: alle Riot-Prozesse geschlossen, `settings.locale` neu geschrieben
   (`default_locale`, von Riot verwaltet, wird nie angetastet), Neustart mit `--launch-product`, und du klickst
   im Riot Client selbst auf **Spielen**: Der Launcher scheitert nie komplett. `-NoLocalApi` erzwingt diesen manuellen Start.
   Zieht sich das Warten hin (mehr als 2 min), bietet der Ladebildschirm **Force manual start** an: Ein Klick wechselt nur für diesen Start zum
   manuellen Start – es wird nichts gespeichert. Das ✕ oben rechts im Ladebildschirm beendet den
   Launcher, ohne sonst etwas zu tun – nichts wird geschlossen, Riot und das Spiel bleiben, wie sie sind, versuche es später erneut.
   Ab vier Spielstarts in weniger als fünf Minuten zeigt Vanguard den Fehler VAN 216 an und schließt den Client, egal wie
   das Spiel geschlossen wurde. Dann ist ein Neustart von Windows nötig – der Ladebildschirm warnt ab dem dritten Start.
5. Die anderen Begleit-Apps aus `config.json` schließen und dann die mit `-Companion` angegebene starten, falls vorhanden.

Erzwungener Text (`-TextLocale`): Vor Schritt 1 wird ein früherer Austausch rückgängig gemacht (vor jedem Sprachwechsel);
nach Schritt 3 – oder 4, sobald auf **Spielen** geklickt wurde – werden die Textdateien der gewählten Sprache eingesetzt.

Der Launcher merkt sich nichts: Der direkte Start wird jedes Mal versucht. Schlägt er auf deinem Computer immer wieder fehl,
hake in `setup.bat` „Manueller Start“ an (Abschnitt „Riot-Kompatibilität“) – der Launcher geht dann direkt dazu über.

## Fehlerbehebung

- **Das Spiel bleibt in der alten Sprache**: Der Riot Client lief während des Schreibens noch.
  Der Launcher schließt ihn selbst, aber falls ein Prozess hängt, schließe ihn von Hand (Symbol im Infobereich → Beenden) und versuche es erneut.
- **Beim Doppelklick passiert nichts**: Öffne ein PowerShell-Terminal im Ordner und führe
  `.\app\launch-lol.ps1 -Locale ja_JP` aus, um den Fehler zu sehen (Konfigurationsdatei nicht gefunden, falscher Pfad…).
- **Zeichensalat im Ladebildschirm oder in den Dialogen** (`Ã©`, `â€¦`): Eine `.ps1` wurde ohne BOM neu gespeichert.
  Jedes Skript (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) muss
  **UTF-8 mit BOM** sein (VS Code: Statusleiste → Codierung → „Mit Codierung speichern“).
- **Der Text ist nicht in der erzwungenen Sprache**: Lies die `TEXT`-Zeilen in `launch.log` (Einstellungsordner) (offline, Patch
  läuft gerade, Stimmensprache noch nicht installiert…).
- **Verknüpfungs-Icon nicht aktuell**: Icon-Cache von Windows. Rechtsklick → Aktualisieren im Ordner,
  sonst ab- und wieder anmelden.
- **„Nicht als Administrator ausführen“**: Du hast `setup.bat` mit erhöhten Rechten gestartet. Starte es normal.
- **„winget ist auf diesem Computer nicht verfügbar“**: Der App-Installer fehlt in diesem Windows. Installiere ihn aus dem Microsoft Store
  oder lass das Tool die Download-Seite von Blitz in deinem Browser öffnen.
- **„Deinstallationsprogramm … nicht von … signiert“**: Das in der Registrierung gefundene Deinstallationsprogramm ist nicht vom erwarteten Herausgeber signiert;
  das Tool führt es nicht aus. Deinstalliere die App stattdessen über „Installierte Apps“ von Windows.
- **Die Begleit-App ist nach „Deinstallieren“ noch da**: Du hast den Dialog des Herausgebers geschlossen, ohne
  zu bestätigen (Overwolf), oder die Deinstallation hat länger gedauert als erwartet. Sonst wurde nichts installiert; starte `setup.bat` erneut.
- **Testen, ohne das Spiel zu starten**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  zeigt den Ladebildschirm und schreibt die Kopie neu, ohne etwas zu schließen oder zu starten.
  `app\manage-companion-app.ps1 -DryRun` zeigt die Aktionen für die Begleit-Apps, ohne sie auszuführen.

## Vertrauen

- **Offener Code.** Der gesamte Code ist Klartext (PowerShell) in `app\`, identisch mit diesem Repository; `setup.bat` besteht aus einer Zeile.
- **Nichts verlässt deinen PC.** Kein Konto, keine Telemetrie, kein Server. Das Internet wird nur genutzt, um eine Begleit-App
  herunterzuladen, die du angehakt hast, den offiziellen Installer von League of Legends, wenn du es verlangst, die Textdateien für den erzwungenen Text (offizielles CDN von Riot), und um auf GitHub nach Updates zu suchen
  (abschaltbar).
- **Niemals als Administrator.** Die Windows-Registrierung wird gelesen, nie beschrieben. Das Tool schreibt nur seine Einstellungen
  (`%LOCALAPPDATA%\hex-launcher\` oder `data\`), die Verknüpfungen (Desktop, Startmenü) und, bei erzwungenem Text, zwei Textdateien
  des Spiels.
- **Nichts ohne deinen Klick.** League of Legends wird nur installiert, wenn du auf die zugehörige Schaltfläche klickst. Eine Begleit-App wird erst nach *Übernehmen* installiert oder deinstalliert, und die Liste der
  Aktionen wird vorher angezeigt.
- **Das Spiel wird nicht verändert**, außer bei erzwungenem Text: Die Sprache läuft über die lokale API des Riot Client,
  genau wie bei seiner eigenen Einstellung.
- **Überprüfbar.** Der SHA-256 des Installers und der Zip-Datei wird mit jedem Release veröffentlicht, und das automatische
  Update lehnt jede Datei ab, die nicht übereinstimmt. Einzige binäre Abhängigkeit: die offizielle `libzstd.dll`, deren Hash
  vor dem Laden geprüft wird.

## Inhalt des Ordners

| Datei | Aufgabe |
|---|---|
| `setup.bat` | **Hier doppelklicken** (früher `install.bat`): öffnet den Einrichtungsassistenten (ein Fenster: Erkennung, Begleit-Apps, Verknüpfungen). Installierte Version: die Verknüpfung **Hex Launcher** im Startmenü |
| `data/` | Nur portable Version: die Einstellungen (`config.json`, Protokoll, erstellte Icons), neben `setup.bat`. Installierte Version: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Kurzanleitung (11 Sprachen) |
| `app/` | Der Motor – hier gibt es nichts zu bearbeiten |
| `app/setup.ps1` | Der Einrichtungsassistent (ein einziges Fenster im LoL-Stil) |
| `app/locales.json` | Katalog der bei der Einrichtung angebotenen Sprachen (Riot-Code + angezeigte Bezeichnung) |
| `app/companion-apps.json` | Katalog der Begleit-Apps: wie jede erkannt, installiert, deinstalliert und gestartet wird und wer ihre Binärdateien signiert |
| `app/launch-lol.ps1` | Der Launcher: schließt den Riot Client, erzwingt die Sprache, startet das Spiel neu (+ die mit `-Companion` angegebene Begleit-App) |
| `app/detect-config.ps1` | Aufgerufen von `setup.bat`: erkennt Riot und die bereits installierten Begleit-Apps |
| `app/manage-companion-app.ps1` | Aufgerufen von `setup.bat`: Auswahl der Begleit-Apps, installiert die fehlenden, deinstalliert auf Wunsch |
| `app/create-shortcuts.ps1` | Aufgerufen von `setup.bat`: Auswahl von Sprache + Begleit-App, dann eine `.lnk` pro Kombination auf dem Desktop und/oder im Startmenü (weicht auf den Einstellungsordner aus, wenn ein Ort nicht beschreibbar ist) |
| `app/remove-shortcuts.ps1` | Aufgerufen vom Deinstallationsprogramm: entfernt die Verknüpfungen dieser Kopie vom Desktop und aus dem Startmenü |
| `app/lib/app-data.lib.ps1` | Einstellungsordner (installiert oder portabel), Art der Kopie, Übernahme einer von einer früheren Version in `app\` hinterlassenen `config.json` |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Updates: neuestes GitHub-Release, Fenster „Update verfügbar“, Download mit SHA-256-Prüfung und anschließender Installation |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Lesen/Schreiben von `.ico`, Icon einer Binärdatei im Speicher gelesen, Erstellung der App- und Länder-Badges |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Mit GDI+ gezeichnete Flaggen (eine einzige Definition für Icons und Länder-Badges); Riot Client und `LeagueClient.exe` aus den offiziellen Dateien von Riot gelesen |
| `app/lib/riot-game-install.lib.ps1` | Installation von League of Legends: offizieller Installer für den Server deines Landes, Signatur vor der Ausführung geprüft |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Übersetzungen von Assistent und Konsole: ein Wörterbuch pro Sprache (`fr.json`, `en.json`, `ja.json`…), überall dieselben Schlüssel |
| `app/lib/companion-app.lib.ps1` | Gemeinsame Funktionen: Katalog, Erkennung über die Registrierung (nur lesend), Deinstallationsbefehl, Prüfung der Authenticode-Signatur |
| `app/lib/launch-config.lib.ps1` | Gemeinsame Funktionen: Lesen/Schreiben von `config.json`, Migration des alten Formats mit nur einer App |
| `app/lib/splash.lib.ps1` | Gemeinsamer animierter Ladebildschirm (Spielstart, Installation von Begleit-Apps) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Erzwungener Text: Einsetzen und Wiederherstellen der Textdateien; Lesen von `Game.ok` und `Game.manifest` (nur lesend) und Cache; Teil-Downloads vom CDN von Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | zstd-Dekomprimierung (offizielle DLL, Hash geprüft) und Lesen des RMAN-Manifests des Riot-Patchers |
| `app/lib/icon-split.lib.ps1` | Diagonal geteiltes Icon der Verknüpfungen mit erzwungenem Text |
| `tests/` | Pester-Tests (`Invoke-Pester -Path tests`) |
| `tools/` | Nur für die Entwicklung, nicht mitgeliefert: `make-release.ps1`, `fetch-libzstd.ps1` (lädt `libzstd.dll` erneut aus dem offiziellen Release herunter und prüft die Hashes), `make-flag-icons.ps1` (erzeugt das Icon-Set `flat` neu aus dem Vektorlogo), `make-logo-icon.ps1` (erzeugt das Icon des Sets `logo-badges` neu), `watch-launch.ps1` (Praxistest: startet das Spiel und zeichnet Schreibzugriffe auf die Textdateien auf), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (das ursprüngliche HL-Logo, maßgebliche Quelle) |
| `app/ico/` | Icon-Sets, je ein Ordner: `flat/` (Standard: flache Flagge hinter dem HL-Logo) und `classic/` (die früheren Relief-Icons); jeder enthält das Basis-Icon + eine Flaggenvariante pro Sprache (`hex-launcher-xx.ico`); die auf diesem Computer erstellten Icons mit Flagge + Badge kommen in den Einstellungsordner (`icons\<set>\companion\`). `original/` und `original-badges/` enthalten nur eine Kennzeichnung `icon-source.json`: das Original-Icon des Spiels, referenziert aus der installierten `LeagueClient.exe` – pur oder mit auf diesem Computer erstellten Länder- und App-Badges; `logo-badges/`: ein einziges Basis-Icon (HL-Logo ohne Rahmen und Flagge), auf das die Länder- und App-Badges auf diesem Computer gesetzt werden; `logo/`: dasselbe Icon wie der Installer, ohne Badge |

## Entwicklung

Um den Launcher auszuführen, brauchst du nichts außer Windows 10/11. Zum Mitentwickeln schon:

| Bedarf | Werkzeug | Woher es kommt |
|---|---|---|
| Skripte ausführen, WinForms-Oberfläche, Zeichnen mit GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | in Windows enthalten |
| Tests | Pester 3.4 | wird mit Windows PowerShell 5.1 geliefert |
| Icon-Set `flat` neu erzeugen (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Icon des Sets `logo-badges` neu erzeugen (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Logo-SVG neu erzeugen (`tools/logo/make-logo-svg.py`) | Python 3 mit Pillow und numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Installer bauen (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Ein Release veröffentlichen (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, angemeldet | `scoop install gh` oder https://cli.github.com |
| Version der `libzstd.dll` wechseln (`tools/fetch-libzstd.ps1`) | keines (PowerShell) | offizielles Release https://github.com/facebook/zstd/releases |

Alles in `tools/` und `tests/` bleibt außerhalb der Release-Zip-Datei. Die Flaggenfarben durchlaufen die reduzierte Palette und die Dämpfung von
`app/lib/palette.lib.ps1`; die App-Badges übernehmen deren Nachtschleier und/oder reduzierte Palette nur in Sets, die das verlangen (`badge-style.json`).

## Tests

Pester 3.4 wird mit Windows PowerShell 5.1 geliefert – nichts zu installieren:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Installer, Deinstallationsprogramme, Netzwerk und Registrierung werden simuliert: Die Tests rühren den Computer nie an.

## Entwickelt mit claude_forge

Dieser Launcher wurde mit [Claude Code](https://claude.com/claude-code) und dem Skill
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** entwickelt: ein branchbasierter Entwicklungsablauf –
Briefing vor der ersten Codezeile bestätigt, strukturierter Plan, in Echtzeit geführtes Entscheidungsprotokoll, Tests parallel
zum Code geschrieben. Die Begleitdateien liegen in `.forge/`: Jeder Branch bewahrt dort sein Briefing, seinen Plan und sein Protokoll auf, für jeden
lesbar.
