param(
    [string]$Game = 'ALL',
    [string]$SteamUserId = '342853789',
    [string]$BloodySpellPath = 'G:\SteamLibrary\steamapps\common\BloodySpell\SavesDir',
    [string]$CodeVein1ConfigPath = 'G:\Games\code vein\CODE VEIN Deluxe Edition\CodeVein\Saved\Config\WinAnvil',
    [string]$BloodborneDir = 'G:\Games\bb-pc-viet-hoa\Bloodborne-Windows\bbport-windows'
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
    @{ Group='CodeVein1';    Src='Code_Vein_1\Public_Documents_MicrosoftStore_RUNE_CODE_VEIN'; Dst='C:\Users\Public\Documents\MicrosoftStore\RUNE\CODE VEIN [736F444D]' },
    @{ Group='CodeVein1';    Src='Code_Vein_1\GameDir_Config_WinAnvil'; Dst=$CodeVein1ConfigPath },
    @{ Group='CodeVein2';    Src='Code_Vein_2\AppData_Local_CodeVein2_SaveGames'; Dst="$la\CodeVein2\Saved\SaveGames" },
    @{ Group='CodeVein2';    Src='Code_Vein_2\AppData_Local_CodeVein2_Config_Windows'; Dst="$la\CodeVein2\Saved\Config\Windows" },
    @{ Group='CodeVein2';    Src='Code_Vein_2\Public_Documents_Steam_RUNE_2362060'; Dst='C:\Users\Public\Documents\Steam\RUNE\2362060' },
    @{ Group='Bloodborne';   Src='Bloodborne_PC\bbport_user_savedata'; Dst=(Join-Path $BloodborneDir 'user\savedata') },
    @{ Group='Bloodborne';   Src='Bloodborne_PC\bbport_configs'; Dst=$BloodborneDir },
    @{ Group='TalesOfArise'; Src='Tales_of_Arise\AppData_Local_Tales_of_Arise_SaveGames'; Dst="$la\BANDAI NAMCO Entertainment\Tales of Arise\Saved\SaveGames" },
    @{ Group='TalesOfArise'; Src='Tales_of_Arise\AppData_Local_Tales_of_Arise_Config'; Dst="$la\BANDAI NAMCO Entertainment\Tales of Arise\Config\WindowsNoEditor" },
    @{ Group='TalesOfArise'; Src='Tales_of_Arise\Public_Documents_Steam_RUNE_740130'; Dst='C:\Users\Public\Documents\Steam\RUNE\740130' },
    @{ Group='TFD';          Src='Online_Games_Configs\The_First_Descendant_Config\Windows'; Dst="$la\M1\Saved\Config\Windows" },
    @{ Group='Endfield';     Src='Online_Games_Configs\Endfield_ClientData'; Dst="$u\AppData\LocalLow\Gryphline\Endfield\ClientData" },
    @{ Group='CS2';          Src='Steam_Userdata_Configs\730_CS2'; Dst="$steamUser\730" }
)

foreach ($j in $jobs) {
    if ($Game -ne 'ALL' -and $j.Group -ne $Game) { continue }
    $srcPath = Join-Path $root $j.Src
    if (-not (Test-Path -LiteralPath $srcPath)) {
        Write-Host "[SKIP] Missing in repo: $($j.Src)"
        continue
    }
    if (Test-Path -LiteralPath $j.Dst) {
        $bakDst = Join-Path $preBak ($j.Src -replace '[\\/:]', '_')
        New-Item -ItemType Directory -Force -Path $bakDst | Out-Null
        & robocopy $j.Dst $bakDst /E /COPY:DAT /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
        # Clear read-only on target Engine.ini before overwrite if applicable
        $roIni = Join-Path $j.Dst 'Engine.ini'
        if (Test-Path -LiteralPath $roIni) {
            $item = Get-Item -LiteralPath $roIni
            if ($item.IsReadOnly) { $item.IsReadOnly = $false }
        }
    }
    New-Item -ItemType Directory -Force -Path $j.Dst | Out-Null
    & robocopy $srcPath $j.Dst /E /COPY:DAT /DCOPY:T /R:2 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Restore failed ($LASTEXITCODE): $($j.Src) -> $($j.Dst)" }
    # Re-lock Code Vein II Engine.ini (FSR3 Frame Gen) as Read-Only so game won't wipe it
    if ($j.Group -eq 'CodeVein2' -and $j.Src -match 'Config_Windows') {
        $cv2Ini = Join-Path $j.Dst 'Engine.ini'
        if (Test-Path -LiteralPath $cv2Ini) {
            Set-ItemProperty -LiteralPath $cv2Ini -Name IsReadOnly -Value $true
        }
    }
    $cnt = (Get-ChildItem -LiteralPath $srcPath -Recurse -File).Count
    Write-Host "[OK] $($j.Group) ($cnt files) -> $($j.Dst)"
}

Write-Host "`nDone. Pre-restore safety backup (if any files existed): $preBak"
