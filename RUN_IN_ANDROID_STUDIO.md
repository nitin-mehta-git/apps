# How to Run WorkNPump in Android Studio

## Quick Steps

Follow these steps to compile and test the app in Android Studio:

---

## Step 1: Open Android Studio

```bash
"C:\Program Files\Android\Android Studio\bin\studio64.exe"
```

Or click the Windows Start menu and search for "Android Studio"

---

## Step 2: Open the Project in Android Studio

1. **In Android Studio**: File → Open
2. **Browse to**: `c:\my_ios_app`
3. **Click Open**

Android Studio will automatically recognize it as a Flutter project.

---

## Step 3: Set Up an Android Emulator

If you don't have an emulator yet:

1. In Android Studio, click: **Tools → Device Manager**
2. Click **Create Device**
3. Choose a device (e.g., "Pixel 6")
4. Select an Android version (API 31 or higher recommended)
5. Name it (e.g., "Pixel6") and click **Finish**

---

## Step 4: Launch the Emulator

1. In **Device Manager**, find your emulator
2. Click the **Play button** (▶️) to start it
3. Wait for it to fully load (2-3 minutes)

---

## Step 5: Run the App in Android Studio

### Option A: Using Android Studio's Run Button
1. In Android Studio, click the green **Run** button (▶️) at the top
2. Or press **Shift + F10**
3. Select your running emulator when prompted

### Option B: Using Terminal
```bash
cd c:\my_ios_app

# This will automatically build and run on the emulator
flutter run
```

---

## Step 6: Test the App

Once the app launches on the emulator, you should see:

✅ **WorkNPump** app title
✅ **Home screen** with navigation tabs
✅ "No goals set yet!" message (goals tab)
✅ **5 navigation tabs**: Home, Food, Goals, Workouts, Stats

### Test Navigation
Click each tab to verify:
1. **Home** - Welcome/dashboard
2. **Food** - Add food items
3. **Goals** - Set macro goals (this is pre-filled)
4. **Workouts** - Workout tracking (stub - ready for implementation)
5. **Stats** - Statistics view (stub - ready for implementation)

---

## Troubleshooting

### Error: "No emulator found"
**Solution**: Create a new emulator in Device Manager (Step 3)

### Error: "Android SDK not found"
**Solution**:
1. Click **File → Settings**
2. Go to **Languages & Frameworks → Flutter**
3. Set Flutter SDK path to: `C:\src\flutter` (or where Flutter is installed)
4. Click **Android Studio → SDKs** - verify Android SDK path is set

### Error: "Installation failed"
**Solution**:
1. Restart the emulator:
   - Close and reopen from Device Manager
2. Clean the build:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

### Emulator runs very slowly
**Solution**: Enable KVM (Kernel Virtual Machine) acceleration if on Linux, or verify VT-x is enabled in BIOS on Windows

---

## Debugging Tips

### View App Console Output
- In Android Studio, find the **Logcat** panel (bottom)
- Filter by: `flutter` to see only app logs

### Hot Reload During Development
While the app is running, press **R** in the terminal to hot reload (changes without restart)

### Full App Restart
Press **Shift + R** to restart the full app

---

## Next Steps

Once the app is running successfully:

1. **Test all features**:
   - Navigate between screens
   - Try setting goals
   - Log food items
   - Check stats

2. **For production APK**:
   ```bash
   flutter build apk --release
   # Output: build\app\outputs\flutter-apk\app-release.apk
   ```

3. **For distribution**:
   - Upload to Google Play Console
   - Share APK directly with testers

---

## Project Structure in Android Studio

```
my_ios_app/
├── lib/
│   ├── main.dart              ← App entry point
│   ├── screens/               ← All UI screens
│   ├── services/              ← Data & business logic
│   └── models/                ← Data models
├── android/                   ← Native Android code
├── ios/                       ← Native iOS code
└── pubspec.yaml               ← Dependencies
```

You can edit any `.dart` file, save, and use **Hot Reload** (R) to see changes immediately!

---

## Performance Tips

- **First run**: Takes 2-5 minutes to compile
- **Subsequent runs**: 30-60 seconds
- **With hot reload**: Near instant (seconds)

---

## Still Having Issues?

Try this diagnostic:

```bash
cd c:\my_ios_app
flutter doctor
flutter doctor --android-licenses
```

These commands will show exactly what's misconfigured.

---

**Updated**: March 11, 2026
**Status**: Ready for Testing
