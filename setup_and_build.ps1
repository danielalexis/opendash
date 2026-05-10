# OpenDash Setup and Build Script for Windows
# This script installs Qt 6, MinGW, and builds the project.

$QT_VERSION = "6.8.0"
$QT_TARGET = "desktop"
$QT_ARCH = "win64_mingw" # Using MinGW for a self-contained setup

Write-Host "--- 1. Installing aqtinstall and cmake ---" -ForegroundColor Cyan
python -m pip install --upgrade pip
python -m pip install aqtinstall cmake

Write-Host "--- 2. Installing Qt $QT_VERSION ($QT_ARCH) ---" -ForegroundColor Cyan
# Install Qt (Quick Controls 2 is included in the base in Qt 6)
python -m aqt install-qt windows $QT_TARGET $QT_VERSION $QT_ARCH

# Install MinGW tool if not already present
if (!(Test-Path "Tools/mingw1310_64/bin")) {
    python -m aqt install-tool windows desktop tools_mingw1310
}

# Find where things are
$ROOT_DIR = Get-Location
$QT_PATH = "$ROOT_DIR/$QT_VERSION/mingw_64"
$MINGW_PATH = "$ROOT_DIR/Tools/mingw1310_64/bin"

if (!(Test-Path $QT_PATH)) {
    # aqt might install in a different default folder, let's look for it
    $QT_PATH = "C:/Qt/$QT_VERSION/mingw_64"
}

Write-Host "--- 3. Configuring and Building OpenDash ---" -ForegroundColor Cyan
if (!(Test-Path "build")) { New-Item -ItemType Directory -Path "build" }

# Add MinGW to path for this session
$env:PATH = "$MINGW_PATH;" + $env:PATH

# Explicitly set CMAKE_MAKE_PROGRAM to ensure CMake finds it
$MAKE_PROGRAM = "$MINGW_PATH/mingw32-make.exe"

cmake -S . -B build `
    -DCMAKE_PREFIX_PATH="$QT_PATH" `
    -DCMAKE_C_COMPILER="$MINGW_PATH/gcc.exe" `
    -DCMAKE_CXX_COMPILER="$MINGW_PATH/g++.exe" `
    -DCMAKE_MAKE_PROGRAM="$MAKE_PROGRAM" `
    -G "MinGW Makefiles"

cmake --build build --parallel

Write-Host "--- 4. Deploying Qt Dependencies ---" -ForegroundColor Cyan
$WINDEPLOYQT = "$QT_PATH/bin/windeployqt.exe"
& $WINDEPLOYQT --qmldir qml build/appOpenDash.exe

Write-Host "--- Done! ---" -ForegroundColor Green
Write-Host "To run the app: ./build/appOpenDash.exe"
