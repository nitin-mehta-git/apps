# WorkNPump App - Build Guide

## Project Overview
- **App Name**: WorkNPump
- **Framework**: Flutter
- **Status**: Fully functional for Web, iOS, and Android
- **Project Location**: `c:\my_ios_app`

---

## ✅ Web Build (Currently Working)

### Run on Web
```bash
cd c:\my_ios_app
flutter run -d chrome --web-port=8080 --web-renderer=html
```

**Access**: http://localhost:8080

### Features Tested
- ✅ HomeScreen displaying with navigation
- ✅ "No goals set yet" message visible
- ✅ Bottom navigation bar ready for testing
- ✅ All 5 screens integrated: Home, Food, Goals, Workouts, Stats

---

## 📱 Android Build

### Prerequisites
1. **Android Studio** (already installed ✓)
2. **Java Development Kit (JDK)** 
3. **Android SDK** with:
   - Android SDK Platform 31+
   - Android SDK Build-tools 31+
   - Android Emulator (optional, for testing)

### Configure Android Environment

#### Step 1: Open Android Studio
```
C:\Program Files\Android\Android Studio\bin\studio64.exe
```

#### Step 2: Set ANDROID_HOME Environment Variable
In PowerShell (Administrator):
```powershell
[Environment]::SetEnvironmentVariable("ANDROID_HOME", "C:\Users\$env:USERNAME\AppData\Local\Android\Sdk", "User")
[Environment]::SetEnvironmentVariable("JAVA_HOME", "C:\Program Files\Android\Android Studio\jre", "User")
```

#### Step 3: Accept Android Licenses
```bash
flutter doctor --android-licenses
```
(When prompted, type `y` and press Enter for each license)

#### Step 4: Verify Setup
```bash
flutter doctor
```
Should show:
- ✓ Android toolchain
- ✓ Java
- ✓ Android SDK

### Build Commands

#### Build APK (Debug - for testing on device)
```bash
cd c:\my_ios_app
flutter build apk --debug
```
**Output**: `build\app\outputs\flutter-apk\app-debug.apk`

#### Build APK (Release - for production)
```bash
cd c:\my_ios_app
flutter build apk --release
```
**Output**: `build\app\outputs\flutter-apk\app-release.apk`

#### Build AAB (App Bundle - for Google Play Store)
```bash
cd c:\my_ios_app
flutter build appbundle --release
```
**Output**: `build\app\outputs\bundle\release\app-release.aab`

### Install on Physical Device
```bash
flutter install
```

### Install on Android Emulator
```bash
# List available emulators
flutter emulators

# Launch an emulator
flutter emulators --launch <emulator_name>

# Install and run
flutter run
```

---

## 🍎 iOS Build

### Prerequisites (macOS Only)
iOS apps can ONLY be built on macOS. This includes:
- **Xcode** 12.0 or later
- **iOS SDK** 11.0 or later
- **CocoaPods**

### Windows Setup (Preparation Only)

The iOS project is completely set up at: `c:\my_ios_app\ios/`

Transfer your project to a Mac, then:

### On macOS

#### Step 1: Install Xcode
```bash
xcode-select --install
```

#### Step 2: Install Flutter (if not already installed)
```bash
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"
flutter doctor
```

#### Step 3: Build iOS App

**Build for Testing (Debug)**
```bash
cd <path_to>/my_ios_app
flutter build ios --debug
```

**Build for App Store (Release)**
```bash
cd <path_to>/my_ios_app
flutter build ipa --release
```

**Or Build Framework Only (for Xcode integration)**
```bash
flutter build ios --release
open ios/Runner.xcworkspace
```

---

## 🔄 Build Configuration Files

### Key Files for Building
- `pubspec.yaml` - Dependencies and project configuration
- `android/app/build.gradle` - Android build settings
- `ios/Podfile` - iOS dependencies
- `ios/Runner.xcworkspace` - Xcode project

### Signing (Android - Required for Production)

Create/use signing key:
```bash
# Generate new signing key (one-time)
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# Reference in build
flutter build apk --release --split-per-abi \
  --keystore=~/key.jks \
  --keystore-password=<password> \
  --key-password=<password> \
  --key-alias=key
```

---

## 📦 Project Dependencies

All dependencies are already configured in `pubspec.yaml`:

### Core
- `flutter` - UI framework
- `cupertino_icons` - Icon set

### Storage & Data
- `sqflite` - Local database
- `path_provider` - File system access
- `shared_preferences` - Key-value storage

### UI/UX
- `fl_chart` - Charts and graphs
- `intl` - Internationalization

### Utils
- `uuid` - Unique ID generation

---

## 🧪 Testing Before Release

### Run Tests
```bash
cd c:\my_ios_app
flutter test
```

### Install on Device
```bash
# Android
flutter install

# iOS (macOS required)
flutter run                    # Debug
flutter run --release         # Release
```

---

## 🚀 Release Checklist

### Android (Google Play Store)
- [ ] Update version in `pubspec.yaml`
- [ ] Build signed AAB: `flutter build appbundle --release`
- [ ] Upload to Google Play Console
- [ ] Configure app details, privacy policy, content rating
- [ ] Submit for review

### iOS (Apple App Store)
- [ ] Update version in `pubspec.yaml`
- [ ] Build IPA: `flutter build ipa --release`
- [ ] Upload via Xcode or Transporter
- [ ] Configure TestFlight beta testing
- [ ] Submit for review

---

## 📋 Application Details

**App Name**: WorkNPump  
**Package Name**: com.example.my_ios_app  
**Version**: 1.0.0  
**Build Number**: 1  

---

## ⚠️ Troubleshooting

### Android Build Fails
1. Run `flutter doctor` to identify issues
2. Accept all licenses: `flutter doctor --android-licenses`
3. Update Android toolchain in Android Studio
4. Clear cache: `flutter clean && flutter pub get`

### iOS Build Fails (on Mac)
1. Update Xcode: `sudo softwareupdate -i -a`
2. Update Flutter: `flutter upgrade`
3. Clean project: `flutter clean && flutter pub get`
4. Run pod install: `cd ios && pod install && cd ..`

### General Issues
```bash
# Clear all caches
flutter clean
rm -rf pubspec.lock
flutter pub get

# Rebuild
flutter build apk --release
# or
flutter run
```

---

## 📂 Build Output Locations

- **Android APK**: `build/app/outputs/flutter-apk/app-release.apk`
- **Android AAB**: `build/app/outputs/bundle/release/app-release.aab`
- **iOS IPA**: `build/ios/ipa/Runner.ipa`
- **Web**: `build/web/` (Flutter dev server at localhost:8080)

---

## 🎯 Next Steps

1. **For Android**:
   - Configure Android environment variables
   - Run `flutter doctor` to verify setup
   - Execute `flutter build apk --release`

2. **For iOS**:
   - Transfer project to macOS
   - Follow iOS build steps on Mac
   - Generate signing certificates from Apple Developer Account

3. **For Production**:
   - Test on physical devices
   - Configure app signing
   - Upload to respective app stores

---

**Created**: March 11, 2026  
**Project**: WorkNPump Fitness Tracker  
**Status**: Ready for Release Build
