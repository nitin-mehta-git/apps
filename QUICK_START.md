# WorkNPump - Quick Reference

## 🎯 What You Have

A complete Flutter iOS app MVP with:
- **5 Smart Services** - Food database, Workout AI, Macro calculations, Storage
- **4 Data Models** - Foods, Daily logs, Goals, Workouts
- **5 UI Screens** - Ready for you to build
- **Smart Recommendations** - AI algorithm built into WorkoutRecommendationService

## 🚀 Test It Right Now

```bash
cd C:\my_ios_app
flutter run -d chrome  # Run on web to test
```

## 📂 File Locations

| What | Where |
|------|-------|
| Main App | `lib/main.dart` |
| Food Database | `lib/services/food_database_service.dart` |
| Workout AI | `lib/services/workout_recommendation_service.dart` |
| Macro Calculations | `lib/services/macro_calculation_service.dart` |
| Data Storage | `lib/services/storage_service.dart` |
| Home Screen | `lib/screens/home_screen.dart` |
| Food Logging | `lib/screens/food_logging_screen.dart` |
| Goal Setting | `lib/screens/goal_setting_screen.dart` |
| Workouts | `lib/screens/workout_screen.dart` |
| Stats | `lib/screens/stats_screen.dart` |

## 🧠 Smart Workout Recommendation Algorithm

Your app has AI-powered recommendations!

```
HIGH PROTEIN DIET (>32% protein)
  ↓ Recommends STRENGTH TRAINING
  ├─ Squats, Bench Press, Deadlift
  ├─ Pull Ups, Shoulder Press
  └─ Plus light cardio (Running)

HIGH CARB DIET (>50% carbs, <30% protein)
  ↓ Recommends CARDIO
  ├─ Running, HIIT, Cycling
  └─ Plus light strength

BALANCED DIET
  ↓ Recommends MIX
  ├─ Strength: Squats, Bench, Deadlifts
  ├─ Cardio: Running, HIIT
  └─ Flexibility: Yoga
```

## 💾 What's Saved Where

- **MacroGoals** → SharedPreferences (device storage)
- **Daily Logs** → SharedPreferences (device storage)
- **Workout History** → SharedPreferences (device storage)
- **User Info** → SharedPreferences (device storage)

*Future: Add Firebase Cloud Firestore for syncing*

## 📈 Features Built-In

✅ 35 pre-loaded foods
✅ 13 workout types
✅ BMI calculator
✅ TDEE calculator (calories needed)
✅ Macro percentage calculations
✅ Daily/weekly/monthly stats
✅ Auto-calculate macros from calories
✅ Smart workout recommendations
✅ Progress tracking
✅ Local data persistence

## 🎨 Next Steps (Recommended Order)

1. **Goal Setting Screen** - User sets macro targets first
2. **Food Logging Screen** - User logs daily food
3. **Home Screen** - Show daily progress
4. **Workout Screen** - Display AI recommendations
5. **Stats Screen** - Weekly/monthly charts

## 🐛 Debug Services

Test any service in the Dart console:

```dart
// Test food database
print(FoodDatabaseService().searchFoods('chicken'));

// Test macro goals
var goal = MacroGoal.autoCalculate(
  name: "Test",
  calories: 2000,
  goalType: "muscle_gain",
);
print(goal.targetProtein); // Should be ~200g

// Test recommendations
var recommendations = WorkoutRecommendationService()
  .getRecommendedWorkouts(goal);
print(recommendations.map((w) => w.name)); // Strength workouts
```

## 📱 Build for iOS (When Ready)

```bash
# On your Mac:
cd my_ios_app
flutter pub get
flutter build ios --release
# Opens Xcode for final deployment
```

## 🎁 Bonus Features Already Built

- Auto-calculate macros from TDEE
- BMI category classification
- Weekly/monthly averages
- Macro distribution (pie chart data)
- Progress percentage calculations
- Meal planning data structures

---

**Ready to build the UI? Start with `lib/screens/goal_setting_screen.dart`!**
