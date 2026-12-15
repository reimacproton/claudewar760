# YurOTS Cleanup Guide

This document describes the manual cleanup steps needed after the automated reorganization.

## Files to Remove (Duplicates and Artifacts)

### Duplicate Icons
The following `otserv.ico` files are duplicates - keep one:
```
devcpp/otserv.ico
devcpp/obj/otserv.ico
devcpp/obj/msvc/otserv.ico
```

The new `src/resources/yur_ots.ico` is the replacement.

### Duplicate Guilds XML Files
The following guilds.xml files have different content:
```
data/guilds.xml                              (keep this one - most complete)
data/Kopie von guilds.xml                     (remove - older version)
data/Kopie (2) von guilds.xml                 (remove - intermediate version)
data/Kopie (3) von guilds.xml                 (remove - newer version)
```

### Backup Files to Remove
Remove all `Kopie von *` files:
- `devcpp/obj/Kopie von game.cpp`
- `devcpp/obj/Kopie von otserv.cpp`
- `devcpp/obj/Kopie von player.h`
- `data/spells/runes/Kopie von dragonlord_firebomb.lua`
- `data/npc/scripts/Kopie von loot.lua`
- `data/actions/scripts/Kopie von fluids.lua`

### Data File Duplicates
Remove duplicate player files:
- `data/players/Kopie von Carchii.xml` (keep `data/players/Carchii.xml`)
- `data/players/Kopie von Naraku.xml` (keep `data/players/Naraku.xml`)
- `data/player ordner/Kopie von players/Kopie von Carchii.xml`
- `data/player ordner/Kopie von players/Kopie von Naraku.xml`
- `data/player ordner/players standart/Kopie von Carchii.xml`
- `data/player ordner/players standart/Kopie von Naraku.xml`
- `data/Kopie von players/Kopie von Carchii.xml`
- `data/Kopie von players/Kopie von Naraku.xml`
- `data/Kopie (2) von players/Kopie von Carchii.xml`
- `data/Kopie (2) von players/Kopie von Naraku.xml`
- `data/players/Kopie von Paladin2.xml`

### Build Artifacts to Remove
- `YurOTS.exe` (in root and devcpp/)
- `devcpp/obj/*.o` (all object files)
- `devcpp/otserv.layout` (Dev-C++ layout)
- `zlib1.dll`, `libxml2.dll`, `iconv.dll`, `msvcp80.dll`, `msvcr80.dll` (move to lib/)
- `dbghelp.dll` (debugger helper, not required for runtime)

### Move These DLLs to lib/
```
iconv.dll     → lib/iconv.dll
dbghelp.dll   → lib/dbghelp.dll (optional)
zlib1.dll     → lib/zlib1.dll
libxml2.dll   → lib/libxml2.dll
msvcp80.dll   → lib/msvcp80.dll
msvcr80.dll   → lib/msvcr80.dll
lua5.dll      → lib/lua5.dll
lualib5.dll   → lib/lualib5.dll
```

### Move Perl Scripts (Already Done)
Perl scripts have been copied to `tools/`. You may remove `perl/` directory after verification.

## Automated Cleanup Script

Run this bash script (Linux/macOS) or PowerShell equivalent:

```bash
#!/bin/bash
# cleanup.sh - YurOTS cleanup script

cd /path/to/YurOTS

# Remove duplicate ico files
rm -f devcpp/obj/otserv.ico devcpp/obj/msvc/otserv.ico

# Remove backup files
find . -name "Kopie*" -type f -delete

# Remove build artifacts
rm -f YurOTS.exe devcpp/YurOTS.exe
find . -name "*.o" -type f -delete
rm -f devcpp/otserv.layout devcpp/otserv.map

# Move DLLs to lib/
mkdir -p lib
mv zlib1.dll libxml2.dll iconv.dll msvcp80.dll msvcr80.dll dbghelp.dll lib/

# Remove object files in obj directory
rm -f devcpp/obj/*.o devcpp/obj/msvc/*.o 2>/dev/null
```

## Verification

After cleanup, verify the project structure:
```bash
# Count source files
find src -name "*.cpp" | wc -l  # Should be ~60
find src -name "*.h" | wc -l    # Should be ~60

# Verify no duplicates
find . -name "Kopie*" -type f | wc -l  # Should be 0
```