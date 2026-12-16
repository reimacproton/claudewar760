# YurOTS vcpkg Setup Script
# Run this script to set up vcpkg dependencies

# Clone and bootstrap vcpkg if not already present
if (-not (Test-Path "vcpkg\vcpkg")) {
    if (-not (Test-Path "vcpkg")) {
        Write-Host "Cloning vcpkg..."
        git clone https://github.com/microsoft/vcpkg vcpkg
    }
    Write-Host "Bootstrapping vcpkg..."
    cd vcpkg
    .\bootstrap-vcpkg.bat
    cd ..
}

# Install dependencies
Write-Host "Installing dependencies..."
.\vcpkg\vcpkg.exe install lua zlib libxml2

# Optional: Install MySQL client library if SQL support is needed
# .\vcpkg\vcpkg.exe install mysql:x64-windows

Write-Host "vcpkg setup complete!"
Write-Host ""
Write-Host "Next steps:"
Write-Host "1. Run: cmake --preset=release"
Write-Host "2. Run: cmake --build --preset=build-release"