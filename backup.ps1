param(
    [switch]$Push,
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

function Sync-Save {
    param([string]$Src, [string]$RelDst, [string[]]$ExcludeDirs = @())
    if (-not (Test-Path -LiteralPath $Src)) {
        Write-Host "[SKIP] Not found: $Src"
        return
    }
    $dst = Join-Path $root $RelDst
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    $rcArgs = @($Src, $dst, '/E', '/COPY:DAT', '/DCOPY:T', '/R:2', '/W:1', '/NFL', '/NDL', '/NJH', '/NJS', '/NP')
    if ($ExcludeDirs.Count -gt 0) { $rcArgs += '/XD'; $rcArgs += $ExcludeDirs }
    & robocopy @rcArgs | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Backup failed ($LASTEXITCODE): $Src -> $dst" }
    # Clear read-only attribute inside repo so future syncs never fail
    Get-ChildItem -LiteralPath $dst -Recurse -File | Where-Object { $_.IsReadOnly } | ForEach-Object { $_.IsReadOnly = $false }
    $cnt = (Get-ChildItem -LiteralPath $dst -Recurse -File).Count
    Write-Host "[OK] $RelDst ($cnt files)"
}

function Sync-SelectedFiles {
    param([string]$SrcDir, [string]$RelDst, [string[]]$Files)
    if (-not (Test-Path -LiteralPath $SrcDir)) {
        Write-Host "[SKIP] Not found: $SrcDir"
        return
    }
    $dst = Join-Path $root $RelDst
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    $copied = 0
    foreach ($f in $Files) {
        $fp = Join-Path $SrcDir $f
        if (Test-Path -LiteralPath $fp) {
            $tp = Join-Path $dst $f
            if (Test-Path -LiteralPath $tp) {
                $item = Get-Item -LiteralPath $tp
                if ($item.IsReadOnly) { $item.IsReadOnly = $false }
            }
            Copy-Item -LiteralPath $fp -Destination $tp -Force
            $dstItem = Get-Item -LiteralPath $tp
            if ($dstItem.IsReadOnly) { $dstItem.IsReadOnly = $false }
            $copied++
        }
    }
    Write-Host "[OK] $RelDst ($copied files)"
}

# --- Core RPG / Action Games ---
Sync-Save "$u\Documents\My Games\FINAL FANTASY VII REBIRTH\Steam\76561198091442705" 'FINAL_FANTASY_VII_REBIRTH\Documents_My_Games_FF7RB\Steam\76561198091442705'
Sync-Save "$u\Documents\My Games\FINAL FANTASY VII REBIRTH\Saved\Config\WindowsNoEditor" 'FINAL_FANTASY_VII_REBIRTH\Documents_My_Games_FF7RB\Saved\Config\WindowsNoEditor'
Sync-Save "$ad\FLT" 'FINAL_FANTASY_VII_REBIRTH\AppData_Roaming_FLT'
Sync-Save "$la\SB\Saved" 'Stellar_Blade\AppData_Local_SB_Saved' -ExcludeDirs @('CrashReportClient','Crashes','Logs')
Sync-Save "$ad\GSE Saves" 'Stellar_Blade\AppData_Roaming_GSE_Saves'
Sync-Save "$u\Documents\My Games\NieR_Automata" 'NieR_Automata\Documents_My_Games_NieR_Automata'
Sync-Save "$u\Documents\My Games\NieR_Automata_backup" 'NieR_Automata\Documents_My_Games_NieR_Automata_backup'
Sync-Save "$u\Documents\My Mods" 'NieR_Automata\Documents_My_Mods'
Sync-Save 'C:\Users\Public\Documents\Steam\CODEX\524220' 'NieR_Automata\Public_Documents_Steam_CODEX_524220'
Sync-Save "$ad\PlatinumGames" 'NieR_Automata\AppData_Roaming_PlatinumGames'
Sync-Save 'C:\Users\Public\Documents\Steam\RUNE\220440' 'DmC_Devil_May_Cry\Public_Documents_Steam_RUNE_220440'
Sync-Save "$u\Documents\My Games\UnrealEngine3\DevilGame" 'DmC_Devil_May_Cry\Documents_My_Games_UnrealEngine3_DevilGame' -ExcludeDirs @('Logs')
Sync-Save "$la\THQ Nordic\Darksiders Genesis" 'Darksiders_Genesis\AppData_Local_THQ_Nordic_Darksiders_Genesis' -ExcludeDirs @('CrashReportClient','Crashes','Logs')
Sync-Save "$u\Documents\4A Games" 'Metro_2033\Documents_4A_Games'
Sync-Save "$la\4A Games" 'Metro_2033\AppData_Local_4A_Games'
Sync-Save "$steamUser\43110" 'Metro_2033\Steam_userdata_43110'
Sync-Save "$steamUser\981750" 'Crystar\Steam_userdata_981750'
Sync-Save "$la\TheVagrant" 'The_Vagrant\AppData_Local_TheVagrant' -ExcludeDirs @('CrashReportClient','Crashes','Logs')
Sync-Save "$la\Stela" 'Stela\AppData_Local_Stela' -ExcludeDirs @('CrashReportClient','Crashes','Logs')
Sync-Save "$u\AppData\LocalLow\IceSitruuna" 'Tower_Hunter_Erzas_Trial\AppData_LocalLow_IceSitruuna'
Sync-Save $BloodySpellPath 'Bloody_Spell\SavesDir'

# --- CODE VEIN 1 (Deluxe Edition / WinAnvil RUNE) ---
Sync-Save 'C:\Users\Public\Documents\MicrosoftStore\RUNE\CODE VEIN [736F444D]' 'Code_Vein_1\Public_Documents_MicrosoftStore_RUNE_CODE_VEIN'
Sync-SelectedFiles $CodeVein1ConfigPath 'Code_Vein_1\GameDir_Config_WinAnvil' @('Engine.ini','GameUserSettings.ini')

# --- CODE VEIN II ---
Sync-Save "$la\CodeVein2\Saved\SaveGames" 'Code_Vein_2\AppData_Local_CodeVein2_SaveGames'
Sync-SelectedFiles "$la\CodeVein2\Saved\Config\Windows" 'Code_Vein_2\AppData_Local_CodeVein2_Config_Windows' @('Engine.ini','GameUserSettings.ini')
Sync-Save 'C:\Users\Public\Documents\Steam\RUNE\2362060' 'Code_Vein_2\Public_Documents_Steam_RUNE_2362060'

# --- Bloodborne PC (bbport-windows) ---
Sync-Save (Join-Path $BloodborneDir 'user\savedata') 'Bloodborne_PC\bbport_user_savedata'
Sync-SelectedFiles $BloodborneDir 'Bloodborne_PC\bbport_configs' @('bbport.ini','input.ini','mods.json')

# --- Tales of Arise ---
Sync-Save "$la\BANDAI NAMCO Entertainment\Tales of Arise\Saved\SaveGames" 'Tales_of_Arise\AppData_Local_Tales_of_Arise_SaveGames'
Sync-Save "$la\BANDAI NAMCO Entertainment\Tales of Arise\Config\WindowsNoEditor" 'Tales_of_Arise\AppData_Local_Tales_of_Arise_Config'
Sync-Save 'C:\Users\Public\Documents\Steam\RUNE\740130' 'Tales_of_Arise\Public_Documents_Steam_RUNE_740130'

# --- Online Game Configs & Steam Userdata ---
Sync-SelectedFiles "$la\M1\Saved\Config\Windows" 'Online_Games_Configs\The_First_Descendant_Config\Windows' @('GameUserSettings.ini','Engine.ini')
Sync-Save "$u\AppData\LocalLow\Gryphline\Endfield\ClientData" 'Online_Games_Configs\Endfield_ClientData'
Sync-Save "$steamUser\730" 'Steam_Userdata_Configs\730_CS2'

if ($Push) {
    Push-Location $root
    try {
        $prevEap = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        git add -A
        $status = git status --porcelain
        if ($status) {
            $ts = Get-Date -Format 'yyyy-MM-dd HH:mm'
            git commit -m "backup: update game saves ($ts)"
            if ($LASTEXITCODE -ne 0) { throw "git commit failed ($LASTEXITCODE)" }
            git push origin main
            if ($LASTEXITCODE -ne 0) { throw "git push failed ($LASTEXITCODE)" }
            Write-Host "[PUSHED] origin/main updated."
        } else {
            Write-Host "[INFO] No changes to commit."
        }
        $ErrorActionPreference = $prevEap
    } finally {
        Pop-Location
    }
}
