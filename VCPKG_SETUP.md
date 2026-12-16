# vcpkg Setup Guide for YurOTS

## Quick Start (Windows)

```powershell
# Run the setup script
.\setup-vcpkg.ps1
```

## Manual Setup

### Prerequisites

1. Git for Windows (https://git-scm.com/download/win)
2. C++ Build Tools (Visual Studio 2019+ or Build Tools)
3. CMake 3.20+

### Step 1: Configure Git Authentication

If you encounter credential prompts when cloning vcpkg, configure git to use your GitHub Personal Access Token (PAT):

```bash
# Set your GitHub token (replace with your actual token)
export GITHUB_TOKEN=ghp_your_token_here

# Configure git to use the token for GitHub
git config --global credential.helper "cache --timeout=3600"
git config --global url."https://${GITHUB_TOKEN}:@github.com/".insteadOf "git@github.com:"
```

**For PowerShell:**
```powershell
$env:GITHUB_TOKEN = "ghp_your_token_here"
git config --global credential.helper "cache --timeout=3600"
git config --global url."https://$($env:GITHUB_TOKEN)@github.com/".insteadOf "git@github.com:"
```

### Step 2: Clone and Bootstrap vcpkg

```bash
git clone https://github.com/microsoft/vcpkg vcpkg
cd vcpkg

# Windows
.\bootstrap-vcpkg.bat

# Linux/macOS
./bootstrap-vcpkg.sh
```

### Step 3: Install Dependencies

```bash
# Set VCPKG_ROOT environment variable
export VCPKG_ROOT=$(pwd)  # or set permanently in your shell profile

# Install required dependencies
vcpkg install lua zlib libxml2

# Optional: MySQL support
vcpkg install mysql:x64-windows  # Windows
# or
vcpkg install mysql:x64-linux    # Linux
```

## Building YurOTS

### Using CMake Presets (Recommended)

```bash
# Configure
cmake --preset=release

# Build
cmake --build --preset=build-release
```

### Without Presets

```bash
mkdir build && cd build
cmake .. -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build . --config Release
```

## Troubleshooting

### "git clone fails with credential prompts"

This happens when:
1. You don't have a GitHub Personal Access Token
2. Git is trying to use SSH but you don't have SSH keys set up

**Solution:** Set the `GITHUB_TOKEN` environment variable with a valid PAT, then reconfigure git as shown above.

### "vcpkg: command not found"

Ensure `vcpkg` is in your PATH:
```bash
export PATH="$VCPKG_ROOT:$PATH"
```

### Build errors on Windows

1. Ensure the Visual Studio Build Tools are installed
2. Run from "Developer Command Prompt for Visual Studio"
3. Make sure you're using the correct generator:
   ```bash
   cmake .. -G "Visual Studio 17 2022" -A x64
   ```

### "Could not find Lua/ZLIB/LibXml2"

This usually means vcpkg wasn't configured properly:
1. Verify VCPKG_ROOT is set correctly
2. Run `vcpkg install lua zlib libxml2` again
3. Make sure CMAKE_TOOLCHAIN_FILE points to the correct vcpkg.cmake file

## Environment Variables

| Variable | Description |
|----------|-------------|
| `GITHUB_TOKEN` | GitHub Personal Access Token for cloning vcpkg |
| `VCPKG_ROOT` | Path to vcpkg installation |
| `ENABLE_SQL` | Set to ON to enable MySQL support |
| `ENABLE_SQL_MAP` | Set to ON to enable SQL map loader |

## Useful Commands

```bash
# Check installed packages
vcpkg list

# Update all packages
vcpkg update

# Remove unused packages
vcpkg remove --outdated

# Integrate with MSBuild (Windows)
vcpkg integrate install
```