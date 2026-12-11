# Game Save Backup

Full standalone backup of PC game saves and non-sensitive game configurations for Windows.

Last updated: `2026-12-11`

## Included Games

| Game | Backup Path | Windows Target Path | Notes |
| :--- | :--- | :--- | :--- |
| **CODE VEIN (Deluxe Edition)** | `Code_Vein_1/` | `C:\Users\Public\Documents\MicrosoftStore\RUNE\CODE VEIN [736F444D]` & `<GameDir>\CodeVein\Saved\Config\WinAnvil` | WinAnvil RUNE saves (`CommonData_Slot0v008`, `GameData_Slot0v011`) and tuned `Engine.ini` / `GameUserSettings.ini`. |
| **CODE VEIN II** | `Code_Vein_2/` | `%LOCALAPPDATA%\CodeVein2\Saved\SaveGames`, `Saved\Config\Windows`, `C:\Users\Public\Documents\Steam\RUNE\2362060` | Includes `MainGame_000_0.sav`, `System.sav`, FSR3 Frame Gen `Engine.ini` (auto Read-Only on restore), and RUNE achievements. |
| **Bloodborne PC (bbport-windows)** | `Bloodborne_PC/` | `<bbport-windows>\user\savedata` & `<bbport-windows>` configs | PS4 CUSA00207 save slots (`userdata0000`–`0010`, backups), `bbport.ini`, `input.ini`, and `mods.json`. |
| **Tales of Arise** | `Tales_of_Arise/` | `%LOCALAPPDATA%\BANDAI NAMCO Entertainment\Tales of Arise` & `C:\Users\Public\Documents\Steam\RUNE\740130` | Includes `SystemSaveData.sav`, `WindowsNoEditor` configs, and RUNE files. |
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

Restore a single game (examples: `CodeVein1`, `CodeVein2`, `Bloodborne`, `TalesOfArise`, `FF7RB`):

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1 -Game CodeVein2
```

## Update & Push Backup

Copy the latest local saves from Windows into this repo and push to GitHub:

```powershell
powershell -ExecutionPolicy Bypass -File .\backup.ps1 -Push
```
