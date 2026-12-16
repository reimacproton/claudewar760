#!/bin/bash
# YurOTS vcpkg Installation Script
# This script installs vcpkg and all required dependencies

set -e

echo "========================================"
echo "YurOTS vcpkg Setup"
echo "========================================"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VCPKG_DIR="$SCRIPT_DIR/vcpkg"

# Check if vcpkg already exists and has binary
if [ -f "$VCPKG_DIR/vcpkg" ]; then
    echo "vcpkg already installed at $VCPKG_DIR"
    install_deps=true
else
    # Remove incomplete vcpkg directory if it exists
    if [ -d "$VCPKG_DIR" ]; then
        echo "Removing incomplete vcpkg directory..."
        rm -rf "$VCPKG_DIR"
    fi

    # Clone vcpkg
    echo "Cloning vcpkg..."
    git clone https://github.com/microsoft/vcpkg "$VCPKG_DIR"

    # Bootstrap vcpkg
    echo "Bootstrapping vcpkg..."
    cd "$VCPKG_DIR"
    ./bootstrap-vcpkg.sh
    cd "$SCRIPT_DIR"

    install_deps=false
fi

# Install dependencies
echo ""
echo "Installing dependencies..."
"$VCPKG_DIR/vcpkg" install lua zlib libxml2

echo ""
echo "========================================"
echo "vcpkg setup complete!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Run: cmake --preset=release"
echo "2. Run: cmake --build --preset=build-release"
echo ""