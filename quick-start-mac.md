# 🍎 Quick Start Guide for macOS

## One-Command Setup

Copy and paste this single command into your Terminal:

```bash
chmod +x *.sh && ./build-mac.sh && ./run-mac.sh
```

This will:
1. ✅ Make all scripts executable
2. 📦 Install all Swift dependencies
3. 🔨 Build the project
4. 📱 Open in Xcode and run the app

## Step-by-Step Guide

### 1. Open Terminal
Press `Cmd + Space`, type "Terminal", and press Enter.

### 2. Navigate to Project
```bash
cd "~/Desktop/apple app"
```

### 3. Make Scripts Executable
```bash
chmod +x *.sh
```

### 4. Build the Project
```bash
./build-mac.sh
```

### 5. Run the App
```bash
./run-mac.sh
```

## What Happens Next

1. **Dependencies Install**: Lottie, SwiftUI Introspect, NukeUI, Composable Architecture
2. **Project Builds**: Swift Package Manager compiles everything
3. **Xcode Opens**: Your project opens in Xcode
4. **Simulator Launches**: iOS Simulator starts automatically
5. **App Runs**: Your beautiful animated app launches!

## Features You'll See

- 🎨 **Welcome Screen**: Rotating logo with fade-in animations
- 📱 **Interactive Cards**: Tap to select with spring animations
- 🎪 **Animation Gallery**: 5 different animation types to preview
- ⚙️ **Settings**: Customizable preferences and animation speed
- 🌈 **Smooth Transitions**: Beautiful SwiftUI animations throughout

## Troubleshooting

### "Permission Denied"
```bash
chmod +x *.sh
```

### "Swift Not Found"
Install Xcode from the Mac App Store

### "Build Failed"
Check your internet connection and try again

### "Simulator Not Found"
The script will guide you to install iOS simulators

## Need Help?

- Check `setup.md` for detailed instructions
- Review `README.md` for complete documentation
- All dependencies are managed automatically by Swift Package Manager

Enjoy your animated Swift app! 🚀✨
