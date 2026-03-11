# Android Build Step-by-Step Guide

## Quick Summary
Your app is **fully functional** and ready to build. Follow these steps to create release APK for Android.

---

## Step 1: Verify Android Studio Installation
1. Open Android Studio
2. Go to **Tools → SDK Manager**
3. Verify you have:
   - ✓ Android SDK Platform (API 31+)
   - ✓ Android SDK Build-tools (31+)
   - ✓ Android Emulator (optional)

---

## Step 2: Set Environment Variables

### On Windows, use Command Prompt (Administrator):

```cmd
:: Find Android SDK path
where android.bat

:: This should show: C:\Users\<YourUsername>\AppData\Local\Android\Sdk\tools\android.bat

:: Set environment variables (one-time setup)
setx ANDROID_HOME "C:\Users\<YourUsername>\AppData\Local\Android\Sdk"
setx PATH "%PATH%;C:\Program Files\Android\Android Studio\jre\bin"
```

### Verify it worked:
```cmd
echo %ANDROID_HOME%
java -version
```

---

## Step 3: Build the APK

### From Command Prompt or PowerShell:

```bash
cd c:\my_ios_app

# Accept licenses (you may need to type 'y' multiple times)
flutter doctor --android-licenses

# Clean and prepare
flutter clean
flutter pub get

# Build Release APK
flutter build apk --release
```

### Build Output
When successful, you'll see:
```
✓ Build complete: 2 hours       
Built build\app\outputs\flutter-apk\app-release.apk (45.6 MB).
```

---

## Step 4: Get Your APK

Location: `c:\my_ios_app\build\app\outputs\flutter-apk\app-release.apk`

---

## Step 5: Test on Device

### Option A: Via ADB (Android Debug Bridge)
```bash
# Install on connected device
adb install build\app\outputs\flutter-apk\app-release.apk

# Or with Android Studio
flutter install
```

### Option B: Via Android Studio
1. Connect Android phone or start emulator
2. Run: `flutter run --release`

---

## Step 6: Distribute

### For Testing/Personal Use
- Share APK file directly via email/drive
- Users can install: Settings → Apps → Install from unknown source

### For Google Play Store
```bash
# Build AAB instead (required for Play Store)
flutter build appbundle --release

# Output: build\app\outputs\bundle\release\app-release.aab
```

Then submit to Google Play Console.

---

## Troubleshooting

### Error: No Android SDK found
```
Solution: The path to Android SDK is wrong
1. Open Android Studio
2. Go to Tools → SDK Manager
3. Copy the Android SDK Location
4. Update ANDROID_HOME to match
```

### Error: JAVA_HOME not set
```
Solution: Explicit Java path
setx JAVA_HOME "C:\Program Files\Android\Android Studio\jre"
```

### Error: gradle or Permission denied
```
Solution: Clean and retry
flutter clean
flutter pub get
flutter build apk --release
```

### Build takes forever
- First build is slow (2-5 hours possible)
- Subsequent builds are faster
- Internet connection needed for dependencies

---

## What You Get

### app-release.apk
- **Size**: ~45 MB
- **Type**: Complete app package
- **Install**: Direct on Android device
- **Distribution**: Google Play Store, direct APK share

### app-release.aab  
- **Size**: ~30 MB
- **Type**: Android App Bundle
- **Install**: Only via Play Store
- **Distribution**: Mandatory for Play Store listings

---

## App Store Submission (Google Play)

1. Create developer account ($25 one-time)
2. Go to Google Play Console
3. Create new app
4. Fill in:
   - App name: WorkNPump
   - Category: Health & Fitness
   - Description (see BUILD_GUIDE.md)
5. Upload AAB file
6. Configure:
   - Privacy policy
   - App rating
   - Content rating
7. Submit for review (1-3 hours typical)

---

## Support

If build fails, check:
1. `flutter doctor` output
2. Error messages in build output
3. Android SDK Manager - do you have required API levels?
4. Java version: `java -version`

Run this to diagnose:
```bash
flutter doctor -v
```

---

**Generated**: March 11, 2026
**App**: WorkNPump Fitness Tracker  
**Status**: Ready for Release Build
