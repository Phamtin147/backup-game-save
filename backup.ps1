param(
    [switch]$Push,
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

function Sync-Save {
    param([string]$Src, [string]$RelDst, [string[]]$ExcludeDirs = @())
    if (-not (Test-Path $Src)) {
        Write-Host "[SKIP] Not found: $Src"
        return
    }
    $dst = Join-Path $root $RelDst
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    $args = @($Src, $dst, '/E', '/COPY:DAT', '/DCOPY:T', '/R:2', '/W:1', '/NFL', '/NDL', '/NJH', '/NJS', '/NP')
    if ($ExcludeDirs.Count -gt 0) { $args += '/XD'; $args += $ExcludeDirs }
    & robocopy @args | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Backup failed ($LASTEXITCODE): $Src -> $dst" }
    $cnt = (Get-ChildItem -Path $dst -Recurse -File).Count
    Write-Host "[OK] $RelDst ($cnt files)"
}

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

$tfdDst = Join-Path $root 'Online_Games_Configs\The_First_Descendant_Config\Windows'
New-Item -ItemType Directory -Force -Path $tfdDst | Out-Null
foreach ($f in @('GameUserSettings.ini','Engine.ini')) {
    $fp = "$la\M1\Saved\Config\Windows\$f"
    if (Test-Path $fp) { Copy-Item $fp (Join-Path $tfdDst $f) -Force }
}
Sync-Save "$u\AppData\LocalLow\Gryphline\Endfield\ClientData" 'Online_Games_Configs\Endfield_ClientData'
Sync-Save "$steamUser\730" 'Steam_Userdata_Configs\730_CS2'

if ($Push) {
    Push-Location $root
    try {
        git add -A
        $status = git status --porcelain
        if ($status) {
            $ts = Get-Date -Format 'yyyy-MM-dd HH:mm'
            git commit -m "backup: update game saves ($ts)"
            git push origin main
        } else {
            Write-Host "[INFO] No changes to commit."
        }
    } finally {
        Pop-Location
    }
}
