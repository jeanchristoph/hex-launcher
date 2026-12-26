# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · **Italiano** · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Non affiliato a Riot Games.** Riot Games non approva né sponsorizza questo progetto. League of Legends e Riot Games sono marchi o marchi registrati di Riot Games, Inc.

> **Uso a tuo rischio.** Questo strumento non è un software Riot e lo usi a tuo rischio: l'autore non può essere ritenuto responsabile di eventuali sanzioni applicate al tuo account Riot (sospensione, ban), né di qualsiasi altro danno.

**Solo Windows, per ora** (Windows 10/11, PowerShell 5.1 incluso — macOS non è supportato).

Assistente di avvio di League of Legends per Windows: avvia il gioco nella lingua che preferisci
(giapponese, francese…) da un collegamento sul desktop, con una piccola schermata animata e senza finestra nera della console,
e gestisci le tue **app companion** (Porofessor, Blitz, OP.GG, Mobalytics, DPM): seleziona quelle che vuoi,
vengono installate per te e ottieni un collegamento per ogni lingua × app companion
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Nessun dato raccolto, nessuna telemetria, nessun account.** Lo strumento comunica solo con il Riot Client del tuo PC, va su Internet solo per
> un'app companion che hai selezionato, per installare League of Legends se lo chiedi e per verificare se esiste una nuova versione
> (disattivabile), rifiuta di essere eseguito come amministratore e non installa nulla senza un tuo clic. `setup.bat` è una sola riga; tutto il codice è testo in chiaro. Dettagli: [Fiducia](#fiducia).

## Installazione

1. Apri l'**[ultima release](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, poi, nella sezione *Assets* in fondo alla pagina, scarica **`hex-launcher-setup-x.y.z.exe`**.
2. Fai doppio clic sul file. Se Windows mostra "PC protetto da Windows" (l'installer non è firmato): *Ulteriori informazioni* → *Esegui comunque*.
3. Al termine si apre la configurazione guidata: rilevamento, app companion, collegamenti. Poi avvia il gioco dai collegamenti "League of Legends XX" sul desktop o nel menu Start.

**Versione portatile** (senza installazione, per esempio su una chiavetta USB): scarica **`hex-launcher-portable-x.y.z.zip`**, estrailo dove vuoi, poi fai doppio clic su `setup.bat`.

Gli aggiornamenti successivi vengono proposti automaticamente all'avvio. Dettagli: [Configurazione su un nuovo computer](#configurazione-su-un-nuovo-computer).

## Configurazione su un nuovo computer

0. **[Scarica l'ultima release](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, a scelta:
   - **Installer** `hex-launcher-setup-x.y.z.exe` (consigliato): installa in `%LOCALAPPDATA%\Programs\hex-launcher`
     senza diritti di amministratore, aggiunge **Hex Launcher** al menu Start e una voce in *App installate*.
     Windows SmartScreen può mostrare "PC protetto da Windows": l'installer non è firmato (un certificato di
     firma del codice è a pagamento). Verifica il suo hash SHA-256, poi *Ulteriori informazioni* → *Esegui comunque*;
   - **Versione portatile** `hex-launcher-portable-x.y.z.zip`: estraila dove vuoi (Documenti, chiavetta USB). Non viene
     installato nulla; le impostazioni restano in `data\`, accanto a `setup.bat`, e si spostano con la cartella.

   Oppure clona il repository.
1. Versione portatile: copia la cartella dove vuoi — **senza** la sua cartella `data\` se proviene da un altro computer, così
   il rilevamento può essere eseguito.
2. Fai doppio clic su **`setup.bat`**, oppure su **Hex Launcher** nel menu Start (versione installata) — mai
   "Esegui come amministratore": lo strumento rifiuta, di proposito. Una finestra, tre passaggi:
   - **[1/3] Rilevamento** — trova il Riot Client (tramite `RiotClientInstalls.json`, file ufficiale di Riot) e tutte le
     app companion del catalogo già installate, poi scrive `config.json` (mai sovrascritto se esiste
     già: le impostazioni manuali vengono conservate). I due percorsi Riot sono mostrati in campi modificabili con un pulsante *Sfoglia…*:
     un percorso errato si corregge direttamente lì e si salva con *Avanti*, e resta segnalato in rosso finché non indica un file reale.
     Se League of Legends non è installato, un pulsante propone di farlo: l'installer ufficiale di Riot viene scaricato, la sua
     firma verificata, poi viene avviato. Il gioco si installa quindi dal Riot Client, una volta effettuato l'accesso al
     tuo account;
   - **[2/3] App companion** — una finestra elenca tutte le app del catalogo con caselle di controllo, preselezionate in base alla
     tua scelta precedente (o a ciò che è installato). Le app selezionate mancanti vengono installate. Una casella separata,
     **deselezionata per impostazione predefinita**, permette anche di disinstallare le app non selezionate presenti. Una conferma elenca
     esattamente ciò che accadrà; "Annulla" lascia tutto com'è;
   - **[3/3] Collegamenti** — una finestra per selezionare le lingue (la prima volta: JP e la lingua scelta in basso a sinistra nella configurazione guidata sono preselezionate, il francese se quella lingua non ha un doppiaggio di LoL; anche l'elenco del testo forzato propone quella lingua per impostazione predefinita) e le app
     companion da combinare. Viene creato un collegamento per ogni lingua × app companion sul desktop, nel menu Start
     (cartella Hex Launcher) o in entrambi, secondo le caselle "Posizione collegamenti" (entrambi per impostazione predefinita). Deselezionare una
     posizione ne rimuove i collegamenti di questo launcher. Nome: `League of Legends JP - Blitz`; senza companion
     selezionate, semplicemente `League of Legends JP`. I collegamenti obsoleti di questo launcher vengono rimossi. Se una posizione non è
     scrivibile (cartella protetta, OneDrive…), vengono creati invece nella cartella delle impostazioni. Nel menu Start, i
     collegamenti compaiono solo in "Tutte le app" e nella ricerca. Per aggiungerli: clic destro → Aggiungi a Start. Accanto viene creato un collegamento **Hex Launcher** (icona a ingranaggio):
     riapre questa configurazione guidata.
3. Fai doppio clic sul collegamento con la lingua e la companion che vuoi.

Per aggiungere o rimuovere lingue o app companion in seguito: fai doppio clic su **Hex Launcher** (o esegui di nuovo
`setup.bat`).

La configurazione guidata parla **francese, inglese, giapponese, spagnolo, tedesco, italiano, portoghese (Brasile), polacco, turco,
russo e coreano**: si apre nella lingua di visualizzazione di Windows
(inglese per qualsiasi altra lingua) e il selettore in fondo alla colonna sinistra permette di cambiarla in qualsiasi momento
senza perdere ciò che hai selezionato. Per forzare una lingua: `powershell -File app\setup.ps1 -Language ja`
(stesso `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` su `detect-config.ps1`, `manage-companion-app.ps1` e `create-shortcuts.ps1`).

Se il rilevamento ha sbagliato: esegui di nuovo `setup.bat` e correggi il percorso nella pagina *Benvenuto* — non devi mai aprire
`config.json`. Per forzare un nuovo rilevamento: elimina `config.json` dalla cartella delle impostazioni ed esegui di nuovo.

Al primo avvio in una nuova lingua, il Riot Client scarica il pacchetto testo + voci
(qualche centinaio di MB). È normale.

## Aggiornamenti

A ogni avvio (collegamento del gioco o configurazione guidata), Hex Launcher chiede a GitHub qual è l'ultima versione pubblicata: una sola
richiesta a `api.github.com`, senza inviare dati, 2 secondi al massimo, durante la schermata di caricamento. Se esiste una versione più
recente, una finestra propone di installarla. *Installa* la scarica, verifica il suo hash SHA-256 pubblicato da GitHub, la
installa, poi riprende l'avvio. *Più tardi* avvia il gioco così com'è. La casella "Non chiedermelo più fino alla prossima versione"
mette a tacere quella versione; la successiva verrà proposta.

La versione installata si aggiorna tramite il suo installer. La versione portatile sostituisce i propri file sul posto senza
toccare `data\`; se la sua cartella non è scrivibile, un pulsante apre la pagina di download.

Per non controllare più nulla: deseleziona "Controlla gli aggiornamenti all'avvio" nella pagina *Benvenuto*. Senza rete,
non viene mostrato nulla. Un clone del repository non controlla nulla.

## Disinstallazione

Versione installata: *Impostazioni → App installate → Hex Launcher → Disinstalla*. I collegamenti sul desktop e nel menu Start vengono
rimossi; le impostazioni (`%LOCALAPPDATA%\hex-launcher\`) restano, per una reinstallazione. Versione portatile: elimina i collegamenti
sul desktop, la cartella Hex Launcher del menu Start, poi la cartella del launcher.

## App companion

Più app companion possono convivere; ogni collegamento ne avvia esattamente una dopo il gioco e
**chiude prima le altre** (due overlay contemporaneamente vanno in conflitto) — un collegamento senza companion le chiude tutte.
Per Porofessor questo significa chiudere il client Overwolf.
Non viene mai disinstallato nulla, a meno che tu non selezioni la casella "disinstalla" (o passi `-UninstallOthers`).

| App | Installazione | Disinstallazione |
|---|---|---|
| **Porofessor** (Overwolf) | Installer ufficiale di Overwolf, silenzioso (~10 s) quando Overwolf è già presente. Senza Overwolf compare la sua finestra di installazione: seguila (~1 min, è probabile una richiesta UAC) | **Interattiva**: Overwolf apre il proprio menu di disinstallazione con *Overwolf* **e** *Porofessor* selezionati. Deseleziona Overwolf se lo usi per altre app, poi fai clic su Uninstall. Lo strumento non decide mai al posto tuo |
| **Blitz** | `winget install Blitz.Blitz`, silenzioso (~15 s) | Silenziosa |
| **OP.GG** | Installer ufficiale da `op.gg`, silenzioso (~10 s) | Silenziosa |
| **Mobalytics** | Installer autonomo ufficiale da `mobalytics.gg`, silenzioso (~10 s) | Silenziosa |
| **DPM** | Installer autonomo ufficiale da `dpm.lol`, silenzioso (~12 s) | Silenziosa |

Regole di sicurezza, tutte imposte dal codice:
- lo strumento rifiuta di essere eseguito con privilegi elevati (amministratore) — gli installer sono per singolo utente e i comandi di disinstallazione vengono letti
  dal registro dell'utente, che qualsiasi tuo programma potrebbe alterare;
- ogni binario che esegue — un installer scaricato **o** un programma di disinstallazione letto dal registro — deve avere una
  firma Authenticode valida rilasciata all'editore indicato nel catalogo (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US per Blitz, `GAMERS NET, INC.`/US per Mobalytics, `DPMLOL SAS`/FR per DPM), o a `Riot Games, Inc.`/US per l'installer di League of Legends. Non firmato o inatteso →
  rifiutato, con un messaggio che ti invita a usare "App installate" di Windows;
- lo strumento stesso non scrive mai nel registro di Windows: **legge** soltanto le chiavi `Uninstall`;
- se un'installazione avvia l'app al termine (Mobalytics), questa viene richiusa — l'app si avvia con il gioco.

Se l'installazione automatica è impossibile (winget mancante, rete assente), si apre invece la pagina di download ufficiale nel
tuo browser: installa l'app da te, il launcher la rileva non appena esiste.

Dopo la disinstallazione di un'app Overwolf, Overwolf apre una pagina di feedback nel browser; basta chiuderla.

Uso tramite script (distribuzione):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # confirmation dialog
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # no dialog at all
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # shows what would happen
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Id: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Codici di uscita: 0 ok · 1 errore · 2 annullato o rifiutato.

### Aggiungere un'app al catalogo

Una voce in `companion-apps.json`; l'ordine dell'elenco è la priorità di rilevamento.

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

| Chiave | Descrizione |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Badge sui collegamenti di questa app: una lettera (due al massimo) su un disco colorato `#RRGGBB`, disegnato dal launcher — mai un logo di terzi. `glyphColor` (facoltativo) imposta il colore della lettera; altrimenti è scura su un disco chiaro, bianca su uno scuro. Badge mancante o non valido: il collegamento mantiene la semplice icona con bandiera |
| `signer.organization` / `signer.country` | `O=` e `C=` del certificato di firma del codice dell'editore, esatti e con distinzione tra maiuscole e minuscole. Leggili con `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Obbligatori per ogni app: altrimenti installer e programmi di disinstallazione vengono rifiutati |
| `processNames` | Processi chiusi prima della disinstallazione e dopo un'installazione che ha avviato l'app |
| `launch.path` / `launch.arguments` | Ciò che il launcher avvia dopo il gioco. Le variabili d'ambiente `%VAR%` vengono espanse |
| `detect.registryDisplayNamePattern` | Espressione regolare confrontata con il `DisplayName` delle chiavi di registro `Uninstall` (HKLM, HKLM\WOW6432Node, HKCU). OP.GG e Mobalytics includono la versione nel nome, da cui i pattern basati sul prefisso |
| `detect.path` | Alternativa: l'app è considerata installata se questo percorso esiste |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` in https, `arguments`) o `browser` (+ `browserUrl` in https) |
| `install.fallback` | Strategia usata quando quella principale fallisce (di solito `browser`); anche i suoi campi sono obbligatori |
| `install.notice` | Testo mostrato nella conferma prima dell'installazione (ad es. la nota sull'installazione di Overwolf) |
| `install.timeoutSeconds` | Quanto attendere la comparsa dell'app dopo la fine dell'installer (i codici di uscita non sono affidabili: i programmi di disinstallazione NSIS sono asincroni, Overwolf restituisce 1223 anche in caso di successo). Obbligatorio, > 0 |
| `uninstall.mode` | `silent` (usa `QuietUninstallString`, oppure `UninstallString` + `/S`) o `interactive` (esegue `UninstallString` così com'è, l'editore mostra la propria finestra) |
| `uninstall.dialogProcessNames` | Modalità interattiva: processi della finestra dell'editore da attendere (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Testo mostrato nella conferma prima della disinstallazione (ad es. l'avviso su Overwolf) |

