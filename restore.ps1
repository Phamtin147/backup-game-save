param(
    [string]$Game = 'ALL',
    [string]$SteamUserId = '342853789',
    [string]$BloodySpellPath = 'G:\SteamLibrary\steamapps\common\BloodySpell\SavesDir'
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$u = $env:USERPROFILE
$la = $env:LOCALAPPDATA
$ad = $env:APPDATA

$steamPath = (Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
if (-not $steamPath) { $steamPath = 'C:\Program Files (x86)\Steam' }
$steamPath = $steamPath -replace '/', '\'
$steamUser = Join-Path $steamPath "userdata\$SteamUserId"

$stamp = Get-Date -Format 'yyyy-MM-dd_HHmmss'
$preBak = Join-Path $la "_PreRestore_Backup_$stamp"

$jobs = @(
    @{ Group='FF7RB';        Src='FINAL_FANTASY_VII_REBIRTH\AppData_Roaming_FLT'; Dst="$ad\FLT" },
    @{ Group='FF7RB';        Src='FINAL_FANTASY_VII_REBIRTH\Documents_My_Games_FF7RB\Steam'; Dst="$u\Documents\My Games\FINAL FANTASY VII REBIRTH\Steam" },
    @{ Group='FF7RB';        Src='FINAL_FANTASY_VII_REBIRTH\Documents_My_Games_FF7RB\Saved\Config\WindowsNoEditor'; Dst="$u\Documents\My Games\FINAL FANTASY VII REBIRTH\Saved\Config\WindowsNoEditor" },
    @{ Group='StellarBlade'; Src='Stellar_Blade\AppData_Local_SB_Saved'; Dst="$la\SB\Saved" },
    @{ Group='StellarBlade'; Src='Stellar_Blade\AppData_Roaming_GSE_Saves'; Dst="$ad\GSE Saves" },
    @{ Group='NieR';         Src='NieR_Automata\Documents_My_Games_NieR_Automata'; Dst="$u\Documents\My Games\NieR_Automata" },
    @{ Group='NieR';         Src='NieR_Automata\Documents_My_Games_NieR_Automata_backup'; Dst="$u\Documents\My Games\NieR_Automata_backup" },
    @{ Group='NieR';         Src='NieR_Automata\Documents_My_Mods'; Dst="$u\Documents\My Mods" },
    @{ Group='NieR';         Src='NieR_Automata\Public_Documents_Steam_CODEX_524220'; Dst='C:\Users\Public\Documents\Steam\CODEX\524220' },
    @{ Group='NieR';         Src='NieR_Automata\AppData_Roaming_PlatinumGames'; Dst="$ad\PlatinumGames" },
    @{ Group='DmC';          Src='DmC_Devil_May_Cry\Public_Documents_Steam_RUNE_220440'; Dst='C:\Users\Public\Documents\Steam\RUNE\220440' },
    @{ Group='DmC';          Src='DmC_Devil_May_Cry\Documents_My_Games_UnrealEngine3_DevilGame'; Dst="$u\Documents\My Games\UnrealEngine3\DevilGame" },
    @{ Group='Darksiders';   Src='Darksiders_Genesis\AppData_Local_THQ_Nordic_Darksiders_Genesis'; Dst="$la\THQ Nordic\Darksiders Genesis" },
    @{ Group='Metro2033';    Src='Metro_2033\Documents_4A_Games'; Dst="$u\Documents\4A Games" },
    @{ Group='Metro2033';    Src='Metro_2033\AppData_Local_4A_Games'; Dst="$la\4A Games" },
    @{ Group='Metro2033';    Src='Metro_2033\Steam_userdata_43110'; Dst="$steamUser\43110" },
    @{ Group='Crystar';      Src='Crystar\Steam_userdata_981750'; Dst="$steamUser\981750" },
    @{ Group='TheVagrant';   Src='The_Vagrant\AppData_Local_TheVagrant'; Dst="$la\TheVagrant" },
    @{ Group='Stela';        Src='Stela\AppData_Local_Stela'; Dst="$la\Stela" },
    @{ Group='TowerHunter';  Src='Tower_Hunter_Erzas_Trial\AppData_LocalLow_IceSitruuna'; Dst="$u\AppData\LocalLow\IceSitruuna" },
    @{ Group='BloodySpell';  Src='Bloody_Spell\SavesDir'; Dst=$BloodySpellPath },
    @{ Group='TFD';          Src='Online_Games_Configs\The_First_Descendant_Config\Windows'; Dst="$la\M1\Saved\Config\Windows" },
    @{ Group='Endfield';     Src='Online_Games_Configs\Endfield_ClientData'; Dst="$u\AppData\LocalLow\Gryphline\Endfield\ClientData" },
    @{ Group='CS2';          Src='Steam_Userdata_Configs\730_CS2'; Dst="$steamUser\730" }
)

foreach ($j in $jobs) {
    if ($Game -ne 'ALL' -and $j.Group -ne $Game) { continue }
    $srcPath = Join-Path $root $j.Src
    if (-not (Test-Path $srcPath)) {
        Write-Host "[SKIP] Missing in repo: $($j.Src)"
        continue
    }
    if (Test-Path $j.Dst) {
        $bakDst = Join-Path $preBak ($j.Src -replace '[\\/:]', '_')
        New-Item -ItemType Directory -Force -Path $bakDst | Out-Null
        & robocopy $j.Dst $bakDst /E /COPY:DAT /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    }
    New-Item -ItemType Directory -Force -Path $j.Dst | Out-Null
    & robocopy $srcPath $j.Dst /E /COPY:DAT /DCOPY:T /R:2 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Restore failed ($LASTEXITCODE): $($j.Src) -> $($j.Dst)" }
    $cnt = (Get-ChildItem -Path $srcPath -Recurse -File).Count
    Write-Host "[OK] $($j.Group) ($cnt files) -> $($j.Dst)"
}

Write-Host "`nDone. Pre-restore safety backup (if any files existed): $preBak"
