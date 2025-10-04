#!/bin/bash

# Animated Swift App Build Script
echo "🚀 Building Animated Swift App..."

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed. Please install Xcode from the App Store."
    exit 1
fi

# Check if Swift Package Manager is available
if ! command -v swift &> /dev/null; then
    echo "❌ Swift is not installed. Please install Xcode which includes Swift."
    exit 1
fi

echo "📦 Resolving Swift Package dependencies..."
swift package resolve

if [ $? -eq 0 ]; then
    echo "✅ Dependencies resolved successfully!"
else
    echo "❌ Failed to resolve dependencies"
    exit 1
fi

echo "🔨 Building the project..."
swift build

if [ $? -eq 0 ]; then
    echo "✅ Build completed successfully!"
    echo ""
    echo "🎉 Your animated Swift app is ready!"
    echo ""
    echo "To run the app:"
    echo "1. Open the project in Xcode"
    echo "2. Select a simulator or device"
    echo "3. Press Cmd+R to build and run"
    echo ""
    echo "Features included:"
    echo "✨ Welcome screen with animations"
    echo "🎨 Interactive card grid"
    echo "🎪 Animation gallery with different effects"
    echo "⚙️ Settings with customizable options"
    echo "📱 Beautiful SwiftUI interface"
else
    echo "❌ Build failed. Please check the error messages above."
    exit 1
fi
