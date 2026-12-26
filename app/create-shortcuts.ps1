<#
.SYNOPSIS
    Crée les raccourcis « League of Legends XX » sur le Bureau et dans le menu Démarrer — un par langue × appli compagnon choisies — avec les chemins de CETTE machine.

.DESCRIPTION
    Les .lnk contiennent des chemins absolus : après une copie du dossier sur un autre poste
    (ou un déplacement), il faut les régénérer.

    Les langues viennent de locales.json, les applis compagnon de la liste companionApps de config.json
    (remplie par detect-config.ps1 et manage-companion-app.ps1). Sans -Locales, une boîte de dialogue à
    cases à cocher permet de choisir langues et compagnons. Un raccourci est créé par combinaison :
    « League of Legends JP - Blitz » ; sans compagnon coché : « League of Legends JP ». Avec -TextLocale fr_FR, la
    langue cochée reste celle des voix et le texte en jeu est forcé : « League of Legends JP-FR - Blitz ».
    Les raccourcis obsolètes (combinaisons décochées) sont retirés de la destination, pour qu'elle
    reflète toujours le dernier choix.

    Emplacements : Bureau (-Destination) et dossier « Hex Launcher » du menu Démarrer de l'utilisateur
    (-StartMenuDestination), selon shortcutLocations de config.json (cases de l'assistant, les deux par défaut).
    Un emplacement non retenu perd les raccourcis de ce lanceur ; le dossier du menu Démarrer est retiré s'il est vide.

    Un raccourci avec compagnon reçoit l'icône drapeau surmontée de la pastille du compagnon (couleur + lettre
    déclarées dans companion-apps.json), composée dans icons\<jeu>\companion\ à chaque exécution. Sans pastille ou en
    cas d'échec de composition, le raccourci garde l'icône drapeau seule.

    Jeux externes (ico\<jeu>\icon-source.json) : l'icône officielle du jeu, référencée depuis LeagueClient.exe installé
    (jamais copiée dans le projet) — nue (« original »), ou surmontée de la pastille pays puis de la pastille compagnon,
    composées dans icons\<jeu>\companion\ (« original-badges »). Binaire introuvable → icônes du jeu par défaut.

    L'assistant (setup.ps1) pose en plus « Hex Launcher », un raccourci vers setup.bat avec l'icône
    engrenage ico\hex-launcher-setup.ico (repli sur l'icône de base du jeu) : toujours recréé, jamais retiré.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1 -Locales ja_JP,ko_KR
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1 -Locales ja_JP -Companions blitz,opgg
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1 -Locales ja_JP,ko_KR -TextLocale fr_FR
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1 -Destination "D:\Jeux"
    powershell -NoProfile -ExecutionPolicy Bypass -File create-shortcuts.ps1 -Language ja
#>
param(
    # Codes de langue à installer (ex. ja_JP,fr_FR). Absent → boîte de dialogue.
    [string[]]$Locales,

    # Identifiants des applis compagnon (ex. blitz,opgg) parmi companionApps de config.json. Vide → sans compagnon.
    [string[]]$Companions,

    # Texte forcé (ex. fr_FR) pour toutes les langues : chaque raccourci garde la voix de sa langue. Vide → aucun.
    [ValidatePattern('^([a-z]{2}_[A-Z]{2})?$')]
    [string]$TextLocale = '',

    # Dossier où créer les raccourcis (défaut : Bureau de l'utilisateur courant)
    [string]$Destination = [Environment]::GetFolderPath('Desktop'),

    # Dossier du menu Démarrer (défaut : Programs\Hex Launcher de l'utilisateur courant — jamais All Users ni Démarrage)
    [string]$StartMenuDestination = (Join-Path ([Environment]::GetFolderPath('Programs')) 'Hex Launcher'),

    # Jeu d'icônes : nom d'un sous-dossier de ico\ (défaut : iconSet de config.json, sinon le jeu par défaut). Mémorisé dans config.json.
    [string]$IconSet,

    # Langue des messages et de la boîte de dialogue : code de $SupportedUiLanguages, ex. fr (défaut : langue de Windows, sinon anglais)
    [string]$Language
)

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
. (Join-Path $PSScriptRoot 'lib\i18n.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\launch-config.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\companion-app.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\icon-badge.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\icon-set.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\riot-install.lib.ps1')
. (Join-Path $PSScriptRoot 'lib\app-data.lib.ps1')

$folder      = $PSScriptRoot
$launcher    = Join-Path $folder 'launch-lol.ps1'
$setupBatch  = Join-Path (Split-Path $folder -Parent) 'setup.bat'
$configPath  = Get-AppDataFilePath $folder 'config.json'
$localesPath = Join-Path $folder 'locales.json'
$powershell  = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
$icoRoot     = Join-Path $folder 'ico'
$setupIcon   = Join-Path $icoRoot 'hex-launcher-setup.ico'   # engrenage du raccourci vers setup.bat, commun à tous les jeux
$catalogPath = Join-Path $folder 'companion-apps.json'
$CompanionBadges     = $null   # pastilles par identifiant, lues du catalogue à la première demande
$LeagueClientPath    = $null   # LeagueClient.exe installé, cherché à la première demande ('' = introuvable, déjà signalé)
$ActiveIconSet       = $null   # jeu d'icônes courant et son dossier icons\<jeu>\companion, posés par Set-ActiveIconSet (ci-dessous, après les fonctions)
$companionIconFolder = $null
$shell       = New-Object -ComObject WScript.Shell

# ---------------------------------------------------------------- Catalogue

function Read-LocaleCatalog([string]$Path) {
    if (-not (Test-Path $Path)) { throw (Get-Text 'shortcuts.localesMissing' $Path) }
    return Read-JsonCatalog $Path
}

# Langue proposée quand celle du launcher n'est pas au catalogue
$FallbackLocaleCode = 'fr_FR'

# Langue du catalogue qui correspond à une langue d'interface : « en-GB » exacte, sinon même langue
# (« en » → en_US, première du catalogue), sinon le repli
function Find-LocaleCodeForLanguage([object[]]$Catalog, [string]$Language) {
    $exact    = $Language -replace '-', '_'
    $language = ($Language -split '-')[0]
    $matching = @($Catalog | Where-Object { $_.code -eq $exact }) + @($Catalog | Where-Object { $language -and $_.code -like "$($language)_*" })
    if ($matching.Count -gt 0) { return [string]$matching[0].code }
    return $FallbackLocaleCode
}

# « / » est interdit dans un nom de fichier, et WScript.Shell convertit les noms en ANSI (un « ⁄ » U+2044 y redevient
# « / ») : séparateur ASCII, choix de l'utilisateur le 2026-09-27
$ForcedTextNameSeparator = '-'

# ja_JP → "League of Legends JP" ; texte forcé fr_FR → "League of Legends JP-FR" ; + Blitz → "… - Blitz"
function Get-ShortcutName($Combination) {
    $name = "League of Legends $(Get-LocaleCountry $Combination.Code)"
    if ($Combination.TextCode) { $name += $ForcedTextNameSeparator + (Get-LocaleCountry $Combination.TextCode) }
    if ($Combination.Companion) { $name += " - $($Combination.Companion.name)" }
    return $name
}

function Get-LocaleCountry([string]$Code) {
    return $Code.Split('_')[1]
}

# ---------------------------------------------------------------- Jeu d'icônes

function Get-ActiveIconSet { return $script:ActiveIconSet }

# Change le jeu courant ; nom inconnu ou vide → jeu par défaut (Resolve-IconSet avertit)
function Set-ActiveIconSet([string]$Name) {
    $script:ActiveIconSet       = Resolve-IconSet $icoRoot $Name
    $script:companionIconFolder = Get-CompanionIconFolder $folder (Get-IconSetFolderOrDefault $script:ActiveIconSet $icoRoot).Name
    return $script:ActiveIconSet
}


# ja_JP → hex-launcher-jp.ico (même convention que tools\make-flag-icons.ps1)
function Get-FlagIconFileName([string]$Code) {
    return "hex-launcher-$($Code.Split('_')[1].ToLower()).ico"
}

# ja_JP → ico\<jeu>\hex-launcher-jp.ico dans le jeu courant
function Get-FlagIconPath([string]$Code) {
    return Join-Path (Get-IconSetFolder (Get-ActiveIconSet)) (Get-FlagIconFileName $Code)
}

# Dossier d'un jeu ; sans aucun jeu, celui du jeu par défaut (chemin attendu, même absent)
function Get-IconSetFolder($Set) {
    return (Get-IconSetFolderOrDefault $Set $icoRoot).Path
}

# Fichier demandé dans le jeu courant, sinon sa base, sinon le fichier puis la base du jeu par défaut :
# l'installation aboutit toujours
function Resolve-IconSetFile([string]$FileName) {
    $folders  = @((Get-IconSetFolder (Get-ActiveIconSet)), (Get-IconSetFolder (Get-DefaultIconSet @(Get-IconSets $icoRoot))))
    $candidates = @(foreach ($dir in $folders) { (Join-Path $dir $FileName); (Join-Path $dir $IconSetBaseIcon) })
    foreach ($candidate in $candidates) { if (Test-Path $candidate) { return $candidate } }
    return $candidates[-1]
}

# Drapeau de la langue, avec la même échelle de repli
function Resolve-IconPath([string]$Code) {
    return Resolve-IconSetFile (Get-FlagIconFileName $Code)
}

# Engrenage commun à tous les jeux ; s'il manque, l'icône de base du jeu courant prend le relais
function Resolve-SetupIconPath {
    if (Test-Path $setupIcon) { return $setupIcon }
    return Resolve-IconSetFile $IconSetBaseIcon
}

Set-ActiveIconSet $IconSet | Out-Null

# ---------------------------------------------------------------- Icône compagnon (drapeau + pastille)

# Pastilles du catalogue indexées par identifiant ; catalogue illisible → aucune pastille, icônes drapeau seules
function Read-CompanionBadges([string]$Path) {
    $badges = @{}
    try {
        foreach ($app in Read-CompanionCatalog $Path) {
            $badge = Get-CompanionBadge $app
            if ($badge) { $badges[$app.id] = $badge }
        }
    } catch {
        Write-Warning (Get-Text 'shortcuts.badgesUnavailable' $_.Exception.Message)
    }
    return $badges
}

function Get-CompanionBadges {
    if ($null -eq $script:CompanionBadges) { $script:CompanionBadges = Read-CompanionBadges $catalogPath }
    return $script:CompanionBadges
}

# ja_JP + blitz → hex-launcher-jp-blitz : préfixe commun à toutes les variantes de couleur de cette combinaison
function Get-CompanionIconStem([string]$Code, $Companion) {
    return "hex-launcher-$($Code.Split('_')[1].ToLower())-$($Companion.id)"
}

# ja_JP + blitz → icons\<jeu>\companion\hex-launcher-jp-blitz-3f9a12c4.ico : l'empreinte du rendu dans le nom change le chemin
# dès que la pastille change, sinon Explorer garde l'ancienne image dans son cache d'icônes
function Get-CompanionIconPath([string]$Code, $Companion, $Badge) {
    return Join-Path $companionIconFolder "$(Get-CompanionIconStem $Code $Companion)-$(Get-BadgeSignature $Badge (Get-ActiveBadgeStyle)).ico"
}

# Style des pastilles du jeu courant (badge-style.json du jeu)
function Get-ActiveBadgeStyle {
    return Get-IconSetBadgeStyle (Get-ActiveIconSet)
}

# Retire les variantes d'une autre empreinte de la même tige : motif exact <tige>-<8 hex>.ico, car « hex-launcher-jp-* »
# engloberait les icônes de « hex-launcher-jp-blitz »
function Remove-StaleIconVariants([string]$Stem, [string]$Keep) {
    $pattern = "^$([regex]::Escape($Stem))-[0-9a-f]{8}\.ico$"
    $stale = Get-ChildItem -Path $companionIconFolder -Filter "$Stem-*.ico" -File -ErrorAction SilentlyContinue |
             Where-Object { $_.Name -match $pattern -and $_.FullName -ne $Keep }
    foreach ($file in $stale) { Remove-Item -Path $file.FullName -Force -ErrorAction SilentlyContinue }
}

# Retire les variantes d'une autre couleur de la même combinaison
function Remove-StaleCompanionIcons([string]$Code, $Companion, [string]$Keep) {
    Remove-StaleIconVariants (Get-CompanionIconStem $Code $Companion) $Keep
}

# Drapeau + pastille, recomposée à chaque exécution pour suivre le catalogue ; sans pastille ou sur échec → drapeau seul
function Resolve-CompanionIconPath([string]$Code, $Companion) {
    $flagIcon = Resolve-IconPath $Code
    $badge = (Get-CompanionBadges)[$Companion.id]
    if (-not $badge) { return $flagIcon }
    try {
        New-Item -ItemType Directory -Path $companionIconFolder -Force | Out-Null
        $target = Get-CompanionIconPath $Code $Companion $badge
        Remove-StaleCompanionIcons $Code $Companion $target
        return Add-CompanionBadge $flagIcon $badge $target (Get-ActiveBadgeStyle)
    } catch {
        Write-Warning (Get-Text 'shortcuts.iconNotComposed' $Companion.name, $_.Exception.Message)
        return $flagIcon
    }
}

# Icône d'un jeu de fichiers .ico : drapeau + pastille avec compagnon, drapeau seul sans ; texte forcé → deux drapeaux
# coupés en diagonale
function Resolve-FileIconPath($Combination) {
    if ($Combination.TextCode) { return Resolve-SplitIconPath $Combination }
    if ($Combination.Companion) { return Resolve-CompanionIconPath $Combination.Code $Combination.Companion }
    return Resolve-IconPath $Combination.Code
}

# Jeu externe → icône installée de League of Legends, nue ou surmontée des pastilles ; jeu de fichiers → ses .ico
function Resolve-ShortcutIconPath($Combination) {
    $source = Get-IconSetSource (Get-ActiveIconSet)
    if ($source) { return Resolve-ExternalIconPath $Combination $source }
    return Resolve-FileIconPath $Combination
}

# ---------------------------------------------------------------- Icône officielle (jeux externes)

# LeagueClient.exe déclaré par Riot, cherché une fois par exécution ; introuvable → un seul avertissement, chaîne vide
function Get-LeagueClientPath {
    if ($null -eq $script:LeagueClientPath) {
        $found = Find-LeagueClientPath
        if (-not $found) { Write-Warning (Get-Text 'shortcuts.leagueClientMissing'); $found = '' }
        $script:LeagueClientPath = $found
    }
    return $script:LeagueClientPath
}

# Binaire introuvable → icônes du jeu par défaut, l'installation aboutit toujours ; « original » référence l'icône
# du binaire telle quelle (IconLocation = <exe>,0) ; « original-badges » compose les pastilles dessus ; un jeu
# « set-base » (logo-badges) les compose sur sa propre icône de base
function Resolve-ExternalIconPath($Combination, $Source) {
    if ($Source.Source -eq $IconSourceSetBase) { return Resolve-SetBaseIconPath $Combination $Source }
    $exe = Get-LeagueClientPath
    if (-not $exe) { return Resolve-FileIconPath $Combination }
    if (-not $Source.Badges) { return $exe }
    return Resolve-StackedIconPath $Combination ([pscustomobject]@{ Path = $exe; IsExecutable = $true })
}

# Icône de base du jeu courant, sans drapeau ; absente → échelle de repli des jeux de fichiers
function Resolve-SetBaseIconPath($Combination, $Source) {
    $base = Get-IconSetFilePath (Get-ActiveIconSet) $IconSetBaseIcon
    if (-not (Test-Path $base)) { return Resolve-FileIconPath $Combination }
    if (-not $Source.Badges) { return $base }
    return Resolve-StackedIconPath $Combination ([pscustomobject]@{ Path = $base; IsExecutable = $false })
}

# ja_JP → hex-launcher-jp ; + texte fr_FR → hex-launcher-jp-fr ; + blitz → hex-launcher-jp-fr-blitz : tige des
# variantes d'une combinaison
function Get-CombinationIconStem($Combination) {
    $stem = "hex-launcher-$((Get-LocaleCountry $Combination.Code).ToLower())"
    if ($Combination.TextCode) { $stem += "-$((Get-LocaleCountry $Combination.TextCode).ToLower())" }
    if ($Combination.Companion) { $stem += "-$($Combination.Companion.id)" }
    return $stem
}

# Langues portées par la pastille pays : celle des voix, puis celle du texte forcé s'il y en a un
function Get-CombinationCountryCodes($Combination) {
    if ($Combination.TextCode) { return @($Combination.Code, $Combination.TextCode) }
    return @($Combination.Code)
}

# icons\<jeu>\companion\hex-launcher-jp-blitz-<empreinte>.ico : l'empreinte (pays, dessin du drapeau, pastille, style)
# change le chemin dès que le rendu change, pour contourner le cache d'icônes d'Explorer
function Get-StackedIconPath($Combination, $Badge) {
    return Join-Path $companionIconFolder "$(Get-CombinationIconStem $Combination)-$(Get-StackedBadgeSignature (Get-CombinationCountryCodes $Combination) $Badge (Get-ActiveBadgeStyle)).ico"
}

# Pastille du compagnon de la combinaison, $null sans compagnon ou sans pastille au catalogue
function Get-CombinationBadge($Combination) {
    if (-not $Combination.Companion) { return $null }
    return (Get-CompanionBadges)[$Combination.Companion.id]
}

# Icône de fond + pastille pays + pastille compagnon éventuelle, recomposée à chaque exécution ; échec → icône nue.
# $Background = { Path, IsExecutable } : LeagueClient.exe (lu en mémoire) ou l'icône de base d'un jeu « set-base »
function Resolve-StackedIconPath($Combination, $Background) {
    $badge = Get-CombinationBadge $Combination
    try {
        New-Item -ItemType Directory -Path $companionIconFolder -Force | Out-Null
        $target = Get-StackedIconPath $Combination $badge
        Remove-StaleIconVariants (Get-CombinationIconStem $Combination) $target
        $codes = Get-CombinationCountryCodes $Combination
        if ($Background.IsExecutable) { return Add-StackedBadgesToExecutableIcon $Background.Path $codes $badge $target (Get-ActiveBadgeStyle) }
        return Add-StackedBadgesToIco $Background.Path $codes $badge $target (Get-ActiveBadgeStyle)
    } catch {
        Write-Warning (Get-Text 'shortcuts.iconNotStacked' $Combination.Name, $_.Exception.Message)
        return $Background.Path
    }
}

# ---------------------------------------------------------------- Icône coupée (texte forcé, jeux de fichiers)

# icons\<jeu>\companion\hex-launcher-jp-fr[-blitz]-<empreinte>.ico : l'empreinte suit le trait et la pastille compagnon
function Get-SplitIconPath($Combination, $Badge) {
    $companion = if ($Badge) { Get-BadgeSignature $Badge (Get-ActiveBadgeStyle) } else { 'none' }
    $signature = ConvertTo-RenderSignature "$($Combination.Code)|$($Combination.TextCode)|$companion|$(Get-DiagonalSplitKey)"
    return Join-Path $companionIconFolder "$(Get-CombinationIconStem $Combination)-$signature.ico"
}

# Les deux icônes de base du jeu courant (fond bleu, fond vert), qui gardent logo et cadre au-dessus du trait ;
# $null si l'une manque : trait par-dessus tout
function Get-SplitForegroundSources {
    $folder = Get-IconSetFolder (Get-ActiveIconSet)
    $paths = @((Join-Path $folder $IconSetBaseIcon), (Join-Path $folder $IconSetGreenBaseIcon))
    foreach ($path in $paths) { if (-not (Test-Path $path)) { return $null } }
    return $paths
}

# Drapeau des voix en haut à gauche, drapeau du texte en bas à droite, pastille compagnon par-dessus ; recomposée à
# chaque exécution. Échec → icône de la langue des voix, comme un raccourci normal : l'installation aboutit toujours
function Resolve-SplitIconPath($Combination) {
    $badge = Get-CombinationBadge $Combination
    try {
        New-Item -ItemType Directory -Path $companionIconFolder -Force | Out-Null
        $target = Get-SplitIconPath $Combination $badge
        Remove-StaleIconVariants (Get-CombinationIconStem $Combination) $target
        Merge-DiagonalSplitIco ([pscustomobject]@{ Upper = (Resolve-IconPath $Combination.Code); Lower = (Resolve-IconPath $Combination.TextCode)
                                                   Destination = $target; Foreground = (Get-SplitForegroundSources) }) | Out-Null
        if ($badge) { Add-CompanionBadge $target $badge $target (Get-ActiveBadgeStyle) | Out-Null }
        return $target
    } catch {
        Write-Warning (Get-Text 'shortcuts.iconNotSplit' $Combination.Name, $_.Exception.Message)
        return Resolve-FileIconPath (New-ShortcutCombination $Combination.Code $Combination.Companion)
    }
}

# Une combinaison = une langue (celle des voix) et, optionnellement, une appli compagnon et une langue de texte forcé.
# Un texte forcé dans la langue des voix n'en est pas un : le raccourci reste normal.
function New-ShortcutCombination([string]$Code, $Companion, [string]$TextCode = '') {
    $combination = [pscustomobject]@{ Code = $Code; TextCode = (Get-ForcedTextCode $Code $TextCode); Companion = $Companion; Name = '' }
    $combination.Name = Get-ShortcutName $combination
    return $combination
}

function Get-ForcedTextCode([string]$Code, [string]$TextCode) {
    if ($TextCode -eq $Code) { return '' }
    return $TextCode
}

# $TextCode : langue du texte forcé appliquée à toutes les langues cochées (vide = aucun texte forcé). Chaque langue
# garde son raccourci normal ; le texte forcé en ajoute un second, JP-FR (demande utilisateur du 2026-09-27)
function Get-ShortcutCombinations([string[]]$Codes, [object[]]$CompanionApps, [string]$TextCode = '') {
    $combinations = foreach ($code in $Codes) {
        if ($CompanionApps.Count -eq 0) { New-LanguageCombinations $code $null $TextCode }
        foreach ($companion in $CompanionApps) { New-LanguageCombinations $code $companion $TextCode }
    }
    return @($combinations | Where-Object { $null -ne $_ })
}

# Le raccourci normal d'une langue, puis son raccourci à texte forcé s'il y a lieu
function New-LanguageCombinations([string]$Code, $Companion, [string]$TextCode) {
    New-ShortcutCombination $Code $Companion
    if (Get-ForcedTextCode $Code $TextCode) { New-ShortcutCombination $Code $Companion $TextCode }
}

# ---------------------------------------------------------------- Raccourcis existants

# Raccourcis de la destination qui pointent sur notre lanceur, avec la langue et le compagnon lus dans leurs arguments
function Get-ExistingLaunchShortcuts([string]$Directory) {
    if (-not (Test-Path $Directory)) { return @() }
    $found = foreach ($file in Get-ChildItem -Path $Directory -Filter 'League of Legends*.lnk' -File -ErrorAction SilentlyContinue) {
        $shortcut = $shell.CreateShortcut($file.FullName)
        if ($shortcut.Arguments -notmatch [regex]::Escape($launcher)) { continue }
        $code      = if ($shortcut.Arguments -match '-Locale\s+([a-z]{2}_[A-Z]{2})') { $Matches[1] } else { '' }
        $companion = if ($shortcut.Arguments -match '-Companion\s+(\S+)') { $Matches[1] } else { '' }
        $textCode  = if ($shortcut.Arguments -match '-TextLocale\s+([a-z]{2}_[A-Z]{2})') { $Matches[1] } else { '' }
        [pscustomobject]@{ Path = $file.FullName; Code = $code; CompanionId = $companion; TextCode = $textCode }
    }
    return @($found | Where-Object { $null -ne $_ })
}

# ---------------------------------------------------------------- Dialogue de choix

# Pré-coche les langues déjà installées dans la destination ; sinon celles marquées "default" et celle du launcher
function Get-PreselectedCodes([object[]]$Catalog, [object[]]$Existing, [string]$Language) {
    $installed = @($Catalog | Where-Object { $code = $_.code; $Existing | Where-Object { $_.Code -eq $code } } | ForEach-Object { $_.code })
    if ($installed.Count -gt 0) { return $installed }
    $languageCode = Find-LocaleCodeForLanguage $Catalog $Language
    return @($Catalog | Where-Object { $_.default -or $_.code -eq $languageCode } | ForEach-Object { $_.code })
}

# Pré-coche les compagnons déjà présents dans des raccourcis ; sinon toutes les applis de config.json
function Get-PreselectedShortcutCompanionIds([object[]]$CompanionApps, [object[]]$Existing) {
    $used = @($CompanionApps | Where-Object { $id = $_.id; $Existing | Where-Object { $_.CompanionId -eq $id } } | ForEach-Object { $_.id })
    if ($used.Count -gt 0 -or $Existing.Count -gt 0) { return $used }
    return @($CompanionApps | ForEach-Object { $_.id })
}

function New-PickerList([string]$Title, [int]$Top, [int]$Height, [object[]]$Items, [string[]]$Labels, [string[]]$Preselected) {
    $label          = New-Object System.Windows.Forms.Label
    $label.Text     = $Title
    $label.Location = New-Object System.Drawing.Point(12, $Top)
    $label.Size     = New-Object System.Drawing.Size(360, 22)

    $list              = New-Object System.Windows.Forms.CheckedListBox
    $list.Location     = New-Object System.Drawing.Point(12, ($Top + 24))
    $list.Size         = New-Object System.Drawing.Size(360, $Height)
    $list.CheckOnClick = $true
    for ($i = 0; $i -lt $Items.Count; $i++) {
        $index = $list.Items.Add($Labels[$i])
        $list.SetItemChecked($index, ($Preselected -contains $Items[$i]))
    }
    return @{ Label = $label; List = $list }
}

function New-PickerButton([string]$Text, [int]$Left, [int]$Top, [string]$DialogResult) {
    $button              = New-Object System.Windows.Forms.Button
    $button.Text         = $Text
    $button.Location     = New-Object System.Drawing.Point($Left, $Top)
    $button.Size         = New-Object System.Drawing.Size(90, 30)
    $button.DialogResult = $DialogResult
    return $button
}

# Retourne @{ Codes = [langues cochées]; CompanionIds = [compagnons cochés] } ou $null si annulé
function Show-ShortcutPicker([object[]]$Catalog, [string[]]$PreselectedCodes, [object[]]$CompanionApps, [string[]]$PreselectedCompanionIds) {
    $companionRows = [Math]::Max(1, $CompanionApps.Count)
    $listsTop      = 76   # sous l'aide, sur trois lignes
    $companionsTop = $listsTop + 24 + 300 + 12
    $buttonsTop    = $companionsTop + 24 + 24 * $companionRows + 20

    $form                 = New-Object System.Windows.Forms.Form
    $form.Text            = Get-Text 'shortcuts.pickerTitle'
    $form.Size            = New-Object System.Drawing.Size(400, ($buttonsTop + 80))
    $form.StartPosition   = 'CenterScreen'
    $form.FormBorderStyle = 'FixedDialog'
    $form.MaximizeBox     = $false
    $form.MinimizeBox     = $false
    $form.Font            = New-Object System.Drawing.Font('Segoe UI', 10)

    $hint          = New-Object System.Windows.Forms.Label
    $hint.Text     = Get-Text 'shortcuts.pickerHint'
    $hint.Location = New-Object System.Drawing.Point(12, 12)
    $hint.Size     = New-Object System.Drawing.Size(360, 60)

    $locales    = New-PickerList (Get-Text 'shortcuts.languages') $listsTop 300 @($Catalog | ForEach-Object { $_.code }) @($Catalog | ForEach-Object { "$($_.code)   $($_.label)" }) $PreselectedCodes
    $companions = New-PickerList (Get-Text 'shortcuts.pickerCompanions') $companionsTop (24 * $companionRows) @($CompanionApps | ForEach-Object { $_.id }) @($CompanionApps | ForEach-Object { $_.name }) $PreselectedCompanionIds
    $ok     = New-PickerButton (Get-Text 'shortcuts.button.install') 180 $buttonsTop 'OK'
    $cancel = New-PickerButton (Get-Text 'common.cancel')            282 $buttonsTop 'Cancel'

    $form.Controls.AddRange(@($hint, $locales.Label, $locales.List, $companions.Label, $companions.List, $ok, $cancel))
    $form.AcceptButton = $ok
    $form.CancelButton = $cancel

    if ($form.ShowDialog() -ne 'OK') { return $null }
    return @{
        Codes        = @($locales.List.CheckedIndices    | ForEach-Object { $Catalog[$_].code })
        CompanionIds = @($companions.List.CheckedIndices | ForEach-Object { $CompanionApps[$_].id })
    }
}

# ---------------------------------------------------------------- Vérification config

# Signale les chemins de config.json absents de cette machine — sans bloquer, le lanceur
# ignore lui-même une appli compagnon introuvable
function Test-LaunchConfig($Config) {
    if (-not (Test-Path $Config.riotClientPath)) {
        Write-Warning (Get-Text 'shortcuts.riotClientMissing' $Config.riotClientPath)
    }
    if (-not (Test-Path $Config.productSettingsPath)) {
        Write-Warning (Get-Text 'shortcuts.productSettingsMissing' $Config.productSettingsPath)
    }
    foreach ($app in @($Config.companionApps)) {
        if (-not (Test-Path $app.path)) {
            Write-Warning (Get-Text 'shortcuts.companionMissing' $app.name, $app.path)
        }
    }
}

# ---------------------------------------------------------------- Raccourcis

# Jeu retenu pour cette exécution : -IconSet si donné, sinon celui de config.json, sinon le défaut ; le choix est
# mémorisé dans config.json quand il change, pour les prochaines exécutions (setup.bat, mode script)
function Select-IconSetForConfig($Config, [string]$ConfigPath, [string]$RequestedName) {
    $name = if ($RequestedName) { $RequestedName } else { Get-LaunchIconSetName $Config }
    $set  = Set-ActiveIconSet $name
    if ($set -and (Get-LaunchIconSetName $Config) -ne $set.Name) {
        Set-LaunchIconSetName $Config $set.Name
        Write-LaunchConfig $Config $ConfigPath
    }
    return $set
}

function Get-LauncherArguments($Combination) {
    $arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$launcher`" -Locale $($Combination.Code)"
    if ($Combination.TextCode) { $arguments += " -TextLocale $($Combination.TextCode)" }
    if ($Combination.Companion) { $arguments += " -Companion $($Combination.Companion.id)" }
    return $arguments
}

function New-LaunchShortcut($Combination, [string]$Directory) {
    $path = [IO.Path]::Combine($Directory, "$($Combination.Name).lnk")
    $shortcut                  = $shell.CreateShortcut($path)
    $shortcut.TargetPath       = $powershell
    $shortcut.Arguments        = Get-LauncherArguments $Combination
    $shortcut.WorkingDirectory = $folder
    $shortcut.IconLocation     = "$(Resolve-ShortcutIconPath $Combination),0"
    $shortcut.WindowStyle      = 7   # Réduite : aucune console visible
    $shortcut.Description      = Get-ShortcutDescription $Combination
    $shortcut.Save()
    return $path
}

# Infobulle du raccourci, dans la langue de l'installation
function Get-ShortcutDescription($Combination) {
    if ($Combination.TextCode) { return Get-ForcedTextShortcutDescription $Combination }
    if ($Combination.Companion) { return Get-Text 'shortcuts.descriptionWithCompanion' $Combination.Code, $Combination.Companion.name }
    return Get-Text 'shortcuts.description' $Combination.Code
}

function Get-ForcedTextShortcutDescription($Combination) {
    if ($Combination.Companion) {
        return Get-Text 'shortcuts.descriptionForcedTextWithCompanion' $Combination.Code, $Combination.TextCode, $Combination.Companion.name
    }
    return Get-Text 'shortcuts.descriptionForcedText' $Combination.Code, $Combination.TextCode
}

# ---------------------------------------------------------------- Emplacements

# Dossier d'un emplacement de $LaunchShortcutLocations (launch-config.lib.ps1)
function Get-ShortcutLocationFolder([string]$Location) {
    if ($Location -eq 'start_menu') { return $StartMenuDestination }
    return $Destination
}

# Raccourcis de notre lanceur dans tous les emplacements, retenus ou non : ils servent à pré-cocher les listes
function Get-AllExistingLaunchShortcuts {
    return @($LaunchShortcutLocations | ForEach-Object { Get-ExistingLaunchShortcuts (Get-ShortcutLocationFolder $_) })
}

function Select-ShortcutsInFolder([object[]]$Shortcuts, [string]$Directory) {
    return @($Shortcuts | Where-Object { (Split-Path $_.Path -Parent) -eq $Directory })
}

# Emplacement voulu en priorité (créé s'il manque : le dossier du menu Démarrer n'existe pas avant le premier
# passage) ; si l'écriture y échoue (dossier protégé, OneDrive verrouillé), repli dans le dossier des données
# (jamais celui du code) pour que l'installation aboutisse quand même. $Create reçoit le dossier.
function New-ShortcutWithFallback([string]$Directory, [scriptblock]$Create) {
    try {
        if (-not (Test-Path -LiteralPath $Directory)) { New-Item -ItemType Directory -Path $Directory -ErrorAction Stop | Out-Null }
        return & $Create $Directory
    } catch {
        $fallback = Get-AppDataFolder $folder
        Write-Warning (Get-Text 'shortcuts.destinationFallback' $Directory, $_.Exception.Message, $fallback)
        return & $Create $fallback
    }
}

function New-LaunchShortcutWithFallback($Combination, [string]$Directory) {
    return New-ShortcutWithFallback $Directory { param([string]$Folder) New-LaunchShortcut $Combination $Folder }
}

# ---------------------------------------------------------------- Raccourci de l'assistant

# Nom fixe quelle que soit la langue : le raccourci se retrouve d'une installation à l'autre
$SetupShortcutName = 'Hex Launcher'

# Vers setup.bat, à la racine du lanceur ; icône engrenage du jeu courant
function New-SetupShortcut([string]$Directory) {
    $path = [IO.Path]::Combine($Directory, "$SetupShortcutName.lnk")
    $shortcut                  = $shell.CreateShortcut($path)
    $shortcut.TargetPath       = $setupBatch
    $shortcut.WorkingDirectory = Split-Path $setupBatch -Parent
    $shortcut.IconLocation     = "$(Resolve-SetupIconPath),0"
    $shortcut.WindowStyle      = 7   # Réduite : setup.bat n'a rien à montrer, la fenêtre de l'assistant suffit
    $shortcut.Description      = Get-Text 'shortcuts.setupDescription'
    $shortcut.Save()
    return $path
}

function New-SetupShortcutWithFallback([string]$Directory) {
    return New-ShortcutWithFallback $Directory { param([string]$Folder) New-SetupShortcut $Folder }
}

# ---------------------------------------------------------------- Retrait (emplacement décoché, désinstallation)

# « Hex Launcher.lnk » du dossier, s'il ouvre le setup.bat de ce lanceur ; $null sinon
function Get-OwnSetupShortcut([string]$Directory) {
    $path = [IO.Path]::Combine($Directory, "$SetupShortcutName.lnk")
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    if ($shell.CreateShortcut($path).TargetPath -ne $setupBatch) { return $null }
    return $path
}

# Chemins de tous les raccourcis de ce lanceur dans le dossier — ceux d'une autre copie (portable à côté d'une
# version installée) n'en font pas partie
function Get-OwnShortcutPaths([string]$Directory) {
    $paths = @(Get-ExistingLaunchShortcuts $Directory | ForEach-Object { $_.Path })
    $setup = Get-OwnSetupShortcut $Directory
    if ($setup) { $paths += $setup }
    return $paths
}

# Un raccourci verrouillé ne bloque jamais le retrait des autres : il est signalé et laissé. Rend les chemins retirés.
function Remove-OwnShortcuts([string]$Directory) {
    $removed = foreach ($path in Get-OwnShortcutPaths $Directory) {
        try { Remove-Item -LiteralPath $path -Force -ErrorAction Stop; $path }
        catch { Write-Warning "Raccourci non retiré : $path ($($_.Exception.Message))" }
    }
    return @($removed)
}

# Dossier du menu Démarrer retiré quand plus rien n'y reste — jamais appelé sur le Bureau
function Remove-EmptyShortcutFolder([string]$Directory) {
    if (-not (Test-Path -LiteralPath $Directory)) { return $false }
    if (@(Get-ChildItem -LiteralPath $Directory -Force).Count -gt 0) { return $false }
    Remove-Item -LiteralPath $Directory -Force
    return $true
}

# Retire les raccourcis de notre lanceur dont la combinaison n'est plus retenue
function Remove-ObsoleteShortcuts([object[]]$Existing, [object[]]$Wanted) {
    $wantedNames = @($Wanted | ForEach-Object { "$($_.Name).lnk" })
    foreach ($shortcut in $Existing) {
        if ($wantedNames -contains (Split-Path $shortcut.Path -Leaf)) { continue }
        Remove-Item -Path $shortcut.Path -Force
        Get-Text 'shortcuts.removed' $shortcut.Path
    }
}

# Lancé via -File, "ja_JP,fr_FR" arrive en une seule chaîne : on découpe nous-mêmes
function Split-ListArgument([string[]]$Values) {
    return @($Values | ForEach-Object { $_ -split '[,;\s]+' } | Where-Object { $_ })
}

# ---------------------------------------------------------------- Main (ignoré quand le script est dot-sourcé par setup.ps1 ou les tests)

if ($MyInvocation.InvocationName -ne '.') {
    Initialize-Translation (Resolve-UiLanguage $Language (Get-UICulture).Name) | Out-Null
    Initialize-AppDataFolder $folder | Out-Null
    $catalog = Read-LocaleCatalog $localesPath
    $config  = Read-LaunchConfig $configPath
    Test-LaunchConfig $config
    Select-IconSetForConfig $config $configPath $IconSet | Out-Null
    $companionApps = @($config.companionApps)
    $existing      = Get-AllExistingLaunchShortcuts

    if (-not $Locales) {
        $choice = Show-ShortcutPicker $catalog (Get-PreselectedCodes $catalog $existing (Get-UiLanguage)) $companionApps (Get-PreselectedShortcutCompanionIds $companionApps $existing)
        if ($null -eq $choice) { Get-Text 'shortcuts.cancelled'; exit 2 }
        $Locales    = $choice.Codes
        $Companions = $choice.CompanionIds
    }

    $Locales    = Split-ListArgument $Locales
    $Companions = Split-ListArgument $Companions

    $unknown = @($Locales | Where-Object { $_ -notin $catalog.code })
    if ($unknown.Count -gt 0) { throw (Get-Text 'shortcuts.unknownLocales' ($unknown -join ', ')) }
    $unknownCompanions = @($Companions | Where-Object { -not (Find-LaunchCompanion $config $_) })
    if ($unknownCompanions.Count -gt 0) { throw (Get-Text 'shortcuts.unknownCompanions' ($unknownCompanions -join ', ')) }
    if ($Locales.Count -eq 0) { Get-Text 'shortcuts.noLanguage'; exit 0 }

    $selectedCompanions = @($Companions | ForEach-Object { Find-LaunchCompanion $config $_ })
    if ($TextLocale -and $TextLocale -notin $catalog.code) { throw (Get-Text 'shortcuts.unknownLocales' $TextLocale) }
    $combinations = Get-ShortcutCombinations $Locales $selectedCompanions $TextLocale
    $locations    = @(Get-LaunchShortcutLocations $config)
    foreach ($location in $LaunchShortcutLocations) {
        $directory = Get-ShortcutLocationFolder $location
        if ($locations -notcontains $location) {
            Remove-OwnShortcuts $directory | ForEach-Object { Get-Text 'shortcuts.removed' $_ }
            continue
        }
        foreach ($combination in $combinations) {
            Get-Text 'shortcuts.created' (New-LaunchShortcutWithFallback $combination $directory)
        }
        Remove-ObsoleteShortcuts (Select-ShortcutsInFolder $existing $directory) $combinations
    }
    Remove-EmptyShortcutFolder $StartMenuDestination | Out-Null
}
