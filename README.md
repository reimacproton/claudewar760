# YurOTS - World War Edition

A modernized Tibia 7.6 server supporting multi-world "World War" gameplay with worlds 1/1 Antica through 7/7 Harmonia.

![C++](https://img.shields.io/badge/C++-20-blue)
![CMake](https://img.shields.io/badge/CMake-3.20%2B-orange)
![License](https://img.shields.io/badge/License-GPL--2.0-red)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux-lightgrey)

## Table of Contents

- [Overview](#overview)
- [Worlds](#worlds)
- [Features](#features)
- [Requirements](#requirements)
- [Building](#building)
- [Configuration](#configuration)
- [Directory Structure](#directory-structure)
- [Migration Guide](#migration-guide)
- [License](#license)

## Overview

YurOTS is a Tibia 7.6 protocol server that runs the "World War" world setup with **7 separate servers** (1/1 Antica through 7/7 Harmonia). It includes various custom extensions and has been modernized with C++20, CMake 3.20+, and vcpkg dependency management.

## Worlds

| World | Name | Type | Max Players | EXP Rate | PvP EXP |
|-------|------|------|-------------|----------|---------|
| 1/1 | **Antica** | PvP-Enforced | 100 | 1.0x | 1.5x |
| 2/2 | **Nova** | PvP | 100 | 1.2x | 1.2x |
| 3/3 | **Secura** | No-PvP | 150 | 1.5x | 1.0x |
| 4/4 | **Amera** | PvP-Enforced | 100 | 2.0x | 2.0x |
| 5/5 | **Calmera** | PvP | 100 | 3.0x | 1.5x |
| 6/6 | **Hiberna** | No-PvP | 150 | 5.0x | 1.0x |
| 7/7 | **Harmonia** | PvP-Enforced | 50 | 1.0x | 2.5x |

Players select their world by typing the world number in character selection (e.g., "1/1" for Antica).

## Features

### Core Features
- ✅ Tibia 7.6 protocol support
- ✅ Multiple world instances (1/1 - 7/7) with independent configs
- ✅ XML-based data storage (SQL optional)
- ✅ Lua 5.4 scripting support
- ✅ MySQL/MariaDB database support (optional)
- ✅ Modern CMake 3.20+ build system
- ✅ vcpkg dependency management
- ✅ C++20 standard compliance

### Custom Game Features
- **Guild System**: Automated guild creation and management
- **PVP Arena**: Dedicated PvP arena with special rules
- **Login Queue**: Premium players skip the queue
- **Spell Learning**: Players can learn spells as they level up
- **Death List**: Tracks player deaths with killer information
- **Wands & Rods**: Magical weapons with special effects
- **Multipliers**: Configurable XP, skills, and mana gains per world
- **Premium Promotion**: Automatic promotion system
- **Battle Window**: Damage reporting on PvP
- **House System**: Rentable houses with doors/rights
- **Summon System**: Configurable summons per vocation

### Technical Features
- Threaded connection handling
- Anti-bot protection
- IP ban management
- Server save system
- Comprehensive logging
- Exception tracing (Windows)

## Requirements

### Build Dependencies
- **CMake 3.20+**
- **C++20 compatible compiler**:
  - MSVC 2019 16.10+ (Windows)
  - GCC 11+ (Linux)
  - Clang 13+ (Linux/macOS)
- **vcpkg** (recommended for dependency management)

### Runtime Dependencies (Windows)
- Lua 5.4 DLLs (`lua54.dll`, `lua54.dll`)
- libxml2 DLL (`libxml2.dll`)
- zlib DLL (`zlib1.dll`)
- OpenSSL DLLs (if using HTTPS features)

All DLLs are available through vcpkg or can be placed in `lib/` directory.

## Building

### Using CMake Presets (Recommended)

```bash
# Configure (uses vcpkg toolchain automatically if VCPKG_ROOT is set)
cmake --preset=release

# Build
cmake --build --preset=build-release

# Run
./build/yur.otserv
```

### Manual CMake (Windows)

```cmd
mkdir build && cd build
cmake .. -G "Visual Studio 17 2022" -A x64 -DCMAKE_TOOLCHAIN_FILE=%VCPKG_ROOT%\scripts\buildsystems\vcpkg.cmake
cmake --build . --config Release
```

### Manual CMake (Linux/macOS)

```bash
mkdir build && cd build
cmake .. -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
```

### Build Options

| Option | Default | Description |
|--------|---------|-------------|
| `ENABLE_SQL` | OFF | Enable MySQL/MariaDB database support |
| `ENABLE_SQL_MAP` | OFF | Enable SQL map loader |

Example with SQL support:
```bash
cmake .. -DENABLE_SQL=ON -DENABLE_SQL_MAP=ON
```

### vcpkg Setup (if not already installed)

**Using the provided scripts (recommended):**

```powershell
# Windows
.\install_vcpkg.bat

# Linux/macOS
chmod +x install_vcpkg.sh
./install_vcpkg.sh
```

**Manual setup:**

1. **Configure Git Authentication** (required for cloning vcpkg):
```bash
# Set your GitHub Personal Access Token
export GITHUB_TOKEN=ghp_your_token_here

# Configure git to use HTTPS instead of SSH with token auth
git config --global credential.helper "cache --timeout=3600"
git config --global url."https://${GITHUB_TOKEN}:@github.com/".insteadOf "git@github.com:"
```

2. **Clone vcpkg**:
```bash
git clone https://github.com/microsoft/vcpkg vcpkg
cd vcpkg
```

3. **Bootstrap vcpkg**:
```bash
# Windows
.\bootstrap-vcpkg.bat

# Linux/macOS
./bootstrap-vcpkg.sh
```

4. **Install dependencies**:
```bash
vcpkg install lua zlib libxml2
```

> **Note:** If git clone fails with credential prompts, ensure you have set `GITHUB_TOKEN` environment variable with a valid Personal Access Token. See `VCPKG_SETUP.md` for detailed troubleshooting.

## Configuration

The main configuration file is `config.lua`. Key sections:

### General Settings
```lua
datadir = "data/"
port = 7171
servername = "World War"
ip = "0.0.0.0"
```

### World-Specific Settings (in `worlds` table)
Each world can override:
```lua
worlds = {
    [1] = { name = "Antica", worldtype = "pvp-enforced", expmul = 1.0, ... },
    [2] = { name = "Nova", worldtype = "pvp", expmul = 1.2, ... },
    -- ... worlds 3-7
}
```

### Database (for SQL mode)
```lua
sql_host = "localhost"
sql_user = "root"
sql_pass = ""
sql_db   = "otserv"
```

See `config.lua` for complete configuration options including:
- Experience/skill multipliers per vocation
- Skull system settings
- House/guild configuration
- Anti-cheat settings
- Market/event systems

## Directory Structure

```
YurOTS/
├── CMakeLists.txt          # Modern CMake build configuration
├── CMakePresets.json       # CMake presets for IDE/VS Code
├── vcpkg.json              # vcpkg dependency manifest
├── config.lua              # Server configuration
├── src/                    # Source code
│   ├── *.cpp               # Implementation files
│   └── *.h                 # Header files
├── data/                   # Game data
│   ├── items/              # Item definitions (OTB + XML)
│   ├── monsters/           # Monster definitions
│   ├── spells/             # Spell definitions
│   ├── actions/            # Action scripts (Lua)
│   ├── npcs/               # NPC configurations
│   └── world/              # Map files (OTX/XML/OTBM)
├── tools/                  # Utility scripts (Perl)
└── lib/                    # Runtime DLLs (Windows)
    └── *.dll
```

## Migration Guide

### From Dev-C++ Build

If you were using the old Dev-C++ project:

1. Install CMake 3.20+
2. Install vcpkg and dependencies: `vcpkg install lua zlib libxml2 mysql:x64-windows`
3. Run `cmake --preset=release` in a build directory
4. Compile with `cmake --build --preset=build-release`

### From Old Directory Structure

The source files have been reorganized:
- Old: `devcpp/obj/*.cpp` and `devcpp/obj/*.h`
- New: `src/*.cpp` and `src/*.h`

Note: Object files (`.o`), IDE project files, and backup files (`Kopie von *`) were removed during modernization.

### Removed Files (Manual Cleanup)

The following duplicate/backup files should be manually removed:
- `data/guilds.xml`, `data/Kopie (2) von guilds.xml`, `data/Kopie (3) von guilds.xml` → Keep only `guilds.xml`
- All duplicate `.ico` files (keep one in `devcpp/` or `src/resources/`)
- All `Kopie von *` files in `devcpp/obj/` and `data/`
- `.layout` file (Dev-C++ layout)
- `YurOTS.exe` (build artifact)
- Root DLLs (move to `lib/`)
- `*.o` object files (recompiled from source)

### Data Directory Changes

No structural changes to data files - they remain in `data/` with their existing organization.

## Running the Server

```bash
# Windows
./build/Release/yur.otserv.exe

# Linux
./build/yur.otserv
```

The server will:
1. Load `config.lua`
2. Initialize Lua scripting
3. Load spells, actions, commands
4. Load items, monsters, map
5. Start listening on port 7171

## Development

### Code Style
- C++20 standard
- Modern CMake practices
- RAII for resource management
- Smart pointers preferred over raw

### Adding New Features
1. Add source files to `CMakeLists.txt` `SOURCES`/`HEADERS`
2. Add any new compile definitions to `OTSERVE_DEFINES`
3. Update `config.lua` if new settings needed
4. Add Lua scripts to `data/` as appropriate

## License

This project is licensed under the **GNU General Public License v2.0** as per the original OpenTibia license.

See `LICENSE` for full license text.

---

*YurOTS - Bringing Tibia 7.6 back to life with modern C++*