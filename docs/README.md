# YurOTS Documentation

This directory contains technical documentation for understanding and modifying YurOTS.

## Contents

- `ARCHITECTURE.md` - Server architecture overview
- `NETWORK_PROTOCOL.md` - Tibia 7.6 protocol documentation
- `DATA_FORMATS.md` - XML/OTBM/OBT file format specifications
- `EXTENSION_GUIDE.md` - Guide to custom features

## Architecture Overview

YurOTS is built on a modular architecture with these core components:

### Core Engine
- `Game` - Main game world manager
- `Player` - Player character implementation
- `Monster` - NPC/monster system
- `Creature` - Base class for entities

### Networking
- `Protocol76` - Tibia 7.6 protocol handler
- `NetworkMessage` - Network message serialization
- `ConnectionHandler` - Thread per connection model

### Data Loading
- `IOPlayerXML` - Player data I/O (XML)
- `IOPLAYERSQL` - Player data I/O (SQL)
- `IOMapXML` - Map loading (XML)
- `IOMapOTBM` - Map loading (OTBM)

### Scripting
- `LuaScript` - Lua scripting engine integration

## Building from Source

See the main README.md for build instructions.