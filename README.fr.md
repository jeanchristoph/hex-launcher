# Hex Launcher

[English](README.md) · **Français** · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Projet non affilié à Riot Games.** Riot Games ne soutient ni ne sponsorise ce projet. League of Legends et Riot Games sont des marques ou marques déposées de Riot Games, Inc.

> **Utilisation à vos risques.** Cet outil n'est pas un logiciel Riot et s'utilise à vos propres risques : l'auteur ne peut être tenu responsable d'aucune sanction appliquée à votre compte Riot (suspension, bannissement), ni d'aucun autre dommage.

**Windows uniquement, pour l'instant** (Windows 10/11, PowerShell 5.1 inclus — macOS non pris en charge).

Assistant de lancement League of Legends pour Windows : démarre le jeu dans la langue de son choix
(japonais, français…) depuis un raccourci, avec un petit splash animé et sans console noire, et gère les
**applications compagnon** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) — on coche celles qu'on veut, l'outil les
installe, et on obtient un raccourci par langue × appli compagnon
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Aucune donnée collectée, aucune télémétrie, aucun compte.** L'outil ne parle qu'au Riot Client de votre PC, ne va sur
> Internet que pour une appli compagnon que vous avez cochée, pour installer League of Legends si vous le demandez et
> pour vérifier s'il existe une nouvelle version (désactivable), refuse le mode administrateur et n'installe rien sans
> votre clic. `setup.bat` tient en une ligne, tout le code est en clair. Détails : [Confiance](#confiance).

## Installer

1. Ouvrez la **[dernière version](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, puis, dans la rubrique *Assets* en bas de la page, téléchargez **`hex-launcher-setup-x.y.z.exe`**.
2. Double-cliquez dessus. Si Windows affiche « Windows a protégé votre ordinateur » (l'installeur n'est pas signé) : *Informations complémentaires* → *Exécuter quand même*.
3. À la fin, l'assistant s'ouvre : détection, applis compagnon, raccourcis. Lancez ensuite le jeu depuis les raccourcis « League of Legends XX » du Bureau ou du menu Démarrer.

**Version portable** (sans installation, par exemple sur une clé USB) : téléchargez **`hex-launcher-portable-x.y.z.zip`**, décompressez-le où vous voulez, puis double-cliquez sur `setup.bat`.

Les mises à jour suivantes se proposent d'elles-mêmes au lancement. Détails : [Mise en route](#mise-en-route-sur-une-nouvelle-machine).

## Mise en route sur une nouvelle machine

0. **[Télécharger la dernière version](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, au choix :
   - **Installeur** `hex-launcher-setup-x.y.z.exe` (recommandé) : installe dans `%LOCALAPPDATA%\Programs\hex-launcher`
     sans droits administrateur, ajoute **Hex Launcher** au menu Démarrer et une entrée dans *Applications installées*.
     Windows SmartScreen peut afficher « Windows a protégé votre ordinateur » : l'installeur n'est pas signé (un
     certificat de signature est payant). Vérifiez son empreinte SHA-256, puis *Informations complémentaires* →
     *Exécuter quand même* ;
   - **Version portable** `hex-launcher-portable-x.y.z.zip` : à décompresser où l'on veut (Documents, clé USB). Rien
     n'est installé ; les réglages restent dans `data\`, à côté de `setup.bat`, et voyagent avec le dossier.

   Ou cloner le dépôt.
1. Version portable : copier le dossier où on veut — **sans** son dossier `data\` s'il vient d'une autre machine, pour
   que la détection se fasse.
2. Double-cliquer sur **`setup.bat`**, ou sur **Hex Launcher** dans le menu Démarrer (version installée) — jamais
   « Exécuter en tant qu'administrateur » : l'outil refuse, volontairement. Une fenêtre, trois étapes :
   - **[1/3] Détection** — trouve le Riot Client (via `RiotClientInstalls.json`, le fichier officiel de Riot) et toutes
     les applis compagnon du catalogue déjà installées, puis écrit `config.json` (jamais écrasé s'il existe déjà :
     les réglages manuels sont conservés). Les deux chemins Riot sont affichés dans des champs modifiables avec un
     bouton *Parcourir…* : un chemin faux se corrige sur place, est enregistré sur *Suivant*, et reste signalé en
     rouge tant qu'il ne mène pas à un vrai fichier. Si League of Legends n'est pas installé, un bouton le propose :
     l'installeur officiel de Riot est téléchargé, sa signature vérifiée, puis il est lancé. Le jeu s'installe ensuite
     depuis le Riot Client, une fois connecté à votre compte ;
   - **[2/3] Applis compagnon** — une boîte de dialogue liste chaque appli du catalogue avec une case à cocher,
     pré-cochée d'après le choix précédent (sinon d'après ce qui est installé). Les applis cochées absentes sont
     installées. Une case à part, **décochée par défaut**, permet aussi de désinstaller les applis décochées
     présentes. Une confirmation liste exactement ce qui va se passer ; « Annuler » ne touche à rien ;
   - **[3/3] Raccourcis** — une boîte de dialogue pour cocher les langues (la première fois : JP et la langue choisie en bas à gauche de l'assistant pré-cochées, le français si elle n'a pas de voix LoL ; la liste du texte forcé propose aussi cette langue par défaut) et
     les applis compagnon à combiner. Un raccourci par langue × appli est créé sur le Bureau, dans le menu Démarrer
     (dossier Hex Launcher) ou aux deux endroits, selon les cases « Emplacement des raccourcis » (les deux par
     défaut). Décocher un emplacement en retire les raccourcis de ce lanceur. Nom : `League of Legends JP - Blitz` ;
     sans compagnon coché, simplement `League of Legends JP`. Les raccourcis obsolètes de ce lanceur sont retirés.
     Si un emplacement est inaccessible (dossier protégé, OneDrive…), ils sont créés dans le dossier des réglages à
     la place. Dans le menu Démarrer, les raccourcis n'apparaissent que dans « Toutes les applis » et dans la
     recherche. Pour les épingler : clic droit → Épingler à l'écran de démarrage. Un raccourci **Hex Launcher** (icône engrenage) est posé
     au même endroit : il rouvre cet assistant.
3. Double-cliquer sur le raccourci de la langue et du compagnon voulus.

Pour ajouter ou retirer des langues ou des applis compagnon plus tard : double-cliquer sur **Hex Launcher**
(ou relancer `setup.bat`).

L'assistant lui-même parle **français, anglais, japonais, espagnol, allemand, italien, portugais (Brésil), polonais,
turc, russe et coréen** : il s'ouvre dans la langue d'affichage de Windows
(anglais pour toute autre langue) et le sélecteur en bas de la colonne de gauche bascule à tout moment sans
perdre ce qui est coché. Pour forcer une langue : `powershell -File app\setup.ps1 -Language ja`
(même paramètre `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` sur `detect-config.ps1`, `manage-companion-app.ps1` et `create-shortcuts.ps1`).

Si la détection s'est trompée : relancer `setup.bat` et corriger le chemin sur la page *Bienvenue* — il n'y a
jamais besoin d'ouvrir `config.json`. Pour forcer une nouvelle détection : supprimer `config.json` du dossier des réglages puis relancer.

Au premier lancement dans une nouvelle langue, le Riot Client télécharge le pack de textes + voix
(quelques centaines de Mo). C'est normal.

## Mises à jour

À chaque lancement (raccourci de jeu ou assistant), Hex Launcher demande à GitHub la dernière version publiée : une
seule requête à `api.github.com`, sans aucune donnée envoyée, 2 secondes au plus, pendant l'écran de chargement. Si une
version plus récente existe, une fenêtre propose de l'installer. *Installer* la télécharge, vérifie son empreinte
SHA-256 publiée par GitHub, l'installe, puis reprend le lancement. *Plus tard* lance le jeu tel quel. La case « Ne plus
me demander jusqu'à la prochaine version » fait taire cette version-là ; la suivante sera proposée.

La version installée se met à jour par son installeur. La version portable remplace ses fichiers sur place sans toucher
à `data\` ; si son dossier n'est pas modifiable, un bouton ouvre la page de téléchargement.

Pour ne plus rien vérifier : décocher « Vérifier les mises à jour au lancement » sur la page *Bienvenue*. Sans réseau,
rien ne s'affiche. Un clone du dépôt ne vérifie rien.

## Désinstaller

Version installée : *Paramètres → Applications installées → Hex Launcher → Désinstaller*. Les raccourcis du Bureau et du
menu Démarrer sont retirés ; les réglages (`%LOCALAPPDATA%\hex-launcher\`) restent, pour une réinstallation. Version
portable : supprimer les raccourcis du Bureau, le dossier Hex Launcher du menu Démarrer, puis le dossier du lanceur.

## Applications compagnon

Plusieurs applis compagnon peuvent cohabiter ; chaque raccourci en lance exactement une après le jeu, et
**ferme d'abord les autres** (deux overlays en même temps entrent en conflit) — un raccourci sans compagnon les ferme toutes.
Pour Porofessor, cela revient à fermer le client Overwolf.
Rien n'est jamais désinstallé sans avoir coché la case « désinstaller » (ou passé `-UninstallOthers`).

| Appli | Installation | Désinstallation |
|---|---|---|
| **Porofessor** (Overwolf) | Installeur officiel Overwolf, silencieux (~10 s) quand Overwolf est déjà présent. Sans Overwolf, sa fenêtre d'installation s'affiche : suivez-la (~1 min, une invite UAC est probable) | **Interactive** : Overwolf ouvre son propre menu de désinstallation avec *Overwolf* **et** *Porofessor* cochés. Décochez Overwolf si vous l'utilisez pour d'autres applis, puis cliquez sur Uninstall. L'outil ne décide jamais à votre place |
| **Blitz** | `winget install Blitz.Blitz`, silencieux (~15 s) | Silencieuse |
| **OP.GG** | Installeur officiel depuis `op.gg`, silencieux (~10 s) | Silencieuse |
| **Mobalytics** | Installeur officiel autonome depuis `mobalytics.gg`, silencieux (~10 s) | Silencieuse |
| **DPM** | Installeur officiel autonome depuis `dpm.lol`, silencieux (~12 s) | Silencieuse |

Règles de sûreté, toutes appliquées par le code :
- l'outil refuse de tourner élevé (administrateur) — les installeurs sont per-user, et les commandes de
  désinstallation sont lues dans le registre utilisateur, que n'importe quel programme à vous pourrait altérer ;
- tout binaire exécuté — installeur téléchargé **ou** désinstalleur lu dans le registre — doit porter une signature
  Authenticode valide émise pour l'éditeur nommé dans le catalogue (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US pour Blitz, `GAMERS NET, INC.`/US pour Mobalytics, `DPMLOL SAS`/FR pour DPM), ou pour `Riot Games, Inc.`/US s'il s'agit de l'installeur de League of Legends. Non signé ou éditeur
  inattendu → refusé, avec un message renvoyant vers « Applications installées » de Windows ;
- l'outil lui-même n'écrit jamais dans le registre Windows : il **lit** seulement les clés `Uninstall` ;
- si l'installeur lance l'appli à la fin (Mobalytics), elle est refermée — elle démarrera avec le jeu.

Si l'installation automatique est impossible (winget absent, réseau coupé), la page de téléchargement officielle
s'ouvre dans le navigateur : installez l'appli vous-même, le lanceur la prend en compte dès qu'elle existe.

Après la désinstallation d'une appli Overwolf, Overwolf ouvre une page de feedback dans le navigateur ; la fermer suffit.

Usage scripté (déploiement) :
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # dialogue de confirmation
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # aucun dialogue
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # montre ce qui serait fait
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Identifiants : `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Codes de sortie : 0 ok · 1 erreur · 2 annulé ou refusé.

### Ajouter une appli au catalogue

Une entrée dans `companion-apps.json` ; l'ordre de la liste est la priorité de détection.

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

| Clé | Description |
|---|---|
| `signer.organization` / `signer.country` | `O=` et `C=` du certificat de signature de code de l'éditeur, exacts et sensibles à la casse. À lire avec `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Obligatoire pour chaque appli : installeurs et désinstalleurs sont refusés sinon |
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Pastille des raccourcis de cette appli : une lettre (deux au plus) sur un disque de couleur `#RRGGBB`, dessinée par le lanceur — jamais un logo tiers. `glyphColor` (optionnel) fixe la couleur de la lettre ; sinon elle est sombre sur disque clair, blanche sur disque sombre. Pastille absente ou invalide : le raccourci garde l'icône drapeau seule |
| `processNames` | Process fermés avant une désinstallation, et après une installation qui a lancé l'appli |
| `launch.path` / `launch.arguments` | Ce que le lanceur démarre après le jeu. Les variables `%VAR%` sont résolues |
| `detect.registryDisplayNamePattern` | Regex comparée au `DisplayName` des clés `Uninstall` du registre (HKLM, HKLM\WOW6432Node, HKCU). OP.GG et Mobalytics mettent leur version dans le nom, d'où des motifs par préfixe |
| `detect.path` | Repli : l'appli est considérée installée si ce chemin existe |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` en https, `arguments`) ou `browser` (+ `browserUrl` en https) |
| `install.fallback` | Stratégie utilisée si la principale échoue (en général `browser`) ; ses propres champs sont requis aussi |
| `install.notice` | Texte affiché dans la confirmation avant installation (ex. la note sur le setup Overwolf) |
| `install.timeoutSeconds` | Attente maximale de l'apparition de l'appli après le retour de l'installeur (les codes de sortie ne sont pas fiables : désinstalleurs NSIS asynchrones, Overwolf renvoie 1223 même en succès). Obligatoire, > 0 |
| `uninstall.mode` | `silent` (`QuietUninstallString`, sinon `UninstallString` + `/S`) ou `interactive` (`UninstallString` telle quelle, l'éditeur affiche son propre dialogue) |
| `uninstall.dialogProcessNames` | Mode interactif : process du dialogue de l'éditeur à attendre (Overwolf : `OWUninstallMenu`) |
| `uninstall.notice` | Texte affiché dans la confirmation avant désinstallation (ex. l'avertissement Overwolf) |

## `config.json`

Dans le dossier des réglages : `%LOCALAPPDATA%\hex-launcher\config.json` (version installée), `data\config.json`
(version portable). Une version antérieure le gardait dans `app\` : il est repris au premier lancement.

```json
{
  "riotClientPath": "C:\\Riot Games\\Riot Client\\RiotClientServices.exe",
  "productSettingsPath": "C:\\ProgramData\\Riot Games\\Metadata\\league_of_legends.live\\league_of_legends.live.product_settings.yaml",
  "companionApps": [
    { "id": "porofessor", "name": "Porofessor", "path": "C:\\Program Files (x86)\\Overwolf\\OverwolfLauncher.exe",
      "arguments": "-launchapp pibhbkkgefgheeglaeemkkfjlhidhcedalapdggh -from-startmenu" },
    { "id": "blitz", "name": "Blitz", "path": "C:\\Users\\<utilisateur>\\AppData\\Local\\Programs\\Blitz\\Blitz.exe", "arguments": "" }
  ]
}
```

Les `\` doivent être doublés (`\\`) — c'est du JSON. `companionApps` est écrit par `manage-companion-app.ps1`
depuis le catalogue ; on peut toujours ajouter une entrée à la main pour une appli hors catalogue (n'importe quel
`id`, utilisé par `-Companion`). Un `config.json` d'une version antérieure (bloc unique `companionApp`) est migré
automatiquement à la prochaine lecture.

| Clé | Description |
|---|---|
| `riotClientPath` | Chemin de `RiotClientServices.exe`. Par défaut dans `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | Le fichier yaml où Riot stocke la langue de LoL. Toujours dans `C:\ProgramData\Riot Games\Metadata\…`, sauf installation exotique. |
| `companionApps[].id` | Identifiant utilisé par les raccourcis (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Nom affiché dans le splash. Cosmétique. |
| `companionApps[].path` | Exécutable à lancer. |
| `companionApps[].arguments` | Arguments de lancement. Chaîne vide `""` si aucun. |
| `checkForUpdates` | Vérification des mises à jour au lancement (case de la page *Bienvenue*). Absent → `true`. |
| `forcedTextLocale` | Langue du texte forcé choisie dans `setup.bat` (ex. `fr_FR`), vide sinon. Sert à la présélection de la page *Raccourcis* ; ce sont les raccourcis qui portent le choix (`-TextLocale`). |

Si un `path` n'existe pas sur la machine, le lanceur l'ignore et affiche un avertissement dans le splash —
le jeu démarre quand même. Idem si un raccourci demande un `id` absent de la liste.

**Autre appli Overwolf** : garder `OverwolfLauncher.exe` et remplacer l'identifiant après `-launchapp`
(visible dans les propriétés du raccourci que l'appli a créé dans le menu Démarrer).

## Langues

Toutes les langues que Riot propose sont dans `locales.json` et cochables à l'install. Le raccourci
s'appelle `League of Legends XX` (XX = partie pays du code : `ja_JP` → JP, `ko_KR` → KR), suivi de
` - <appli compagnon>` quand une appli lui est attachée.

Icône : chaque raccourci reçoit la variante drapeau de sa langue dans le jeu d'icônes choisi (`app/ico/<jeu>/hex-launcher-xx.ico`,
par exemple `hex-launcher-jp.ico` pour `ja_JP`) ; sans drapeau → l'icône de base du jeu, puis le jeu par défaut. Le jeu se
choisit sur la page *Raccourcis* de `setup.bat` (avec un aperçu de son icône de base) et reste mémorisé dans `config.json`
(`iconSet`) ; en mode script : `create-shortcuts.ps1 -IconSet classic`. Tout dossier déposé dans `app/ico/` qui contient
un `hex-launcher.ico` devient un jeu sélectionnable. Les jeux livrés s'affichent dans un ordre fixe et sous un libellé
traduit (« LoL officielle + pastilles », « LoL officielle, nue », « Logo HL + pastilles », « Logo HL », « Classique (relief) », « Drapeau plat + logo HL ») ;
un jeu ajouté s'affiche après, sous le nom de son dossier. Installation neuve : `original-badges` est présélectionné ;
`flat` reste le jeu de repli (icône de fenêtre, drapeau manquant, LoL introuvable).
Un raccourci avec appli compagnon porte en plus une pastille de couleur en haut à droite — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — composée à l'installation dans le dossier des réglages (`icons\<jeu>\companion\`) (la lettre disparaît sous 32 px, la couleur reste).
Les couleurs de pastille sont celles du catalogue ; un jeu peut les styler par un `badge-style.json` dans son dossier :
`{ "nightVeil": true, "reducedPalette": false }` — voile nuit des drapeaux et/ou leur palette réduite (`flat` prend le
voile, `classic` ni l'un ni l'autre). Les deux jeux livrés portent le fichier avec toutes les clés explicites, modèle pour un nouveau jeu.

Deux jeux « externes » utilisent l'icône officielle de League of Legends, référencée depuis le `LeagueClient.exe` installé
(dossier lu dans `RiotClientInstalls.json`) — jamais copiée dans le projet, jamais distribuée :
- `original` : l'icône nue (`IconLocation` pointe sur le binaire). Les raccourcis ne se distinguent alors que par leur nom.
- `original-badges` : l'icône surmontée d'une pastille pays (drapeau miniature, couleurs officielles brutes) puis, en dessous,
  de la pastille compagnon ; sous 32 px seule la pastille pays subsiste. Le `.ico` composé est écrit dans
  `icons\original-badges\companion\` du dossier des réglages, propre à ce poste et hors release.
Un tel jeu est un dossier sans `.ico`, marqué par `icon-source.json` : `{ "source": "league-client", "badges": true }`.
Si `LeagueClient.exe` est introuvable, les raccourcis reçoivent les icônes du jeu par défaut.

Le jeu `logo-badges` n'a pas de drapeau : son icône de base est le logo HL seul, sans cadre, agrandi et calé en bas.
Chaque raccourci y reçoit la pastille pays (coupée en diagonale en mode texte forcé) et la pastille compagnon, composées
sur ce poste comme pour `original-badges` ; marqueur `{ "source": "set-base", "badges": true }`. L'icône se régénère avec
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` requis).
Le jeu `logo` en est la version nue : l'icône de l'installeur (logo HL centré, sans cadre), sans pastille ; les raccourcis ne
diffèrent que par leur nom. Marqueur `{ "source": "set-base", "badges": false }`.

Pour une langue absente du catalogue (nouvelle locale Riot) :
1. ajouter une ligne dans `locales.json` avec le code exact tel qu'il apparaît dans `available_locales`
   du fichier yaml ;
2. (optionnel) ajouter le dessin du drapeau dans `$FlagDrawings` de `app/lib/flag.lib.ps1` (il sert aux icônes et à la
   pastille pays) et lancer `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Texte forcé (voix et texte dans deux langues)

Les voix dans une langue, le texte en jeu dans une autre : sur la page *Raccourcis* de `setup.bat`, cochez
« Forcer le texte en jeu en : » et choisissez la langue du texte. Chaque langue cochée reste celle des voix et garde son
raccourci normal ; un second raccourci, `League of Legends JP-FR`, lance le jeu avec le texte forcé, son icône coupée en
diagonale (voix en haut, texte en bas).

> ⚠️ Ce mode remplace des fichiers du jeu. Riot n'autorise pas les modifications de fichiers : le compte peut être
> sanctionné, jusqu'au bannissement. À vos risques.

Pendant un lancement avec texte forcé, le splash affiche en jaune sous le titre « MODIFIED GAME FILES — TEXT: … », suivi du nom de la langue du texte (ex. « TEXT: 日本語 »).

Comment : aucun réglage Riot ne sépare texte et voix. Une fois le client LoL ouvert et sa vérification des fichiers passée (une
quinzaine de secondes, le splash affiche « Texte du jeu en … »), le lanceur remplace les deux
fichiers texte de la langue des voix (`Global`, `UI`) par ceux de la langue choisie, téléchargés depuis le CDN officiel
de Riot pour la version exacte installée (~4 Mo par langue et par patch, en cache dans `%LOCALAPPDATA%\hex-launcher\text\`).
Ce sont les fichiers originaux signés par Riot, identiques à ceux d'un joueur dans cette langue. Les fichiers d'origine
sont remis en place au lancement suivant.

Limites :
- le client LoL (menus, boutique) reste dans la langue des voix : seul le jeu en partie change ;
- poser plus tôt est inutile : le client répare tout fichier modifié lors de sa vérification ;
- LoL lancé sans raccourci Hex Launcher (Riot Client, puis Jouer) : à son ouverture, le client LoL vérifie ses fichiers
  et remet ceux d'origine ; la partie se joue alors entièrement dans la langue des voix ;
- hors ligne ou en cas d'erreur, la partie se joue dans la langue des voix (ligne `TEXT` dans `launch.log`, dossier des réglages) ;
- en démarrage manuel, le texte est posé dès que vous appuyez sur **Jouer** (10 min au plus).

En mode script : `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (le lanceur reçoit alors
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Icônes

Le jeu `flat` est construit à partir du logo vectoriel `tools/logo/hex-launcher-logo.svg` (cadre or +
monogramme HL + gemme, fond transparent) : `tools/make-flag-icons.ps1` le rend avec `resvg` à 256/128/64/48/32/16 px et le
compose sur un drapeau plat atténué, dessiné en GDI+ (`$FlagDrawings` de `app/lib/flag.lib.ps1`) et découpé à l'intérieur du cadre, dans `app/ico/flat/`. Nécessite `resvg` dans le PATH
(`scoop install resvg`) ; tout régénérer avec `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` pour les seules icônes unies bleue/verte, `-PreviewDir` pour obtenir aussi des PNG 256 px). Le SVG lui-même
est produit par `python tools\logo\make-logo-svg.py` depuis le dessin de référence `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` et `resvg` dans le PATH ; `--preview DOSSIER` écrit des planches de contrôle). Le drapeau est
atténué pour que le logo ressorte : chaque couleur de drapeau est ramenée à une palette de 8 teintes (`$FlagPalette`),
puis le bloc `$Background` applique `Saturation` 0,72 et un voile nuit (`VeilAlpha` 60/255).

## Comment ça marche

Le réglage « Langue » du Riot Client ne change que le lanceur, pas le jeu. La langue de LoL est lue
dans `settings.locale` du fichier `product_settings.yaml`, que le Riot Client réécrit à chaque fermeture.
Le lanceur fait donc, dans l'ordre :

1. Fermer le client de jeu s'il tourne — par l'API locale du Riot Client, qui clôt la session de jeu proprement
   (tuer le process pendant que Vanguard y est attaché, c'est ce qui déclenche VAN 216 après quelques relances
   rapprochées) ; le kill reste le dernier recours. Le Riot Client est démarré s'il ne l'est pas.
2. Poser la langue par l'API locale du Riot Client, qui écrit alors `settings.locale` lui-même
   (écrire ce fichier dans son dos ne tient pas : il le réécrit depuis sa mémoire en quelques secondes).
3. Lui demander le jeu par la même API — l'équivalent du clic sur **Play** — puis vérifier que le client de
   jeu apparaît vraiment avant de considérer que c'est gagné.
4. À défaut : le démarrage manuel reprend la main — tout Riot fermé, `settings.locale` réécrit
   (`default_locale`, géré par Riot, n'est jamais touché), relance avec `--launch-product`, et c'est à vous
   d'appuyer sur **Jouer** dans le Riot Client : le lanceur n'échoue jamais. `-NoLocalApi` force ce démarrage manuel.
   Si l'attente s'éternise (plus de 2 min), le splash propose **Forcer en démarrage manuel** : un clic passe en
   démarrage manuel pour ce lancement seulement — rien n'est mémorisé. La croix ✕ en haut à droite du splash arrête
   le lanceur sans rien faire d'autre — rien n'est fermé, Riot et le jeu restent en l'état, pour réessayer plus tard.
   À partir de quatre démarrages du jeu en moins de cinq minutes, Vanguard affiche l'erreur VAN 216 et ferme le
   client, quelle que soit la manière dont il a été fermé. Un redémarrage de Windows est alors nécessaire — le
   splash prévient dès le troisième lancement.
5. Fermer les autres applis compagnon de `config.json`, puis lancer celle nommée par `-Companion`, s'il y en a une.

Texte forcé (`-TextLocale`) : avant l'étape 1, une pose précédente est remise en place (avant tout changement de
langue) ; après l'étape 3 — ou 4, une fois **Jouer** appuyé — les fichiers texte de la langue choisie sont posés.

Le lanceur n'a pas de mémoire : le lancement direct est tenté à chaque fois. S'il échoue régulièrement sur votre
poste, cochez « Démarrage manuel » (section Compatibilité Riot) dans `setup.bat` — le lanceur y passe alors d'emblée.

## Dépannage

- **Le jeu reste dans l'ancienne langue** : le client Riot tournait encore pendant la réécriture.
  Le lanceur le ferme lui-même, mais si un processus est bloqué, le fermer à la main (zone de
  notification → Quitter) et relancer.
- **Rien ne se passe au double-clic** : ouvrir un terminal PowerShell dans le dossier et lancer
  `.\app\launch-lol.ps1 -Locale ja_JP` pour voir l'erreur (fichier de config introuvable, chemin faux…).
- **Caractères bizarres dans le splash ou les dialogues** (`Ã©`, `â€¦`) : un `.ps1` a été réenregistré sans BOM.
  Tous les scripts (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) doivent
  être en **UTF-8 avec BOM** (VS Code : barre d'état → encodage → « Enregistrer avec l'encodage »).
- **Le texte n'est pas dans la langue forcée** : lire les lignes `TEXT` de `launch.log` (dossier des réglages) (hors ligne, patch en
  cours, langue des voix pas encore installée…).
- **L'icône du raccourci n'est pas à jour** : cache d'icônes Windows. Clic droit → Actualiser dans le
  dossier, sinon se déconnecter/reconnecter.
- **« Ne pas exécuter en tant qu'administrateur »** : `setup.bat` a été lancé élevé. Le lancer normalement.
- **« winget indisponible »** : App Installer manque sur ce Windows. L'installer depuis le Microsoft Store,
  ou laisser l'outil ouvrir la page de téléchargement de Blitz dans le navigateur.
- **« désinstalleur … non signé »** : le désinstalleur trouvé dans le registre n'est pas signé par l'éditeur attendu ;
  l'outil ne le lance pas. Désinstaller l'appli depuis « Applications installées » de Windows.
- **L'appli compagnon est toujours là après « Désinstaller »** : le dialogue de l'éditeur a été fermé sans
  confirmer (Overwolf), ou la désinstallation a pris plus de temps que prévu. Rien d'autre n'a été installé ;
  relancer `setup.bat`.
- **Tester sans lancer le jeu** : `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copie.yaml`
  affiche le splash et réécrit la copie, sans fermer ni lancer quoi que ce soit.
  `app\manage-companion-app.ps1 -DryRun` affiche les actions appli compagnon sans les exécuter.

## Confiance

- **Code ouvert.** Tout le code est en clair (PowerShell) dans `app\`, identique à ce dépôt ; `setup.bat` tient en une ligne.
- **Rien ne sort de votre PC.** Ni compte, ni télémétrie, ni serveur. Internet ne sert qu'à télécharger une appli
  compagnon que vous avez cochée, l'installeur officiel de League of Legends si vous le demandez, les fichiers texte du mode texte forcé (CDN officiel de Riot) et à vérifier les
  mises à jour sur GitHub (désactivable).
- **Jamais administrateur.** Le registre Windows est lu, jamais écrit. L'outil n'écrit que ses réglages
  (`%LOCALAPPDATA%\hex-launcher\` ou `data\`), les raccourcis (Bureau, menu Démarrer) et, en mode texte forcé, deux
  fichiers texte du jeu.
- **Rien sans votre clic.** League of Legends n'est installé que si vous cliquez sur son bouton. Une appli compagnon n'est installée ou désinstallée qu'après *Appliquer*, et la liste des
  actions est affichée avant.
- **Le jeu n'est pas modifié**, sauf en mode texte forcé : la langue passe par l'API locale du Riot Client, comme son
  propre réglage.
- **Vérifiable.** L'empreinte SHA-256 de l'installeur et du zip est publiée à chaque release, et la mise à jour
  automatique refuse tout fichier qui ne correspond pas. Seule dépendance binaire : `libzstd.dll` officielle, dont
  l'empreinte est vérifiée avant chargement.

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `setup.bat` | **À double-cliquer** (ex-`install.bat`) : ouvre l'assistant de configuration (une fenêtre : détection, applis compagnon, raccourcis). Version installée : raccourci **Hex Launcher** du menu Démarrer |
| `data/` | Version portable seulement : les réglages (`config.json`, journal, icônes composées), à côté de `setup.bat`. Version installée : `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Démarrage rapide (11 langues) |
| `app/` | Le moteur — rien à y modifier |
| `app/setup.ps1` | L'assistant de configuration (fenêtre unique au thème LoL) |
| `app/locales.json` | Catalogue des langues proposées à l'install (code Riot + libellé affiché) |
| `app/companion-apps.json` | Catalogue des applis compagnon : comment détecter, installer, désinstaller et lancer chacune, et qui signe ses binaires |
| `app/launch-lol.ps1` | Le lanceur : ferme le client Riot, force la langue, relance le jeu (+ l'appli compagnon donnée par `-Companion`) |
| `app/detect-config.ps1` | Appelé par `setup.bat` : détecte Riot et les applis compagnon déjà installées |
| `app/manage-companion-app.ps1` | Appelé par `setup.bat` : choix des applis compagnon, installation des manquantes, désinstallation sur demande |
| `app/create-shortcuts.ps1` | Appelé par `setup.bat` : choix des langues et des compagnons, puis un `.lnk` par combinaison sur le Bureau et/ou dans le menu Démarrer (repli dans le dossier des réglages si un emplacement est inaccessible) |
| `app/remove-shortcuts.ps1` | Appelé par le désinstalleur : retire du Bureau et du menu Démarrer les raccourcis de cette copie |
| `app/lib/app-data.lib.ps1` | Dossier des réglages (installée ou portable), nature de la copie, reprise d'un `config.json` laissé dans `app\` par une version antérieure |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Mises à jour : dernière release GitHub, fenêtre « Mise à jour disponible », téléchargement vérifié par SHA-256 puis installation |
| `app/lib/companion-app.lib.ps1` | Fonctions partagées : catalogue, détection via le registre (lecture seule), commande de désinstallation, vérification de signature Authenticode |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Lecture/écriture des `.ico`, icône d'un binaire lue en mémoire, composition des pastilles compagnon et pays |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Drapeaux dessinés en GDI+ (une seule définition pour les icônes et les pastilles pays) ; Riot Client et `LeagueClient.exe` lus dans les fichiers officiels de Riot |
| `app/lib/riot-game-install.lib.ps1` | Installation de League of Legends : installeur officiel du serveur de votre pays, signature vérifiée avant exécution |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Traductions de l'assistant et de la console : un dictionnaire par langue (`fr.json`, `en.json`, `ja.json`…), mêmes clés partout |
| `app/lib/launch-config.lib.ps1` | Fonctions partagées : lecture/écriture de `config.json`, migration de l'ancien format à une seule appli |
| `app/lib/splash.lib.ps1` | Splash animé partagé (lancement du jeu, installation des applis compagnon) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Texte forcé : pose et restauration des fichiers texte ; lecture de `Game.ok` et `Game.manifest` (lecture seule) et cache ; téléchargement par plages depuis le CDN Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | Décompression zstd (DLL officielle, empreinte vérifiée) et lecture du manifest RMAN du patcher Riot |
| `app/lib/icon-split.lib.ps1` | Icône coupée en diagonale des raccourcis à texte forcé |
| `tests/` | Tests Pester (`Invoke-Pester -Path tests`) |
| `tools/` | Développement uniquement, hors release : `make-release.ps1`, `fetch-libzstd.ps1` (retélécharge `libzstd.dll` depuis la release officielle et vérifie ses empreintes), `make-flag-icons.ps1` (régénère toutes les icônes de `app/ico/` depuis le logo vectoriel), `make-logo-icon.ps1` (régénère l'icône du jeu `logo-badges`), `watch-launch.ps1` (essai réel : lance le jeu et relève les écritures sur les fichiers texte), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (logo HL original, source de vérité) |
| `app/ico/` | Jeux d'icônes, un dossier chacun : `flat/` (défaut : drapeau plat derrière le logo HL) et `classic/` (les anciennes icônes en relief) ; chacun contient l'icône de base + une variante drapeau par langue (`hex-launcher-xx.ico`); les icônes drapeau + pastille composées sur ce poste vont dans le dossier des réglages (`icons\<jeu>\companion\`). `original/` et `original-badges/` ne contiennent qu'un marqueur `icon-source.json` : l'icône officielle du jeu, référencée depuis `LeagueClient.exe` installé — nue, ou avec pastilles pays et compagnon composées sur ce poste ; `logo-badges/` : une icône de base seule (logo HL sans cadre ni drapeau), sur laquelle les pastilles pays et compagnon sont composées sur ce poste ; `logo/` : la même icône que l'installeur, sans pastille |

## Développer

Utiliser le lanceur ne demande rien de plus que Windows 10/11. Contribuer, si :

| Besoin | Outil | Origine |
|---|---|---|
| Exécuter les scripts, interface WinForms, dessin GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | intégrés à Windows |
| Tests | Pester 3.4 | livré avec Windows PowerShell 5.1 |
| Régénérer le jeu d'icônes `flat` (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Régénérer l'icône du jeu `logo-badges` (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Régénérer le logo SVG (`tools/logo/make-logo-svg.py`) | Python 3 avec Pillow et numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Construire l'installeur (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Publier une release (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, authentifié | `scoop install gh` ou https://cli.github.com |
| Changer de version de `libzstd.dll` (`tools/fetch-libzstd.ps1`) | aucun (PowerShell) | release officielle https://github.com/facebook/zstd/releases |

Tout ce qui est dans `tools/` et `tests/` reste hors du zip de release. Les couleurs des drapeaux passent par la palette
réduite et l'atténuation de `app/lib/palette.lib.ps1` ; les pastilles compagnon n'en prennent le voile nuit et/ou la palette réduite que dans les jeux qui le demandent (`badge-style.json`).

## Tests

Pester 3.4 est livré avec Windows PowerShell 5.1 — rien à installer :
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Installeurs, désinstalleurs, réseau et registre sont mockés : les tests ne touchent jamais à la machine.

## Fabriqué avec claude_forge

Ce lanceur a été développé avec [Claude Code](https://claude.com/claude-code) et le skill
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** : un workflow de développement par branche —
brief validé avant la première ligne de code, plan structuré, journal des décisions tenu en temps réel, tests écrits
en même temps que le code. Les fichiers de suivi sont dans `.forge/` : chaque branche y garde son brief, son plan et son
journal, lisibles par n'importe qui.
