<#
.SYNOPSIS
    Emplacements déclarés par Riot sur cette machine : Riot Client et dossier de League of Legends, lus dans ses fichiers officiels.

.DESCRIPTION
    Chargé par dot-sourcing (detect-config.ps1, create-shortcuts.ps1) :
        . (Join-Path $PSScriptRoot 'lib\riot-install.lib.ps1')

    %ProgramData%\Riot Games\RiotClientInstalls.json est le fichier officiel de Riot, à jour même après un déplacement
    du jeu : rc_live / rc_default donnent le Riot Client, associated_client associe chaque dossier de jeu installé
    (« C:/Riot Games/League of Legends/ ») à son Riot Client. associated_client peut rester vide alors que le jeu est
    installé (constaté le 2026-12-26) : le dossier est alors lu dans product_settings.yaml (product_install_full_path),
    puis cherché à son emplacement habituel. Lecture seule ; rien n'est mémorisé ici — le chemin du
    Riot Client entre dans config.json par detect-config.ps1, celui de LeagueClient.exe est relu à chaque installation
    de raccourcis (un config.json existant n'est jamais réécrit).
#>

$RiotInstallsPath      = Join-Path $env:ProgramData 'Riot Games\RiotClientInstalls.json'
$ProductSettings       = Join-Path $env:ProgramData 'Riot Games\Metadata\league_of_legends.live\league_of_legends.live.product_settings.yaml'
$RiotClientDefault     = 'C:\Riot Games\Riot Client\RiotClientServices.exe'
$LeagueFolderDefault   = 'C:\Riot Games\League of Legends'
$LeagueClientExeName   = 'LeagueClient.exe'

# Contenu du fichier officiel, $null s'il manque ou ne se lit pas (Riot absent de la machine)
function Read-RiotClientInstalls {
    if (-not (Test-Path $RiotInstallsPath)) { return $null }
    try { return Get-Content -Path $RiotInstallsPath -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json }
    catch { return $null }
}

function ConvertTo-WindowsPath([string]$Path) {
    return ($Path -replace '/', '\')
}

# Riot Client déclaré (rc_live puis rc_default, s'il existe sur le disque), sinon le chemin d'installation par défaut
function Find-RiotClientPath {
    $installs = Read-RiotClientInstalls
    if ($installs) {
        foreach ($key in 'rc_live', 'rc_default') {
            $candidate = $installs.$key
            if ($candidate -and (Test-Path $candidate)) { return ConvertTo-WindowsPath $candidate }
        }
    }
    return $RiotClientDefault
}

# Dossiers de jeu déclarés dans associated_client (clés de l'objet), en chemins Windows
function Get-RiotGameFolders($Installs) {
    if (-not $Installs -or $null -eq $Installs.associated_client) { return @() }
    return @($Installs.associated_client.PSObject.Properties | ForEach-Object { ConvertTo-WindowsPath $_.Name })
}

# Dossier du jeu noté dans product_settings.yaml ; $null sans fichier, sans la clé ou s'il ne se lit pas
function Read-ProductInstallFolder {
    if (-not (Test-Path $ProductSettings)) { return $null }
    try { $yaml = Get-Content -Path $ProductSettings -Raw -Encoding UTF8 -ErrorAction Stop }
    catch { return $null }
    if ($yaml -notmatch '(?m)^\s*product_install_full_path:[ \t]*["'']?([^"''\r\n]+)') { return $null }
    return ConvertTo-WindowsPath $Matches[1].Trim()
}

# Dossiers où chercher le jeu, du plus sûr au plus supposé
function Get-LeagueFolderCandidates {
    return @(@(Get-RiotGameFolders (Read-RiotClientInstalls)) + (Read-ProductInstallFolder) + $LeagueFolderDefault | Where-Object { $_ })
}

# LeagueClient.exe du premier dossier de jeu qui le contient ; $null si League of Legends n'est pas installé
function Find-LeagueClientPath {
    foreach ($folder in Get-LeagueFolderCandidates) {
        $candidate = [IO.Path]::Combine($folder, $LeagueClientExeName)   # Join-Path lève sur un lecteur absent
        if (Test-Path $candidate) { return $candidate }
    }
    return $null
}