## `config.json`

Nella cartella delle impostazioni: `%LOCALAPPDATA%\hex-launcher\config.json` (versione installata), `data\config.json`
(versione portatile). Una versione precedente lo teneva in `app\`: viene recuperato al primo avvio.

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

Le barre rovesciate vanno raddoppiate (`\\`) — è JSON. `companionApps` viene scritto da `manage-companion-app.ps1` a partire dal
catalogo; puoi comunque aggiungere a mano una voce per un'app che non è nel catalogo (`id` a tua scelta,
usato da `-Companion`). Un `config.json` di una versione precedente (blocco unico `companionApp`) viene migrato
automaticamente alla lettura successiva.

| Chiave | Descrizione |
|---|---|
| `riotClientPath` | Percorso di `RiotClientServices.exe`. Per impostazione predefinita in `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | Il file yaml in cui Riot memorizza la lingua di LoL. Sempre in `C:\ProgramData\Riot Games\Metadata\…`, salvo installazioni insolite. |
| `companionApps[].id` | Identificatore usato dai collegamenti (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Nome mostrato nella schermata di avvio. Puramente estetico. |
| `companionApps[].path` | Eseguibile da avviare. |
| `companionApps[].arguments` | Argomenti di avvio. Stringa vuota `""` se non ce ne sono. |
| `checkForUpdates` | Controllo degli aggiornamenti all'avvio (casella nella pagina *Benvenuto*). Assente → `true`. |
| `forcedTextLocale` | Lingua del testo forzato scelta in `setup.bat` (ad es. `fr_FR`), altrimenti vuota. Serve a preselezionarla nella pagina *Collegamenti*; sono i collegamenti a contenere la scelta (`-TextLocale`). |

Se un `path` non esiste sul computer, il launcher lo salta e mostra un avviso nella schermata di avvio —
il gioco parte comunque. Lo stesso vale se un collegamento richiede un `id` che non è nell'elenco.

**Un'altra app Overwolf**: mantieni `OverwolfLauncher.exe` e sostituisci l'identificatore dopo `-launchapp`
(visibile nelle proprietà del collegamento creato dall'app nel menu Start).

## Lingue

Tutte le lingue offerte da Riot sono in `locales.json` e possono essere selezionate durante l'installazione. Il collegamento si
chiama `League of Legends XX` (XX = parte del codice relativa al paese: `ja_JP` → JP, `ko_KR` → KR), seguito da
` - <app companion>` quando ne è associata una.

Icona: ogni collegamento riceve la variante con la bandiera della propria lingua dal set di icone scelto (`app/ico/<set>/hex-launcher-xx.ico`,
ad es. `hex-launcher-jp.ico` per `ja_JP`); bandiera mancante → l'icona base del set, poi il set predefinito. Il set si sceglie nella
pagina *Collegamenti* di `setup.bat` (con un'anteprima della sua icona base) e viene memorizzato in `config.json` (`iconSet`);
in modalità script: `create-shortcuts.ps1 -IconSet classic`. Qualsiasi cartella inserita in `app/ico/` che contenga un
`hex-launcher.ico` diventa un set selezionabile. I set forniti sono elencati in un ordine fisso con un'etichetta tradotta
("LoL ufficiale + badge", "LoL ufficiale, semplice", "Logo HL + badge", "Logo HL", "Classico (a rilievo)", "Bandiera flat + logo HL"); un set aggiunto viene dopo,
con il nome della sua cartella. In una nuova installazione è preselezionato `original-badges`; `flat` resta il set di riserva (icona della
finestra, bandiera mancante, LoL non trovato).
Un collegamento con un'app companion ha anche un badge colorato nell'angolo in alto a destra — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — composto durante l'installazione nella cartella delle impostazioni (`icons\<set>\companion\`) (la lettera scompare sotto i 32 px, il colore resta).
I colori dei badge sono quelli del catalogo; un set può personalizzarli con un `badge-style.json` nella propria cartella:
`{ "nightVeil": true, "reducedPalette": false }` — il velo notturno delle bandiere e/o la loro tavolozza ridotta (`flat` usa il velo,
`classic` nessuno dei due). Entrambi i set forniti contengono il file con tutte le chiavi esplicitate, come modello per nuovi set.

Due set “esterni” usano l'icona originale di League of Legends, referenziata dal `LeagueClient.exe` installato
(cartella letta da `RiotClientInstalls.json`) — mai copiata nel progetto, mai distribuita:
- `original`: l'icona semplice (`IconLocation` punta al binario). I collegamenti si distinguono allora solo dal nome.
- `original-badges`: l'icona con sopra un badge del paese (bandiera in miniatura, colori ufficiali non ritoccati) e, sotto di esso, il
  badge della companion; sotto i 32 px resta solo il badge del paese. Il file `.ico` composto viene scritto in
  `icons\original-badges\companion\` nella cartella delle impostazioni, locale a questo computer ed escluso dalla release.
Un set di questo tipo è una cartella senza alcun `.ico`, contrassegnata da `icon-source.json`: `{ "source": "league-client", "badges": true }`.
Se `LeagueClient.exe` non viene trovato, i collegamenti ricevono le icone del set predefinito.

Il set `logo-badges` non ha bandiera: la sua icona base è il solo logo HL, senza cornice, ingrandito e allineato in basso.
Ogni collegamento riceve il badge del paese (diviso in diagonale in modalità testo forzato) e il badge della companion, composti su questo
computer come per `original-badges`; marcatore `{ "source": "set-base", "badges": true }`. Rigenera l'icona con
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` necessario).
Il set `logo` è la sua versione semplice: l'icona dell'installer (logo HL centrato, senza cornice), nessun badge; i collegamenti si distinguono
solo dal nome. Marcatore `{ "source": "set-base", "badges": false }`.

Per una lingua assente dal catalogo (nuovo locale Riot):
1. aggiungi una riga a `locales.json` con il codice esatto così come appare in `available_locales` del file yaml;
2. (facoltativo) aggiungi il disegno della bandiera a `$FlagDrawings` in `app/lib/flag.lib.ps1` (usato dalle icone e dal badge
   del paese) ed esegui `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Testo forzato (voci e testo in due lingue)

Voci in una lingua, testo di gioco in un'altra: nella pagina *Collegamenti* di `setup.bat`, seleziona
"Forza il testo di gioco in:" e scegli la lingua del testo. Ogni lingua selezionata resta la lingua delle voci e mantiene il suo
collegamento normale; un secondo collegamento, `League of Legends JP-FR`, avvia il gioco con il testo forzato, con l'icona divisa
in diagonale (voci in alto, testo in basso).

> ⚠️ Questa modalità sostituisce file del gioco. Riot non consente le modifiche ai file: l'account può essere
> sanzionato, fino al ban. A tuo rischio.

Durante un avvio con testo forzato, la schermata di avvio mostra "MODIFIED GAME FILES — TEXT: …" in giallo sotto il titolo, seguito dal nome della lingua del testo (ad es. "TEXT: 日本語").

Come funziona: nessuna impostazione Riot separa testo e voci. Una volta che il client di LoL è aperto e il suo controllo dei file è terminato (circa quindici
secondi, la schermata di avvio mostra "Texte du jeu en …"), il launcher sostituisce i due
file di testo della lingua delle voci (`Global`, `UI`) con quelli della lingua scelta, scaricati dal CDN ufficiale di
Riot per la versione esatta installata (~4 MB per lingua e per patch, in cache in `%LOCALAPPDATA%\hex-launcher\text\`).
Sono i file originali firmati da Riot, identici a quelli di un giocatore in quella lingua. I file originali
vengono ripristinati all'avvio successivo.

Limiti:
- il client di LoL (menu, negozio) resta nella lingua delle voci: cambia solo il gioco durante la partita;
- inserire i file prima è inutile: il client ripara qualsiasi file modificato durante il suo controllo;
- LoL avviato senza un collegamento Hex Launcher (Riot Client, poi Gioca): all'apertura, il client di LoL controlla i propri file
  e ripristina gli originali; la partita si gioca quindi interamente nella lingua delle voci;
- offline o in caso di errore, la partita si gioca nella lingua delle voci (riga `TEXT` in `launch.log`, cartella delle impostazioni);
- con l'avvio manuale, il testo viene inserito non appena premi **Gioca** (10 min al massimo).

In modalità script: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (il launcher riceve quindi
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Icone

Il set `flat` è costruito a partire dal logo vettoriale `tools/logo/hex-launcher-logo.svg` (cornice dorata + monogramma HL + gemma,
sfondo trasparente): `tools/make-flag-icons.ps1` ne esegue il rendering con `resvg` a 256/128/64/48/32/16 px e lo compone
sopra una bandiera piatta e attenuata, disegnata in GDI+ (`$FlagDrawings` in `app/lib/flag.lib.ps1`) e ritagliata sull'interno della cornice, in `app/ico/flat/`. Richiede `resvg` nel PATH
(`scoop install resvg`); rigenera tutto con `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` per le sole icone semplici blu/verde, `-PreviewDir` per ottenere anche PNG da 256 px). L'SVG stesso è prodotto da
`python tools\logo\make-logo-svg.py` a partire dal disegno di riferimento `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` e `resvg` nel PATH; `--preview DIR` scrive tavole di controllo). La bandiera è attenuata affinché il
logo risalti: ogni colore della bandiera è ricondotto a una tavolozza di 8 colori (`$FlagPalette`), poi `$Background`
applica `Saturation` 0.72 e un velo notturno (`VeilAlpha` 60/255).

## Come funziona

L'impostazione "Lingua" del Riot Client cambia solo il launcher, non il gioco. La lingua di LoL viene letta
da `settings.locale` in `product_settings.yaml`, che il Riot Client riscrive ogni volta che si chiude.
Il launcher quindi esegue, nell'ordine:

1. Chiude il client di gioco se è in esecuzione — tramite l'API locale del Riot Client, che termina la sessione di gioco
   in modo pulito (terminare forzatamente il processo mentre Vanguard vi è agganciato è ciò che provoca VAN 216 dopo alcuni riavvii
   ravvicinati); la terminazione forzata è l'ultima risorsa. Il Riot Client viene avviato se non è in esecuzione.
2. Imposta la lingua tramite l'API locale del Riot Client, in modo che sia lui stesso a scrivere `settings.locale`
   (scrivere quel file a sua insaputa non regge: lo riscrive dalla memoria entro pochi secondi).
3. Gli chiede il gioco tramite la stessa API — ciò che fa il pulsante **Gioca** — poi verifica che il client di
   gioco compaia davvero prima di considerarlo un successo.
4. Altrimenti subentra l'avvio manuale: tutti i processi Riot chiusi, `settings.locale` riscritto
   (`default_locale`, gestito da Riot, non viene mai toccato), riavvio con `--launch-product`, e sei tu a premere
   **Gioca** nel Riot Client: il launcher non si blocca mai del tutto. `-NoLocalApi` forza questo avvio manuale.
   Quando l'attesa si prolunga (più di 2 min), la schermata di avvio propone **Force manual start**: un clic passa
   all'avvio manuale solo per questo avvio — nulla viene memorizzato. La ✕ in alto a destra della schermata di avvio ferma il
   launcher senza fare altro — nulla viene chiuso, Riot e il gioco restano come sono, riprova più tardi.
   A partire da quattro avvii del gioco in meno di cinque minuti, Vanguard mostra l'errore VAN 216 e chiude il client, in qualunque modo
   il gioco sia stato chiuso. È allora necessario riavviare Windows — la schermata di avvio avvisa a partire dal terzo avvio.
5. Chiude le altre app companion di `config.json`, poi avvia quella indicata da `-Companion`, se presente.

Testo forzato (`-TextLocale`): prima del passaggio 1, un'eventuale sostituzione precedente viene annullata (prima di qualsiasi cambio di lingua);
dopo il passaggio 3 — o 4, una volta premuto **Gioca** — vengono inseriti i file di testo della lingua scelta.

Il launcher non conserva memoria: l'avvio diretto viene tentato ogni volta. Se continua a fallire sul tuo computer,
seleziona "Avvio manuale" (sezione Compatibilità Riot) in `setup.bat` — il launcher passa allora direttamente a quello.

## Risoluzione dei problemi

- **Il gioco resta nella vecchia lingua**: il Riot Client era ancora in esecuzione durante la riscrittura.
  Il launcher lo chiude da solo, ma se un processo è bloccato, chiudilo a mano (icona nell'area di notifica → Esci) e riprova.
- **Non succede nulla con il doppio clic**: apri un terminale PowerShell nella cartella ed esegui
  `.\app\launch-lol.ps1 -Locale ja_JP` per vedere l'errore (file di configurazione non trovato, percorso errato…).
- **Caratteri illeggibili nella schermata di avvio o nelle finestre** (`Ã©`, `â€¦`): un `.ps1` è stato salvato di nuovo senza BOM.
  Tutti gli script (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) devono essere in
  **UTF-8 con BOM** (VS Code: barra di stato → codifica → "Salva con codifica").
- **Il testo non è nella lingua forzata**: leggi le righe `TEXT` di `launch.log` (cartella delle impostazioni) (offline, patch in
  corso, lingua delle voci non ancora installata…).
- **Icona del collegamento non aggiornata**: cache delle icone di Windows. Clic destro → Aggiorna nella cartella,
  altrimenti disconnettiti e accedi di nuovo.
- **"Non eseguire come amministratore"**: hai avviato `setup.bat` con privilegi elevati. Avvialo normalmente.
- **"winget non è disponibile"**: App Installer manca in questo Windows. Installalo dal Microsoft Store,
  oppure lascia che lo strumento apra la pagina di download di Blitz nel browser.
- **"programma di disinstallazione … non firmato"**: il programma di disinstallazione trovato nel registro non è firmato dall'editore previsto;
  lo strumento non lo eseguirà. Disinstalla invece l'app da "App installate" di Windows.
- **L'app companion è ancora presente dopo "Disinstalla"**: hai chiuso la finestra dell'editore senza
  confermare (Overwolf), oppure la disinstallazione ha richiesto più tempo del previsto. Non è stato installato altro; esegui di nuovo `setup.bat`.
- **Provare senza avviare il gioco**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  mostra la schermata di avvio e riscrive la copia, senza chiudere né avviare nulla.
  `app\manage-companion-app.ps1 -DryRun` mostra le azioni sulle app companion senza eseguirle.

## Fiducia

- **Codice aperto.** Tutto il codice è testo in chiaro (PowerShell) in `app\`, identico a questo repository; `setup.bat` è una sola riga.
- **Nulla esce dal tuo PC.** Nessun account, nessuna telemetria, nessun server. Internet serve solo a scaricare un'app
  companion che hai selezionato, l'installer ufficiale di League of Legends se lo chiedi, i file di testo della modalità testo forzato (CDN ufficiale di Riot) e a controllare gli aggiornamenti su GitHub
  (disattivabile).
- **Mai come amministratore.** Il registro di Windows viene letto, mai scritto. Lo strumento scrive solo le proprie impostazioni
  (`%LOCALAPPDATA%\hex-launcher\` o `data\`), i collegamenti (desktop, menu Start) e, in modalità testo forzato, due dei file di testo
  del gioco.
- **Nulla senza un tuo clic.** League of Legends viene installato solo se fai clic sul suo pulsante. Un'app companion viene installata o disinstallata solo dopo *Applica*, e l'elenco delle
  azioni viene mostrato prima.
- **Il gioco non viene modificato**, tranne in modalità testo forzato: la lingua passa attraverso l'API locale del Riot Client,
  come la sua stessa impostazione.
- **Verificabile.** Lo SHA-256 dell'installer e dello zip è pubblicato con ogni release, e l'aggiornamento
  automatico rifiuta qualsiasi file che non corrisponda. Unica dipendenza binaria: la `libzstd.dll` ufficiale, il cui hash viene
  verificato prima del caricamento.

## Contenuto della cartella

| File | Ruolo |
|---|---|
| `setup.bat` | **Fai doppio clic su questo** (in precedenza `install.bat`): apre la configurazione guidata (una finestra: rilevamento, app companion, collegamenti). Versione installata: il collegamento **Hex Launcher** nel menu Start |
| `data/` | Solo versione portatile: le impostazioni (`config.json`, log, icone composte), accanto a `setup.bat`. Versione installata: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Guida rapida (11 lingue) |
| `app/` | Il motore — nulla da modificare qui |
| `app/setup.ps1` | La configurazione guidata (finestra unica in stile LoL) |
| `app/locales.json` | Catalogo delle lingue proposte durante l'installazione (codice Riot + etichetta mostrata) |
| `app/companion-apps.json` | Catalogo delle app companion: come rilevare, installare, disinstallare e avviare ciascuna, e chi ne firma i binari |
| `app/launch-lol.ps1` | Il launcher: chiude il Riot Client, forza la lingua, riavvia il gioco (+ l'app companion indicata da `-Companion`) |
| `app/detect-config.ps1` | Chiamato da `setup.bat`: rileva Riot e le app companion già installate |
| `app/manage-companion-app.ps1` | Chiamato da `setup.bat`: selettore delle app companion, installa quelle mancanti, disinstalla su richiesta |
| `app/create-shortcuts.ps1` | Chiamato da `setup.bat`: selettore di lingue + companion, poi un `.lnk` per combinazione sul desktop e/o nel menu Start (ripiega sulla cartella delle impostazioni se una posizione non è scrivibile) |
| `app/remove-shortcuts.ps1` | Chiamato dal programma di disinstallazione: rimuove i collegamenti di questa copia dal desktop e dal menu Start |
| `app/lib/app-data.lib.ps1` | Cartella delle impostazioni (installata o portatile), tipo di copia, recupero di un `config.json` lasciato in `app\` da una versione precedente |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Aggiornamenti: ultima release GitHub, finestra "Aggiornamento disponibile", download verificato con SHA-256 e poi installazione |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Lettura/scrittura di `.ico`, icona di un binario letta in memoria, composizione dei badge della companion e del paese |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Bandiere disegnate in GDI+ (un'unica definizione per icone e badge del paese); Riot Client e `LeagueClient.exe` letti dai file ufficiali di Riot |
| `app/lib/riot-game-install.lib.ps1` | Installazione di League of Legends: installer ufficiale per il server del tuo paese, firma verificata prima dell'esecuzione |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Traduzioni della configurazione guidata e della console: un dizionario per lingua (`fr.json`, `en.json`, `ja.json`…), stesse chiavi ovunque |
| `app/lib/companion-app.lib.ps1` | Funzioni condivise: catalogo, rilevamento tramite il registro (sola lettura), comando di disinstallazione, verifica della firma Authenticode |
| `app/lib/launch-config.lib.ps1` | Funzioni condivise: lettura/scrittura di `config.json`, migrazione del vecchio formato ad app singola |
| `app/lib/splash.lib.ps1` | Schermata animata condivisa (avvio del gioco, installazione delle app companion) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Testo forzato: inserimento e ripristino dei file di testo; lettura di `Game.ok` e `Game.manifest` (sola lettura) e cache; download per intervalli dal CDN di Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | Decompressione zstd (DLL ufficiale, hash verificato) e lettura del manifest RMAN del patcher di Riot |
| `app/lib/icon-split.lib.ps1` | Icona divisa in diagonale dei collegamenti con testo forzato |
| `tests/` | Test Pester (`Invoke-Pester -Path tests`) |
| `tools/` | Solo sviluppo, non distribuito: `make-release.ps1`, `fetch-libzstd.ps1` (scarica di nuovo `libzstd.dll` dalla release ufficiale e ne verifica gli hash), `make-flag-icons.ps1` (rigenera il set di icone `flat` dal logo vettoriale), `make-logo-icon.ps1` (rigenera l'icona del set `logo-badges`), `watch-launch.ps1` (prova reale: avvia il gioco e registra le scritture sui file di testo), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (il logo HL originale, fonte di riferimento) |
| `app/ico/` | Set di icone, una cartella ciascuno: `flat/` (predefinito: bandiera piatta dietro il logo HL) e `classic/` (le vecchie icone a rilievo); ognuno contiene l'icona base + una variante con bandiera per lingua (`hex-launcher-xx.ico`); le icone bandiera + badge composte su questo computer vanno nella cartella delle impostazioni (`icons\<set>\companion\`). `original/` e `original-badges/` contengono solo un marcatore `icon-source.json`: l'icona originale del gioco, referenziata dal `LeagueClient.exe` installato — semplice, oppure con i badge del paese e della companion composti su questo computer; `logo-badges/`: una sola icona base (logo HL senza cornice né bandiera), su cui i badge del paese e della companion vengono composti su questo computer; `logo/`: la stessa icona dell'installer, senza badge |

## Sviluppo

Per eseguire il launcher non serve altro che Windows 10/11. Per contribuire sì:

| Esigenza | Strumento | Da dove proviene |
|---|---|---|
| Eseguire gli script, interfaccia WinForms, disegno GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | integrati in Windows |
| Test | Pester 3.4 | fornito con Windows PowerShell 5.1 |
| Rigenerare il set di icone `flat` (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Rigenerare l'icona del set `logo-badges` (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Rigenerare l'SVG del logo (`tools/logo/make-logo-svg.py`) | Python 3 con Pillow e numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Creare l'installer (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Pubblicare una release (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, con accesso effettuato | `scoop install gh` o https://cli.github.com |
| Cambiare la versione di `libzstd.dll` (`tools/fetch-libzstd.ps1`) | nessuno (PowerShell) | release ufficiale https://github.com/facebook/zstd/releases |

Tutto ciò che si trova in `tools/` e `tests/` resta fuori dallo zip della release. I colori delle bandiere passano per la tavolozza ridotta e l'attenuazione di
`app/lib/palette.lib.ps1`; i badge delle companion ne riprendono il velo notturno e/o la tavolozza ridotta solo nei set che lo richiedono (`badge-style.json`).

## Test

Pester 3.4 è fornito con Windows PowerShell 5.1 — nulla da installare:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Installer, programmi di disinstallazione, rete e registro sono simulati: i test non toccano mai il computer.

## Realizzato con claude_forge

Questo launcher è stato sviluppato con [Claude Code](https://claude.com/claude-code) e la skill
**[claude_forge](https://github.com/jeanchristoph/claude_forge)**: un flusso di sviluppo basato sui branch —
brief approvato prima della prima riga di codice, piano strutturato, registro delle decisioni tenuto in tempo reale, test scritti
insieme al codice. I file di tracciamento si trovano in `.forge/`: ogni branch vi conserva il proprio brief, piano e registro, leggibili
da chiunque.
