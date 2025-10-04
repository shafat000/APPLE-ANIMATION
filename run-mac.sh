#!/bin/bash

# Animated Swift App - macOS Run Script
echo "🍎 Running Animated Swift App on macOS..."

# Check if we're on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ This script is designed for macOS only"
    echo "Current OS: $OSTYPE"
    exit 1
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed."
    echo "Please install Xcode from the Mac App Store:"
    echo "https://apps.apple.com/us/app/xcode/id497799835"
    exit 1
fi

# Check if Swift is available
if ! command -v swift &> /dev/null; then
    echo "❌ Swift is not available."
    echo "Please install Xcode which includes Swift."
    exit 1
fi

echo "📱 Checking iOS Simulator availability..."
xcrun simctl list devices available | grep -q "iPhone"
if [ $? -ne 0 ]; then
    echo "⚠️  No iOS simulators found. Installing simulators..."
    xcrun simctl list runtimes | grep iOS
    echo "Please install iOS simulators through Xcode > Preferences > Components"
fi

echo "📦 Resolving Swift Package dependencies..."
swift package resolve

if [ $? -ne 0 ]; then
    echo "❌ Failed to resolve dependencies"
    echo "Please check your internet connection and try again"
    exit 1
fi

echo "✅ Dependencies resolved successfully!"

echo "🔨 Building the project..."
swift build

if [ $? -ne 0 ]; then
    echo "❌ Build failed. Please check the error messages above."
    exit 1
fi

echo "✅ Build completed successfully!"

# Create Xcode project for easier running
echo "📱 Creating Xcode project..."
swift package generate-xcodeproj

if [ $? -eq 0 ]; then
    echo "✅ Xcode project created successfully!"
    
    # Get available simulators
    echo "📱 Available iOS Simulators:"
    xcrun simctl list devices available | grep "iPhone\|iPad" | head -5
    
    echo ""
    echo "🎉 Project ready! Choose your next step:"
    echo ""
    echo "Option 1 - Open in Xcode (Recommended):"
    echo "  open AnimatedSwiftApp.xcodeproj"
    echo ""
    echo "Option 2 - Run from command line:"
    echo "  xcodebuild -project AnimatedSwiftApp.xcodeproj -scheme AnimatedSwiftApp -destination 'platform=iOS Simulator,name=iPhone 15' build"
    echo ""
    echo "Option 3 - Quick run with default simulator:"
    echo "  xcodebuild -project AnimatedSwiftApp.xcodeproj -scheme AnimatedSwiftApp -destination 'platform=iOS Simulator,name=iPhone 15' -derivedDataPath ./DerivedData build"
    echo ""
    
    # Ask user what they want to do
    echo "🚀 What would you like to do?"
    echo "1) Open in Xcode (recommended for first time)"
    echo "2) Run with command line"
    echo "3) Just show instructions"
    echo ""
    read -p "Enter your choice (1-3): " choice
    
    case $choice in
        1)
            echo "📱 Opening project in Xcode..."
            open AnimatedSwiftApp.xcodeproj
            echo ""
            echo "🎉 Xcode is opening your project!"
            echo "To run the app:"
            echo "1. Select a simulator from the device menu (top left)"
            echo "2. Press Cmd+R or click the Play button"
            echo "3. Enjoy the beautiful animations! ✨"
            ;;
        2)
            echo "🔨 Building and running with command line..."
            xcodebuild -project AnimatedSwiftApp.xcodeproj -scheme AnimatedSwiftApp -destination 'platform=iOS Simulator,name=iPhone 15' build
            if [ $? -eq 0 ]; then
                echo "✅ Build successful!"
                echo "📱 Starting simulator..."
                xcrun simctl boot "iPhone 15" 2>/dev/null || echo "Simulator already running"
                open -a Simulator
                echo "🎉 App is ready to run in the simulator!"
            else
                echo "❌ Build failed. Please check the errors above."
            fi
            ;;
        3)
            echo ""
            echo "📖 Manual Instructions:"
            echo "1. Open AnimatedSwiftApp.xcodeproj in Xcode"
            echo "2. Select a simulator (iPhone 15, iPhone 14, etc.)"
            echo "3. Press Cmd+R to build and run"
            echo "4. Explore the animated features!"
            ;;
        *)
            echo "Invalid choice. Opening in Xcode by default..."
            open AnimatedSwiftApp.xcodeproj
            ;;
    esac
    
else
    echo "❌ Failed to create Xcode project"
    echo "You can still open Package.swift directly in Xcode:"
    echo "open Package.swift"
fi

echo ""
echo "🎨 App Features:"
echo "✨ Welcome screen with rotating animations"
echo "🎪 Interactive animation gallery"
echo "📱 Beautiful card-based interface"
echo "⚙️ Customizable settings"
echo "🌈 Smooth transitions and spring effects"
echo ""
echo "Happy coding! 🚀"
