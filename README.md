# YurOTS - Yet Another Open Tibia Server

YurOTS is a modernized fork of OpenTibia Server, originally created in 2007 and maintained with updates through 2007. This project has been reorganized with modern build systems and documentation.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Building](#building)
- [Configuration](#configuration)
- [Directory Structure](#directory-structure)
- [Migration Guide](#migration-guide)
- [License](#license)

## Overview

YurOTS is a Tibia 7.6 protocol server that runs the "World War" world setup with 7 separate servers (1/1 Antica through 7/7 Harmonia). It includes various custom extensions including:

- Custom guild system with automated guild creation
- PVP Arena system
- Login queue for premium players
- Multi-vocation spell learning
- Death list tracking
- Wands and rod system
- And many other custom features

## Features

### Core Features
- Tibia 7.6 protocol support
- Multiple world instances (1/1 - 7/7)
- XML-based data storage
- Lua scripting support
- MySQL database support (optional)

### Custom Features
- **Guild System**: Automated guild creation and management
- **PVP Arena**: Dedicated PvP arena with special rules
- **Login Queue**: Premium players skip the queue
- **Spell Learning**: Players can learn spells as they level up
- **Death List**: Tracks player deaths with killer information
- **Wands & Rods**: Magical weapons with special effects
- **Multipliers**: Configurable XP, skills, and mana gains
- **Premium Promotion**: Automatic promotion system
- **Battle Window**: Damage reporting on PvP

## Requirements

### Build Dependencies
- CMake 3.16 or higher
- C++17 compatible compiler (GCC 7+, Clang 5+, MSVC 2017+)
- Lua 5.0+ (recommended)
- zlib (recommended)

### Runtime Dependencies
- Lua 5.0 libraries (lua5.dll, lualib5.dll)
- libxml2.dll (for XML parsing)
- iconv.dll (for character encoding)

## Building

### Quick Build (Linux/macOS)

```bash
mkdir build && cd build
cmake ..
make -j$(nproc)
```

### Quick Build (Windows)

```cmd
mkdir build && cd build
cmake .. -G "Visual Studio 17 2022"
cmake --build . --config Release
```

### Build Options

| Option | Default | Description |
|--------|---------|-------------|
| `ENABLE_SQL` | OFF | Enable MySQL database support |
| `ENABLE_SQL_MAP` | OFF | Enable SQL map loader |

Example with SQL support:
```bash
cmake .. -DENABLE_SQL=ON -DENABLE_SQL_MAP=ON
```

## Configuration

The main configuration file is `config.lua`. Key configuration options include:

- `servername` - Server display name
- `port` - Server port (default: 7171)
- `worldname` - World name shown to players
- `worldtype` - pvp, no-pvp, or pvp-enforced
- `maxplayers` - Maximum concurrent players
- `expmul` - Experience multiplier
- `autocheck` - Auto-save interval (0 = disabled)

See `config.lua` for complete configuration options.

## Directory Structure

```
YurOTS/
├── CMakeLists.txt       # Modern CMake build configuration
├── config.lua           # Server configuration
├── src/                 # Source code
│   ├── core/           # Core engine files
│   ├── io/             # Input/Output handling
│   ├── network/        # Network protocols
│   ├── resources/      # Windows resources
│   └── main.cpp        # Entry point
├── data/                # Game data
│   ├── items/          # Item definitions
│   ├── monsters/       # Monster definitions
│   ├── spells/         # Spell definitions
│   ├── actions/        # Action scripts
│   ├── quests/         # Quest data
│   ├── npcs/           # NPC configurations
│   └── world/          # Map files
├── tools/               # Utility scripts
│   └── *.pl            # Perl content tools
└── lib/                 # Libraries (runtime)
    └── *.dll           # Shared libraries
```

## Migration Guide

### From Dev-C++ Build

If you were using the old Dev-C++ project:

1. Install CMake 3.16+
2. Run `cmake ..` in a build directory
3. Compile with `make` or open the generated Visual Studio project

### From Old Directory Structure

The source files have been reorganized:
- Old: `devcpp/obj/*.cpp` and `devcpp/obj/*.h`
- New: `src/*.cpp` and `src/*.h`

Note: Object files (`.o`), IDE project files, and backup files (`Kopie von *`) were removed during modernization.

### Removed Files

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

## License

This project is licensed under the GNU General Public License v2.0 as per the original OpenTibia license.

See `LICENSE` for full license text.