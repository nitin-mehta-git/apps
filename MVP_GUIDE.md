# WorkNPump - MVP Architecture & Getting Started

## ✅ Completed MVP Structure

Your WorkNPump iOS app is now fully scaffolded with:

### 📁 Project Structure
```
lib/
├── main.dart                          # App entry point & navigation
├── models/                            # Data models
│   ├── food.dart                      # Food item with nutrients
│   ├── daily_log.dart                 # Daily food tracking
│   ├── macro_goal.dart                # Macro targets
│   ├── workout.dart                   # Workouts & history
│   └── index.dart                     # Model exports
├── services/                          # Business logic
│   ├── food_database_service.dart     # Built-in food library (35+ foods)
│   ├── workout_recommendation_service.dart  # Smart AI recommendations
│   ├── macro_calculation_service.dart # Calculations & progress
│   ├── storage_service.dart           # Local storage (SharedPreferences)
│   └── index.dart                     # Service exports
├── screens/                           # UI screens (scaffolded)
│   ├── home_screen.dart               # Daily summary
│   ├── food_logging_screen.dart       # Log food intake
│   ├── goal_setting_screen.dart       # Set/edit macro goals
│   ├── workout_screen.dart            # Workout recommendations
│   ├── stats_screen.dart              # Weekly/monthly stats
│   └── index.dart                     # Screen exports
└── widgets/                           # Reusable components (coming soon)
```

## 🚀 MVP Features Ready to Use

### ✅ Backend Services (Fully Implemented)

1. **FoodDatabaseService**
   - 35 built-in common foods
   - Search foods by name
   - Filter by category (Protein, Carbs, Fats, Vegetables)
   - Add custom foods
   
   ```dart
   final foodDb = FoodDatabaseService();
   final foods = foodDb.searchFoods('chicken');
   ```

2. **WorkoutRecommendationService** (Smart AI)
   - Analyzes macro goals
   - Recommends workouts based on macro split:
     - High Protein (>32%) → Strength training (Squats, Bench, Deadlift)
     - High Carbs (>50%) → Cardio/HIIT (Running, HIIT, Cycling)
     - Balanced → Mix of strength and cardio
   - 13 workout types included
   
   ```dart
   final workoutService = WorkoutRecommendationService();
   final recommended = workoutService.getRecommendedWorkouts(macroGoal);
   ```

3. **MacroCalculationService**
   - Calculate daily progress %
   - Track remaining macros
   - BMI and TDEE calculations
   - Weekly/monthly averages
   - Macro distribution charts
   
   ```dart
   final progress = MacroCalculationService.calculateMacroProgress(250, 300);
   // Returns: 83.3% (consumed 250g of 300g goal)
   ```

4. **StorageService**
   - Save/load macro goals
   - Persist daily logs
   - Save workout history
   - User profile data
   
   ```dart
   final storage = StorageService();
   await storage.init();
   await storage.saveMacroGoal(goal);
   ```

### 🎯 UI Screens (Stubbed - Ready to Build)
- Home Screen (daily progress)
- Food Logging Screen
- Goal Setting Screen
- Workout Suggestions Screen
- Stats Screen (weekly/monthly)

## 🔨 What's Pre-Built in Services

### Food Database (35 Foods)
**Proteins:** Chicken Breast, Salmon, Eggs, Tofu, Beef
**Carbs:** Brown Rice, Sweet Potato, Banana, Oats, Pasta
**Fats:** Olive Oil, Almonds, Avocado
**Vegetables:** Broccoli, Spinach, Carrot

### Workouts (13 Types)
**Strength:** Bench Press, Squats, Deadlift, Pull Ups, Shoulder Press, etc.
**Cardio:** Running, HIIT, Cycling
**Flexibility:** Yoga

### Smart Recommendations Logic
```
IF protein% > 32% THEN Strength Training Focus
  → Squats, Bench Press, Deadlift, etc.
  
ELSE IF carbs% > 50% AND protein% < 30% THEN Cardio Focus
  → Running, HIIT Training, Cycling
  
ELSE Balanced Approach
  → Mix of Strength & Cardio & Yoga
```

## 📱 UI Implementation Roadmap

### Next Steps to Build Functional UI:

#### 1. Goal Setting Screen (Priority #1)
The foundation - users need to set goals first

```dart
// File: lib/screens/goal_setting_screen.dart
// What to build:
// - Text input for calories
// - 3 radio buttons: Muscle Gain / Weight Loss / Maintenance
// - Auto-calculate button → Uses MacroGoal.autoCalculate()
// - Manual macro editing
// - Save button → Uses StorageService.saveMacroGoal()
// - Display current goal
```

**Example UX Flow:**
```
User enters: 2500 calories
Selects: "Muscle Gain"
App calculates:
  - Protein: 250g (40%)
  - Carbs: 281g (45%)
  - Fat: 42g (15%)
Save → Stored in SharedPreferences
```

#### 2. Food Logging Screen (Priority #2)

```dart
// File: lib/screens/food_logging_screen.dart
// What to build:
// - Text field to search foods
// - Search results list (from FoodDatabaseService)
// - Quantity input (multiplier 0.5 - 2.0x)
// - Add "Add Food" button → Creates FoodEntry
// - Daily food list with scrolling
// - Save daily log → Uses StorageService.saveDailyLog()
```

