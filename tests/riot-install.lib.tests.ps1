<#
.SYNOPSIS
    Tests Pester 3.4 de lib\riot-install.lib.ps1 — Riot Client et LeagueClient.exe lus dans les fichiers officiels de Riot.
#>
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $here '..\app\lib\riot-install.lib.ps1')

# Un RiotClientInstalls.json de test, tel que Riot l'écrit (chemins en barres obliques)
function New-TestInstalls([string]$Content) {
    $path = Join-Path $TestDrive ([Guid]::NewGuid().ToString('N') + '.json')
    Set-Content -Path $path -Value $Content -Encoding UTF8
    return $path
}

Describe 'Find-RiotClientPath' {
    It 'rend rc_live en chemin Windows quand il existe' {
        $RiotInstallsPath = New-TestInstalls '{ "rc_live": "C:/Riot Games/Riot Client/RiotClientServices.exe", "rc_default": "D:/autre/RiotClientServices.exe" }'
        Mock Test-Path { $Path -eq $RiotInstallsPath -or $Path -like 'C:/Riot Games/*' }
        Find-RiotClientPath | Should Be 'C:\Riot Games\Riot Client\RiotClientServices.exe'
    }

    It 'replie sur rc_default quand rc_live manque sur le disque' {
        $RiotInstallsPath = New-TestInstalls '{ "rc_live": "C:/absent/RiotClientServices.exe", "rc_default": "D:/autre/RiotClientServices.exe" }'
        Mock Test-Path { $Path -eq $RiotInstallsPath -or $Path -like 'D:/autre/*' }
        Find-RiotClientPath | Should Be 'D:\autre\RiotClientServices.exe'
    }

    It 'rend le chemin par défaut sans fichier ni candidat valide' {
        $RiotInstallsPath = Join-Path $TestDrive 'absent.json'
        Find-RiotClientPath | Should Be $RiotClientDefault
        $RiotInstallsPath = New-TestInstalls '{ "rc_live": "C:/absent/RiotClientServices.exe" }'
        Find-RiotClientPath | Should Be $RiotClientDefault
    }

    It 'rend le chemin par défaut sur un fichier illisible' {
        $RiotInstallsPath = New-TestInstalls '{ pas du json'
        Find-RiotClientPath | Should Be $RiotClientDefault
    }
}

# Un product_settings.yaml de test, clés indentées ou non comme chez Riot
function New-TestProductSettings([string]$InstallLine) {
    $path = Join-Path $TestDrive ([Guid]::NewGuid().ToString('N') + '.yaml')
    Set-Content -Path $path -Value "patching_policy: `"manual`"`r`n$InstallLine`r`nproduct_install_root: `"C:/Riot Games`"" -Encoding UTF8
    return $path
}

function New-TestGameFolder([string]$Name) {
    $game = New-Item -ItemType Directory -Path (Join-Path $TestDrive $Name) -Force
    Set-Content -Path (Join-Path $game.FullName 'LeagueClient.exe') -Value 'x'
    return $game.FullName
}

Describe 'Find-LeagueClientPath' {
    # Jamais la vraie installation de la machine de test
    $ProductSettings     = Join-Path $TestDrive 'absent.yaml'
    $LeagueFolderDefault = Join-Path $TestDrive 'emplacement-habituel-absent'

    It 'lit product_settings.yaml quand associated_client est vide' {
        $game = New-TestGameFolder 'Jeu yaml'
        $RiotInstallsPath = New-TestInstalls '{ "associated_client": {} }'
        $ProductSettings  = New-TestProductSettings "product_install_full_path: `"$($game -replace '\\', '/')`""
        Find-LeagueClientPath | Should Be (Join-Path $game 'LeagueClient.exe')
    }

    It 'préfère associated_client à product_settings.yaml' {
        $declared = New-TestGameFolder 'Jeu declare'
        $RiotInstallsPath = New-TestInstalls "{ `"associated_client`": { `"$($declared -replace '\\', '/')/`": `"x`" } }"
        $ProductSettings  = New-TestProductSettings "product_install_full_path: `"$(New-TestGameFolder 'Jeu yaml')`""
        Find-LeagueClientPath | Should Be (Join-Path $declared 'LeagueClient.exe')
    }

    It 'replie sur l''emplacement habituel sans aucun fichier de Riot' {
        $RiotInstallsPath    = Join-Path $TestDrive 'absent.json'
        $LeagueFolderDefault = New-TestGameFolder 'Jeu habituel'
        Find-LeagueClientPath | Should Be (Join-Path $LeagueFolderDefault 'LeagueClient.exe')
    }

    It 'ignore un yaml sans dossier de jeu ou qui mène à un lecteur absent' {
        $RiotInstallsPath = New-TestInstalls '{ "associated_client": {} }'
        $ProductSettings  = New-TestProductSettings 'should_repair: false'
        Find-LeagueClientPath | Should BeNullOrEmpty
        $ProductSettings  = New-TestProductSettings 'product_install_full_path: "Q:/Riot Games/League of Legends"'
        Find-LeagueClientPath | Should BeNullOrEmpty
    }

    It 'trouve LeagueClient.exe dans le dossier de jeu déclaré par associated_client' {
        $game = New-Item -ItemType Directory -Path (Join-Path $TestDrive 'League of Legends') -Force
        Set-Content -Path (Join-Path $game.FullName 'LeagueClient.exe') -Value 'x'
        $declared = $game.FullName -replace '\\', '/'
        $RiotInstallsPath = New-TestInstalls "{ `"associated_client`": { `"$declared/`": `"C:/Riot Games/Riot Client/RiotClientServices.exe`" } }"
        Find-LeagueClientPath | Should Be (Join-Path $game.FullName 'LeagueClient.exe')
    }

    It 'ignore un dossier déclaré qui ne contient plus le binaire' {
        $RiotInstallsPath = New-TestInstalls "{ `"associated_client`": { `"$(($TestDrive -replace '\\', '/'))/disparu/`": `"x`" } }"
        Find-LeagueClientPath | Should BeNullOrEmpty
    }

    It 'rend null sans fichier, sans associated_client ou sans dossier' {
        $RiotInstallsPath = Join-Path $TestDrive 'absent.json'
        Find-LeagueClientPath | Should BeNullOrEmpty
        $RiotInstallsPath = New-TestInstalls '{ "rc_live": "C:/Riot Games/Riot Client/RiotClientServices.exe" }'
        Find-LeagueClientPath | Should BeNullOrEmpty
        $RiotInstallsPath = New-TestInstalls '{ "associated_client": { } }'
        Find-LeagueClientPath | Should BeNullOrEmpty
    }
}
