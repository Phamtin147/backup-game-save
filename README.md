# Game Save Backup

Full standalone backup of PC game saves and non-sensitive game configurations for Windows.

Last updated: `2026-11-28`

## Included Games

| Game | Backup Path | Windows Target Path | Notes |
| :--- | :--- | :--- | :--- |
| **FINAL FANTASY VII REBIRTH** | `FINAL_FANTASY_VII_REBIRTH/` | `%USERPROFILE%\Documents\My Games\FINAL FANTASY VII REBIRTH` & `%APPDATA%\FLT` | Includes 23 save slots (`ff7rebirth000`–`022.sav`), `common`/`device`, `GameUserSettings.ini`, and FLT `steam_id.txt` (`76561198091442705`). |
| **Stellar Blade** | `Stellar_Blade/` | `%LOCALAPPDATA%\SB\Saved` & `%APPDATA%\GSE Saves` | Matches GSE SteamID `76561197960285355`. |
| **NieR: Automata** | `NieR_Automata/` | `%USERPROFILE%\Documents\My Games\NieR_Automata`, `My Mods`, `C:\Users\Public\Documents\Steam\CODEX\524220`, `%APPDATA%\PlatinumGames` | Includes save slots, CODEX remote saves, and SpecialK assets/configs. |
| **DmC: Devil May Cry** | `DmC_Devil_May_Cry/` | `C:\Users\Public\Documents\Steam\RUNE\220440` & `%USERPROFILE%\Documents\My Games\UnrealEngine3\DevilGame` | Includes RUNE saves and input configs. |
| **Darksiders Genesis** | `Darksiders_Genesis/` | `%LOCALAPPDATA%\THQ Nordic\Darksiders Genesis` | SteamID `76561198303119517`. |
| **Metro 2033** | `Metro_2033/` | `%USERPROFILE%\Documents\4A Games`, `%LOCALAPPDATA%\4A Games`, `<Steam>\userdata\342853789\43110` | Chapter saves and `user.cfg`. |
| **Crystar** | `Crystar/` | `<Steam>\userdata\342853789\981750` | Steam userdata saves (`CRYSTAR*.dat`). |
| **The Vagrant** | `The_Vagrant/` | `%LOCALAPPDATA%\TheVagrant` | `SaveSlot0.sav` and configs. |
| **Stela** | `Stela/` | `%LOCALAPPDATA%\Stela` | `SaveGame.sav`, `PersistentData.sav`, `InputSettings.sav`. |
| **Tower Hunter: Erza's Trial** | `Tower_Hunter_Erzas_Trial/` | `%USERPROFILE%\AppData\LocalLow\IceSitruuna` | `PlayerPrefs` save files. |
| **Bloody Spell** | `Bloody_Spell/` | `<BloodySpellDir>\SavesDir` | Portable save folder inside game install directory. |
| **The First Descendant (Config)** | `Online_Games_Configs/The_First_Descendant_Config/` | `%LOCALAPPDATA%\M1\Saved\Config\Windows` | `GameUserSettings.ini` and `Engine.ini` only (character progress is server-side). |
| **Arknights: Endfield (Config)** | `Online_Games_Configs/Endfield_ClientData/` | `%USERPROFILE%\AppData\LocalLow\Gryphline\Endfield\ClientData` | Local client preferences only (no login tokens). |
| **Counter-Strike 2 (Config)** | `Steam_Userdata_Configs/730_CS2/` | `<Steam>\userdata\342853789\730` | User convars and keybinds. |

## Restore Saves on Windows

```powershell
git clone https://github.com/Phamtin147/backup-game-save.git
cd backup-game-save
powershell -ExecutionPolicy Bypass -File .\restore.ps1
```

Restore a single game (example: FF7 Rebirth):

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1 -Game FF7RB
```

## Update & Push Backup

Copy the latest local saves from Windows into this repo and push to GitHub:

```powershell
powershell -ExecutionPolicy Bypass -File .\backup.ps1 -Push
```
