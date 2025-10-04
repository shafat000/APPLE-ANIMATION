#!/bin/bash

# Animated Swift App - macOS Build Script
echo "🍎 Building Animated Swift App on macOS..."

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

echo "📦 Resolving Swift Package dependencies..."
swift package resolve

if [ $? -eq 0 ]; then
    echo "✅ Dependencies resolved successfully!"
else
    echo "❌ Failed to resolve dependencies"
    echo "Please check your internet connection and try again"
    exit 1
fi

echo "🔨 Building the project..."
swift build

if [ $? -eq 0 ]; then
    echo "✅ Build completed successfully!"
    echo ""
    echo "🎉 Your animated Swift app is ready!"
    echo ""
    echo "Next steps:"
    echo "1. Run: ./run-mac.sh (to open in Xcode and run)"
    echo "2. Or manually: open Package.swift in Xcode"
    echo ""
    echo "Features included:"
    echo "✨ Welcome screen with animations"
    echo "🎨 Interactive card grid"
    echo "🎪 Animation gallery with different effects"
    echo "⚙️ Settings with customizable options"
    echo "📱 Beautiful SwiftUI interface"
    echo ""
    echo "Dependencies installed:"
    echo "📦 Lottie - Advanced animations"
    echo "📦 SwiftUI Introspect - UIKit integration"
    echo "📦 NukeUI - Image loading"
    echo "📦 Composable Architecture - State management"
else
    echo "❌ Build failed. Please check the error messages above."
    exit 1
fi
