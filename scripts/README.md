# YurOTS Content Scripts

This directory contains legacy Perl scripts for content generation and management.

## Scripts Overview

### Player Management
- `uh.pl`, `realuh.pl` - Player account creation tools
- `sd.pl`, `realsd.pl` - Spell/knowledge point management

### Loot & Items
- `loot.pl` - Loot table generator for monsters
- `food.pl`, `wand of inf.pl` - Item configuration generators

### Temple & Services
- `totemple.pl`, `newtemple.pl` - Temple item configuration
- `service.lua` - Service NPC scripts

### Key Systems
- `cash.pl` - Currency system tools
- `oldclean.pl` - Legacy cleanup utilities

## Usage

```bash
perl script_name.pl [options]
```

Each script provides its own help with `--help` or `-h` flag.

Note: Consider using more modern Python or Lua equivalents for better maintainability.