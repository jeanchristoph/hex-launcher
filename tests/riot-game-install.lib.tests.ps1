<#
.SYNOPSIS
    Tests Pester 3.4 de lib\riot-game-install.lib.ps1 — téléchargement, signature et lancement sont mockés :
    aucun installeur n'est téléchargé ni exécuté.
#>
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $here '..\app\manage-companion-app.ps1')
. (Join-Path $here '..\app\lib\riot-game-install.lib.ps1')

Describe 'Get-LeagueInstallerUrl' {
    It 'prend le serveur du pays de Windows' {
        Get-LeagueInstallerUrl 'JP' | Should Be 'https://lol.secure.dyn.riotcdn.net/channels/public/x/installer/current/live.jp.exe'
        Get-LeagueServer 'PL' | Should Be 'eune'
        Get-LeagueServer 'MX' | Should Be 'la1'
    }

    It 'replie sur EUW pour la France, un pays inconnu ou vide' {
        foreach ($country in 'FR', 'ZZ', '') { Get-LeagueServer $country | Should Be 'euw' }
    }

    It 'ne range aucun pays sur deux serveurs' {
        $countries = @($LeagueServerCountries.Values | ForEach-Object { $_ })
        @($countries | Select-Object -Unique).Count | Should Be $countries.Count
    }
}

Describe 'Start-LeagueInstall' {
    $script:folder = Join-Path $TestDrive 'telechargement'
    Mock New-CompanionDownloadPath { New-Item -ItemType Directory -Path $script:folder -Force | Out-Null; Join-Path $script:folder 'riot.exe' }
    Mock Invoke-CompanionDownload {}
    Mock Test-CompanionBinaryTrusted { $true }
    Mock Start-Process { [pscustomobject]@{ HasExited = $false } }

    It 'lance l''installeur signé par Riot Games et garde son dossier' {
        $outcome = Start-LeagueInstall 'FR'
        $outcome.Kind | Should Be 'launched'
        $outcome.Folder | Should Be $script:folder
        Test-Path $script:folder | Should Be $true
        Assert-MockCalled Invoke-CompanionDownload -Scope It -Exactly 1 -ParameterFilter { $Url -like '*/live.euw.exe' }
        Assert-MockCalled Test-CompanionBinaryTrusted -Scope It -Exactly 1 -ParameterFilter { $Signer.organization -ceq 'Riot Games, Inc.' -and $Signer.country -ceq 'US' }
        Assert-MockCalled Start-Process -Scope It -Exactly 1 -ParameterFilter { $FilePath -like '*riot.exe' }
    }

    It 'rend cancelled quand l''autorisation de Windows est refusée' {
        Mock Start-Process { throw 'annulé par l''utilisateur' }
        (Start-LeagueInstall 'FR').Kind | Should Be 'cancelled'
        Test-Path $script:folder | Should Be $false
    }

    It 'n''exécute jamais un installeur à la signature refusée et l''efface' {
        Mock Start-Process {}
        Mock Test-CompanionBinaryTrusted { $false }
        (Start-LeagueInstall 'FR').Kind | Should Be 'untrusted'
        Assert-MockCalled Start-Process -Scope It -Exactly 0
        Test-Path $script:folder | Should Be $false
    }

    It 'ouvre la page officielle quand le téléchargement échoue' {
        Mock Start-Process {}
        Mock Invoke-CompanionDownload { throw 'réseau coupé' }
        (Start-LeagueInstall 'FR').Kind | Should Be 'browser'
        Assert-MockCalled Start-Process -Scope It -Exactly 1 -ParameterFilter { $FilePath -eq $LeagueDownloadPageUrl }
    }
}
