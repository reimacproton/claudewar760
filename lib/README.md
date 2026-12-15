# YurOTS Libraries

This directory should contain runtime libraries for the server.

## Required DLLs for Windows

Place the following files in this directory:

| File | Purpose | Source |
|------|---------|--------|
| `lua5.dll` | Lua 5.0 interpreter | Lua for Windows |
| `lualib5.dll` | Lua standard library | Lua for Windows |
| `libxml2.dll` | XML parsing library | libxml2 |
| `iconv.dll` | Character encoding conversion | GNU libiconv |
| `zlib1.dll` | Compression library | zlib |
| `msvcp80.dll` | MSVC C++ runtime | Visual C++ Redistributable |
| `msvcr80.dll` | MSVC C runtime | Visual C++ Redistributable |

## Required libraries (link-time)

For building from source, you'll also need:

- `lua5.lib` / `lua5.a` - Lua import library
- `lualib.lib` / `lualib.a` - Lua library import
- `libxml2.lib` / `libxml2.a` - XML library import

## Linux

On Linux systems, these libraries are typically installed via package manager:

```bash
apt-get install liblua5.0-dev libxml2-dev zlib1g-dev
```