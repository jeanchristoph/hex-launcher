<#
.SYNOPSIS
    Installation de League of Legends : installeur officiel de Riot téléchargé, vérifié, puis lancé.

.DESCRIPTION
    Chargé par dot-sourcing, après manage-companion-app.ps1 (téléchargement et contrôle de signature partagés) :
        . (Join-Path $PSScriptRoot 'lib\riot-game-install.lib.ps1')

    L'installeur (environ 77 Mo) pose le Riot Client ; le jeu lui-même est téléchargé par le Riot Client, une fois
    l'utilisateur connecté à son compte. Le lanceur rend donc la main dès l'installeur lancé, sans attendre sa fin.
#>

$LeagueInstallerBaseUrl  = 'https://lol.secure.dyn.riotcdn.net/channels/public/x/installer/current'
$LeagueDownloadPageUrl   = 'https://www.leagueoflegends.com/download/'
$LeagueInstallerSigner   = [pscustomobject]@{ organization = 'Riot Games, Inc.'; country = 'US' }
$DefaultLeagueServer     = 'euw'

# Serveur de Riot → pays Windows (ISO 3166) qui y jouent ; un pays absent prend $DefaultLeagueServer
$LeagueServerCountries = @{
    eune = @('AL', 'BA', 'BG', 'CY', 'CZ', 'DK', 'EE', 'FI', 'GR', 'HR', 'HU', 'IS', 'LT', 'LV', 'ME', 'MK', 'NO', 'PL', 'RO', 'RS', 'SE', 'SI', 'SK', 'UA')
    na   = @('CA', 'PR', 'US')
    br   = @('BR')
    la1  = @('CO', 'CR', 'DO', 'EC', 'GT', 'HN', 'MX', 'NI', 'PA', 'PE', 'SV', 'VE')
    la2  = @('AR', 'BO', 'CL', 'PY', 'UY')
    tr   = @('TR')
    ru   = @('BY', 'KG', 'KZ', 'RU')
    me1  = @('AE', 'BH', 'EG', 'IQ', 'JO', 'KW', 'LB', 'OM', 'QA', 'SA')
    kr   = @('KR')
    jp   = @('JP')
    oc1  = @('AU', 'NZ')
    tw2  = @('HK', 'MO', 'TW')
    sg2  = @('ID', 'MY', 'SG')
    th2  = @('TH')
    vn2  = @('VN')
    ph2  = @('PH')
}

function Get-LeagueServer([string]$Country) {
    foreach ($server in $LeagueServerCountries.Keys) {
        if ($LeagueServerCountries[$server] -contains $Country) { return $server }
    }
    return $DefaultLeagueServer
}

function Get-LeagueInstallerUrl([string]$Country) {
    return "$LeagueInstallerBaseUrl/live.$(Get-LeagueServer $Country).exe"
}

function New-LeagueInstallOutcome([string]$Kind, [string]$Folder = '', $Process = $null) {
    return [pscustomobject]@{ Kind = $Kind; Folder = $Folder; Process = $Process }
}

function Remove-LeagueInstallerFolder([string]$Folder) {
    if ($Folder) { Remove-Item -LiteralPath $Folder -Recurse -Force -ErrorAction SilentlyContinue }
}

# Téléchargement impossible → page officielle dans le navigateur
function Receive-LeagueInstaller([string]$Url, [string]$Path) {
    try { Invoke-CompanionDownload $Url $Path; return $true }
    catch { Start-Process $LeagueDownloadPageUrl; return $false }
}

# Télécharge, vérifie puis lance l'installeur ; Kind = 'launched', 'browser' (page officielle ouverte), 'untrusted'
# (signature refusée, rien d'exécuté) ou 'cancelled' (demande d'autorisation de Windows refusée)
function Start-LeagueInstall([string]$Country) {
    $path   = New-CompanionDownloadPath 'riot'
    $folder = Split-Path $path -Parent
    $kind   = 'launched'
    if (-not (Receive-LeagueInstaller (Get-LeagueInstallerUrl $Country) $path)) { $kind = 'browser' }
    elseif (-not (Test-CompanionBinaryTrusted $path $LeagueInstallerSigner)) { $kind = 'untrusted' }
    else {
        try { return New-LeagueInstallOutcome $kind $folder (Start-Process -FilePath $path -PassThru) }
        catch { $kind = 'cancelled' }
    }
    Remove-LeagueInstallerFolder $folder
    return New-LeagueInstallOutcome $kind
}
