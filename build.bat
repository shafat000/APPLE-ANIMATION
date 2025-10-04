@echo off
echo 🚀 Building Animated Swift App...

REM Check if Swift is available
swift --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Swift is not installed or not in PATH
    echo Please install Xcode on macOS or Swift for Windows
    pause
    exit /b 1
)

echo 📦 Resolving Swift Package dependencies...
swift package resolve

if %errorlevel% equ 0 (
    echo ✅ Dependencies resolved successfully!
) else (
    echo ❌ Failed to resolve dependencies
    pause
    exit /b 1
)

echo 🔨 Building the project...
swift build

if %errorlevel% equ 0 (
    echo ✅ Build completed successfully!
    echo.
    echo 🎉 Your animated Swift app is ready!
    echo.
    echo To run the app:
    echo 1. Open the project in Xcode (on macOS)
    echo 2. Select a simulator or device
    echo 3. Press Cmd+R to build and run
    echo.
    echo Features included:
    echo ✨ Welcome screen with animations
    echo 🎨 Interactive card grid
    echo 🎪 Animation gallery with different effects
    echo ⚙️ Settings with customizable options
    echo 📱 Beautiful SwiftUI interface
) else (
    echo ❌ Build failed. Please check the error messages above.
)

pause
