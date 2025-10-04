# Setup Instructions for Animated Swift App

## Prerequisites

Since you're on Windows, you have a few options to run this Swift app:

### Option 1: macOS (Recommended)
1. **Get access to a Mac** - This is the easiest way to run iOS apps
2. **Install Xcode** from the Mac App Store
3. **Open the project** by double-clicking `Package.swift` or opening it in Xcode
4. **Run the app** by pressing Cmd+R

### Option 2: Windows with Swift (Limited)
1. **Install Swift for Windows** from [swift.org](https://swift.org/download/)
2. **Note**: SwiftUI and iOS-specific features won't work on Windows
3. **Run**: `swift build` to build the project (console app only)

### Option 3: Online Development
1. **Use GitHub Codespaces** or similar online IDE
2. **Open the project** in a macOS environment
3. **Run** the app in the online simulator

## Project Structure

```
apple app/
├── Package.swift                    # Swift Package Manager configuration
├── Sources/
│   └── AnimatedSwiftApp/
│       ├── AnimatedSwiftApp.swift  # Main app entry point
│       ├── ContentView.swift       # Main UI with animations
│       └── Info.plist             # iOS app configuration
├── Tests/
│   └── AnimatedSwiftAppTests/
│       └── AnimatedSwiftAppTests.swift
├── build.bat                      # Windows build script
├── build.sh                       # macOS/Linux build script
├── run.sh                         # macOS run script
└── README.md                      # Project documentation
```

## Dependencies Included

The project automatically installs these Swift packages:

- **Lottie** (4.3.0+) - Advanced animations
- **SwiftUI Introspect** (0.1.4+) - UIKit integration
- **NukeUI** (0.8.0+) - Image loading
- **Composable Architecture** (1.0.0+) - State management

## Features

### 🎨 Beautiful Animations
- Welcome screen with rotating logo
- Interactive card grid with selection animations
- Smooth transitions and spring effects
- Pulsing gradients and scaling effects

### 📱 Modern UI
- SwiftUI with iOS 16+ features
- Material design elements
- Tab-based navigation
- Customizable settings

### 🎪 Animation Gallery
- Multiple animation types (bounce, rotate, scale, slide, fade)
- Real-time preview
- Interactive controls

## Quick Start (macOS)

### Option 1: Automated Scripts (Recommended)
1. **Make scripts executable**: `chmod +x *.sh`
2. **Build**: `./build-mac.sh` to install dependencies and build
3. **Run**: `./run-mac.sh` to open in Xcode and run the app

### Option 2: Manual Steps
1. **Open Terminal** and navigate to the project folder
2. **Run**: `swift package resolve` to install dependencies
3. **Open**: `open Package.swift` to open in Xcode
4. **Build & Run**: Press Cmd+R in Xcode

### Option 3: One-Command Setup
```bash
chmod +x *.sh && ./build-mac.sh && ./run-mac.sh
```

## Troubleshooting

### Common Issues:
- **"Swift not found"**: Install Xcode or Swift toolchain
- **"Package resolution failed"**: Check internet connection
- **"Build failed"**: Ensure you're using iOS 16+ target

### Getting Help:
- Check the README.md for detailed documentation
- Review the Swift Package Manager documentation
- Ensure all dependencies are properly resolved

## Next Steps

Once you have the app running:
1. **Explore** the different animated features
2. **Customize** colors and animations in the code
3. **Add** your own animated components
4. **Experiment** with different SwiftUI animation types

Enjoy your beautiful animated Swift app! 🚀✨