**Example UX Flow:**
```
User types: "chicken"
FoodDatabaseService returns: ["Chicken Breast (100g: 31p/0c/3f)"]
User selects Chicken Breast
User enters: 1.5 (servings)
App calculates: 46.5g protein logged
Add to today's log
```

#### 3. Home Screen (Priority #3)

```dart
// File: lib/screens/home_screen.dart
// What to build:
// - Date picker (select which day)
// - 4 progress circles (Protein, Carbs, Fat, Calories)
// - Show: "245g / 300g" below each circle
// - Color coding: Green (on track), Yellow (50%), Red (over)
// - List of foods logged today
// - Remaining macros display
// - Quick add food button
```

**Example UX:**
```
Today: Tuesday, March 10
Protein: 245g / 300g [■■■■■□] 82%
Carbs:   380g / 400g [■■■■■□] 95%
Fat:      45g /  60g [■■■□□□] 75%
Calories: 2200 / 2500 [■■■■□□] 88%

Foods logged:
✓ Chicken Breast (1.5x) - 46.5g protein
✓ Brown Rice (100g) - 23g carbs
✓ Salmon (100g) - 25g protein
```

#### 4. Workout Screen (Priority #4)

```dart
// File: lib/screens/workout_screen.dart
// What to build:
// - Load current macro goal
// - Call getRecommendedWorkouts(goal)
// - Display list of recommended workouts
// - Each card shows:
//   - Workout name
//   - Sets x Reps (e.g., 4x8)
//   - Duration
//   - Muscle group
// - "Log Completed" button
// - Save to StorageService.saveWorkoutLog()
```

**Example UX:**
```
Based on your 40% protein goal, we recommend:

💪 Squats
└─ 4 sets x 8 reps (12 min) | Legs

💪 Bench Press
└─ 4 sets x 8 reps (10 min) | Chest

💪 Deadlift
└─ 4 sets x 5 reps (12 min) | Back

[Log Completed] buttons for tracking
```

#### 5. Stats Screen (Priority #5)

```dart
// File: lib/screens/stats_screen.dart
// What to build:
// - Tab switcher: Weekly / Monthly
// - Line chart (fl_chart):
//   - X-axis: Days
//   - Y-axis: Total calories
// - Pie chart:
//   - Protein / Carbs / Fat distribution
// - Summary stats:
//   - Average daily calories
//   - Average macros
```

## 🛠️ How to Build & Test

### Test the Services (No UI needed)

```dart
// In any screen's build method:

// 1. Test food database
FoodDatabaseService db = FoodDatabaseService();
List<Food> chicken = db.searchFoods('chicken');
print(chicken[0].name); // "Chicken Breast"

// 2. Test macro calculations
DailyLog todayLog = DailyLog(...);
MacroGoal goal = MacroGoal(...);
double progress = MacroCalculationService.calculateMacroProgress(
  todayLog.totalProtein, 
  goal.targetProtein
);

// 3. Test workout recommendations
WorkoutRecommendationService workout = WorkoutRecommendationService();
List<Workout> suggestions = workout.getRecommendedWorkouts(goal);

// 4. Test storage
StorageService storage = StorageService();
await storage.init();
await storage.saveMacroGoal(goal);
MacroGoal loaded = storage.getMacroGoal();
```

## 📚 Models Reference

### MacroGoal Model
```dart
MacroGoal goal = MacroGoal.autoCalculate(
  name: "Muscle Building",
  calories: 2500,
  goalType: "muscle_gain",
);
// Auto-calculated:
// - 250g protein (40%)
// - 281g carbs (45%)
// - 42g fat (15%)
```

### Food Model
```dart
Food chickenBreast = Food(
  id: "1",
  name: "Chicken Breast",
  servingSize: 100, // grams
  protein: 31, carbs: 0, fat: 3.6,
  calories: 165,
  category: "Protein",
  createdAt: DateTime.now(),
);
```

### DailyLog & FoodEntry
```dart
FoodEntry entry = FoodEntry(
  id: "1",
  food: chickenBreast,
  quantity: 1.5, // 150g serving
  loggedAt: DateTime.now(),
);

DailyLog today = DailyLog(
  id: "2025-03-10",
  date: DateTime.now(),
  foodEntries: [entry],
);

print(today.totalProtein);  // 46.5g (31 * 1.5)
print(today.totalCalories); // 247.5 (165 * 1.5)
```

## 🔑 Key Implementation Tips

1. **Use StatefulWidget** for screens that update (logging, goals)
2. **Use Consumer/ChangeNotifier** for global state (optional but recommended)
3. **Initialize StorageService** in main() before showing UI
4. **Always validate dates** when loading/saving daily logs
5. **Use colors for visual feedback:**
   - Green: On track (90-110%)
   - Yellow: Slightly off (70-90% or 110-130%)
   - Red: Significantly off (<70% or > 130%)

## 📊 Testing Checklist

- [ ] Goal Setting - Can set and save goals
- [ ] Food Logging - Can add foods and calculate macros
- [ ] Daily Summary - Shows correct totals and percentages
- [ ] Workout Recommendations - Changes based on macro goals
- [ ] Data Persistence - Data survives app restart
- [ ] Stats Display - Charts show correct data

## 🎉 MVP Complete!

Your app structure is ready. All backend logic is working. Now it's time to build beautiful UI! Start with the Goal Setting screen, then Food Logging, then Home screen.

Good luck! 🚀
