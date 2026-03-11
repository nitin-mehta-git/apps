#!/bin/bash
# WorkNPump iOS Build Script
# Run this on macOS with Xcode installed

echo ""
echo "========================================"
echo "WorkNPump iOS Build Setup"
echo "========================================"
echo ""

# Check if on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Error: iOS builds require macOS"
    echo "This script must be run on a Mac with Xcode installed"
    exit 1
fi

# Check Xcode
if ! command -v xcode-select &> /dev/null; then
    echo "Installing Xcode Command Line Tools..."
    xcode-select --install
fi

echo "✓ Xcode found"
echo ""

# Navigate to project
cd "$(dirname "$0")"

# Verify Flutter
echo "Verifying Flutter setup..."
flutter doctor

# Accept licenses
echo ""
echo "Accepting iOS licenses..."
yes | flutter doctor --android-licenses 2>/dev/null || true

# Clean project
echo ""
echo "Preparing build..."
flutter clean
flutter pub get

# Build options
echo ""
echo "Choose build type:"
echo "1. Debug (for testing on device)"
echo "2. Release IPA (for App Store/TestFlight)"
echo "3. Release Framework (for Xcode)"
echo ""
read -p "Enter choice (1-3): " choice

case $choice in
    1)
        echo "Building iOS Debug..."
        flutter build ios --debug
        echo "Output: build/ios/iphoneos/Runner.app"
        ;;
    2)
        echo "Building iOS Release IPA..."
        flutter build ipa --release
        echo "Output: build/ios/ipa/Runner.ipa"
        echo ""
        echo "Next steps for App Store:"
        echo "1. Open Apple Developer Account"
        echo "2. Create App ID and provisioning profiles"
        echo "3. Upload IPA using Xcode or Transporter"
        ;;
    3)
        echo "Building iOS Release Framework..."
        flutter build ios --release
        echo "Opening Xcode..."
        open ios/Runner.xcworkspace
        echo ""
        echo "Xcode is open. You can now:"
        echo "1. Review the build settings"
        echo "2. Configure code signing"
        echo "3. Build archive for App Store"
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "Build complete!"
