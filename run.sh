#!/bin/bash

# Animated Swift App Run Script
echo "🎬 Running Animated Swift App..."

# Check if we're on macOS (required for iOS simulator)
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ This script requires macOS to run iOS apps"
    exit 1
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed. Please install Xcode from the App Store."
    exit 1
fi

echo "📱 Starting iOS Simulator..."
open -a Simulator

echo "🔨 Building and running the app..."
echo "This will open Xcode and build the project..."

# Create a temporary Xcode project for easier running
echo "Creating Xcode project..."
swift package generate-xcodeproj

if [ $? -eq 0 ]; then
    echo "✅ Xcode project created successfully!"
    echo "📱 Opening project in Xcode..."
    open AnimatedSwiftApp.xcodeproj
    echo ""
    echo "🎉 Project opened in Xcode!"
    echo "To run the app:"
    echo "1. Select a simulator from the device menu"
    echo "2. Press Cmd+R to build and run"
    echo "3. Enjoy the beautiful animations! ✨"
else
    echo "❌ Failed to create Xcode project"
    echo "You can still open the Package.swift file directly in Xcode"
    exit 1
fi
