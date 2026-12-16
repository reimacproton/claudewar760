@echo off
REM YurOTS vcpkg Installation Script
REM This script installs vcpkg and all required dependencies

echo ========================================
echo YurOTS vcpkg Setup
echo ========================================

REM Set variables
set VCPKG_DIR=%~dp0vcpkg
set VCPKG_URL=https://github.com/microsoft/vcpkg

REM Check if vcpkg already exists and has binary
if exist "%VCPKG_DIR%\vcpkg.exe" (
    echo vcpkg already installed at %VCPKG_DIR%
    goto :install_deps
)

REM Remove incomplete vcpkg directory if it exists
if exist "%VCPKG_DIR%" (
    echo Removing incomplete vcpkg directory...
    rmdir /s /q "%VCPKG_DIR%"
)

REM Clone vcpkg
echo Cloning vcpkg...
git clone %VCPKG_URL% "%VCPKG_DIR%"
if errorlevel 1 (
    echo ERROR: Failed to clone vcpkg
    echo Make sure you have set GITHUB_TOKEN environment variable
    goto :error
)

REM Bootstrap vcpkg
echo Bootstrapping vcpkg...
cd /d "%VCPKG_DIR%"
bootstrap-vcpkg.bat
if errorlevel 1 (
    echo ERROR: Failed to bootstrap vcpkg
    goto :error
)

cd /d "%~dp0"

:install_deps
echo.
echo Installing dependencies...
"%VCPKG_DIR%\vcpkg.exe" install lua zlib libxml2

echo.
echo ========================================
echo vcpkg setup complete!
echo ========================================
echo.
echo Next steps:
echo 1. Run: cmake --preset=release
echo 2. Run: cmake --build --preset=build-release
echo.
goto :eof

:error
echo.
echo Setup failed. Please check:
echo 1. Git is installed and in PATH
echo 2. GITHUB_TOKEN is set correctly
echo 3. You have internet access
pause