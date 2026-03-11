# WorkNPump - Fitness & Nutrition Tracking App

A modern Flutter application for tracking fitness goals, logging meals, monitoring macronutrients, and visualizing workout progress.

## Features

✨ **Core Features:**
- 💪 **Goal Setting** - Set personalized daily macro targets (protein, carbs, fats, calories)
- 🍽️ **Food Logging** - Log meals with automatic macro calculations
- 📊 **Progress Tracking** - Visual macro progress circles showing daily consumption vs targets
- 🏆 **Workout Tracking** - Log and track your workouts
- 📈 **Statistics Dashboard** - View detailed progress charts and analytics
- 💾 **Local Storage** - All data stored securely on your device using SharedPreferences and SQLite

## Tech Stack

- **Framework:** Flutter 3.24.0
- **Language:** Dart 3.5.0
- **Database:** SQLite (via sqflite)
- **Local Storage:** SharedPreferences
- **Charts:** FL Chart
- **Design:** Material 3 with custom blue theme

## Prerequisites

Before running the app, ensure you have the following installed:

### 1. Flutter SDK
- Download from: https://flutter.dev/docs/get-started/install
- Add Flutter to your PATH
- Verify installation:
  ```bash
  flutter doctor
  ```

### 2. Android Studio (for Android development)
- Download from: https://developer.android.com/studio
- Install Android SDK (API 31 or higher recommended)
- Set up Android emulator via Device Manager

### 3. Java Development Kit (JDK)
- Android Studio includes JBR (Java Build Runtime) at:
  ```
  C:\Program Files\Android\Android Studio\jbr
  ```

### 4. Git
- For cloning and pushing code
- Download from: https://git-scm.com/download

## Installation & Setup

### Step 1: Clone the Repository
```bash
git clone https://github.com/nitin-mehta-git/apps.git
cd apps
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Configure Java Environment (Windows)
Set the Java home environment variable:
```powershell
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
```

### Step 4: Start an Android Emulator
Option A - Using Android Studio:
1. Open Android Studio
2. Click **Tools → Device Manager**
3. Click **Create Device** (if needed)
4. Click the **Play button** to launch your emulator
5. Wait 2-3 minutes for it to fully boot

Option B - Command line:
```bash
emulator -avd Pixel6 -no-snapshot-load
```
(Replace "Pixel6" with your emulator name)

## Running the App

### Development Mode
```bash
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
flutter run
```

### Release Build
```bash
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/apk/release/app-release.apk`

## Project Structure

```
.
├── lib/
│   ├── main.dart                 # App entry point & navigation
│   ├── screens/                  # UI screens
│   │   ├── home_screen.dart
│   │   ├── goal_setting_screen.dart
│   │   ├── food_logging_screen.dart
│   │   ├── workout_screen.dart
│   │   └── stats_screen.dart
│   ├── models/                   # Data models
│   │   ├── macro_goal.dart
│   │   ├── daily_log.dart
│   │   ├── food.dart
│   │   └── workout.dart
│   ├── services/                 # Business logic
│   │   ├── storage_service.dart
│   │   ├── food_database_service.dart
│   │   └── macro_calculation_service.dart
│   └── widgets/                  # Reusable widgets
├── android/                      # Android-specific code
├── ios/                          # iOS-specific code (future)
├── pubspec.yaml                  # Dependencies
└── README.md                     # This file
```

## Usage Guide

### 1. **Setting Your First Goal**
- Tap the **Goals** tab (track_changes icon)
- Enter your goal name and daily macro targets
- Use "Auto Calculate" for quick setup based on calories
- Save your goal

### 2. **Logging Food**
- Tap the **Food** tab (restaurant icon)
- Search for a food item from the built-in database
- Enter quantity
- Your macros are automatically calculated
- Food is logged to today's date

### 3. **Viewing Progress**
- Home screen shows circular progress indicators for each macro
- Green = on target (90-110%)
- Yellow = close (70-130%)
- Red = off track

### 4. **Tracking Workouts**
- Tap the **Workouts** tab (fitness_center icon)
- Log your exercises and duration
- Track your training progress over time

### 5. **Analyzing Statistics**
- Tap the **Stats** tab (bar_chart icon)
- View charts and trends
- Monitor your progress

## Troubleshooting

### Black Screen on App Startup
**Solution:** This was caused by Java/Gradle incompatibility. We've fixed this by:
1. Setting `JAVA_HOME` to Android Studio's JBR
2. Using Gradle 8.9 compatible with Java 21
3. Adding non-blocking initialization

Always run with JAVA_HOME set:
```powershell
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
```

### Build Fails with "SDK Build-Tools Not Found"
**Solution:** Install missing SDK components:
```bash
flutter doctor
flutter pub get
flutter clean
```

### Emulator Won't Connect
**Solution:** 
1. Restart the emulator
2. Use ADB to verify connection:
   ```bash
   adb devices
   ```
3. Reconnect manually:
   ```bash
   adb disconnect
   adb connect localhost:5555
   ```

### App Crashes on Startup
**Solution:** Clear app data and rebuild:
```bash
flutter clean
flutter pub get
flutter run
```

## Development Tips

### Hot Reload
While running `flutter run`, press `r` to hot reload changes without restarting the app.

### Hot Restart
Press `R` to restart the entire app (useful for state changes).

### View Logs
The app includes comprehensive logging:
- `[INIT]` - Initialization messages
- `[HomeScreen]` - Screen-specific logs
- `[ERROR]` - Error messages

Check the console output for debug information.

### Enable Debug Mode
```bash
flutter run -v
```

## Contributing

To contribute to WorkNPump:
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit changes: `git commit -m "Add your feature"`
4. Push to branch: `git push origin feature/your-feature`
5. Submit a pull request

## Known Limitations (Beta)

- iOS support coming soon
- Food database is limited to MVP foods (expandable)
- No cloud sync (local storage only)
- No user authentication yet

## Future Enhancements

🎯 **Planned Features:**
- Cloud backup & sync
- Social sharing
- Advanced meal planning
- Integration with fitness wearables
- Custom exercise library
- Meal recommendations based on goals
- Grocery list generation

## License

This project is open source and available under the MIT License.

## Support

For issues, questions, or feature requests:
1. Check existing issues on GitHub
2. Create a new issue with detailed description
3. Include your environment (OS, Flutter version, device)

## Contact

- **Repository:** https://github.com/nitin-mehta-git/apps
- **Email:** nitin.mehta@example.com (update with your email)

---

**Happy tracking! 💪**

Made with ❤️ using Flutter
