@echo off
echo 🚀 Running Animated Swift App on Windows...

REM Check if Swift is available
swift --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Swift is not installed or not in PATH
    echo Please install Swift for Windows from https://swift.org/download/
    pause
    exit /b 1
)

echo 📦 Resolving dependencies for Windows-compatible version...
swift package --package-path . resolve --package-path Package-Windows.swift

if %errorlevel% neq 0 (
    echo ❌ Failed to resolve dependencies
    pause
    exit /b 1
)

echo ✅ Dependencies resolved successfully!

echo 🔨 Building Windows-compatible version...
swift build --package-path Package-Windows.swift

if %errorlevel% neq 0 (
    echo ❌ Build failed
    pause
    exit /b 1
)

echo ✅ Build completed successfully!

echo 🎉 Running your animated Swift app...
echo.

REM Run the app with different options
echo 🎬 Running with welcome animation...
swift run --package-path Package-Windows.swift AnimatedSwiftApp --welcome

echo.
echo 🎪 Running animation gallery...
swift run --package-path Package-Windows.swift AnimatedSwiftApp --gallery

echo.
echo 🎮 Interactive mode...
swift run --package-path Package-Windows.swift AnimatedSwiftApp

echo.
echo 🎉 App completed! Thanks for using Animated Swift App!
pause
