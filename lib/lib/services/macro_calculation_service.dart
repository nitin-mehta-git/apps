import '../models/daily_log.dart';
import '../models/macro_goal.dart';

class MacroCalculationService {
  
  /// Calculate progress percentage for a macro
  /// Returns 0-100 percentage
  static double calculateMacroProgress(
    double consumed,
    double target,
  ) {
    if (target == 0) return 0;
    return (consumed / target * 100).clamp(0, 200).toDouble();
  }

  /// Calculate remaining macros for the day
  static Map<String, double> calculateRemaining(
    DailyLog log,
    MacroGoal goal,
  ) {
    return {
      'protein': (goal.targetProtein - log.totalProtein).clamp(0, goal.targetProtein),
      'carbs': (goal.targetCarbs - log.totalCarbs).clamp(0, goal.targetCarbs),
      'fat': (goal.targetFat - log.totalFats).clamp(0, goal.targetFat),
      'calories': (goal.targetCalories - log.totalCalories).clamp(0, goal.targetCalories),
    };
  }

  /// Calculate progress percent for each macro
  static Map<String, double> calculateMacroProgressPercentages(
    DailyLog log,
    MacroGoal goal,
  ) {
    return {
      'protein': calculateMacroProgress(log.totalProtein, goal.targetProtein),
      'carbs': calculateMacroProgress(log.totalCarbs, goal.targetCarbs),
      'fat': calculateMacroProgress(log.totalFats, goal.targetFat),
      'calories': calculateMacroProgress(log.totalCalories, goal.targetCalories),
    };
  }

  /// Check if user is on track for the day
  /// Returns true if all macros are within 10% of target
  static bool isOnTrack(DailyLog log, MacroGoal goal) {
    final percentages = calculateMacroProgressPercentages(log, goal);
    
    return (percentages['protein'] ?? 0) >= 90 &&
        (percentages['protein'] ?? 0) <= 110 &&
        (percentages['carbs'] ?? 0) >= 90 &&
        (percentages['carbs'] ?? 0) <= 110 &&
        (percentages['fat'] ?? 0) >= 90 &&
        (percentages['fat'] ?? 0) <= 110;
  }

  /// Calculate BMI (Body Mass Index)
  /// weight: in kg, height: in cm
  static double calculateBMI(double weight, double height) {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  /// Calculate TDEE (Total Daily Energy Expenditure) using Mifflin-St Jeor equation
  /// age: in years, weight: in kg, height: in cm, gender: 'male' or 'female'
  /// activityLevel: 1.2 (sedentary), 1.375 (light), 1.55 (moderate), 1.725 (very active), 1.9 (extremely active)
  static double calculateTDEE({
    required int age,
    required double weight,
    required double height,
    required String gender,
    required double activityLevel,
  }) {
    double bmr;
    
    if (gender.toLowerCase() == 'male') {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }
    
    return bmr * activityLevel;
  }

  /// Get summary stats for a list of daily logs
  static Map<String, double> calculateAverageStats(List<DailyLog> logs) {
    if (logs.isEmpty) {
      return {
        'avgProtein': 0,
        'avgCarbs': 0,
        'avgFat': 0,
        'avgCalories': 0,
      };
    }

    double totalProtein = 0;
    double totalCarbs = 0;
    double totalFat = 0;
    double totalCalories = 0;

    for (var log in logs) {
      totalProtein += log.totalProtein;
      totalCarbs += log.totalCarbs;
      totalFat += log.totalFats;
      totalCalories += log.totalCalories;
    }

    return {
      'avgProtein': totalProtein / logs.length,
      'avgCarbs': totalCarbs / logs.length,
      'avgFat': totalFat / logs.length,
      'avgCalories': totalCalories / logs.length,
    };
  }

  /// Get weekly average from logs
  static List<DailyLog> getWeeklyLogs(List<DailyLog> logs) {
    final now = DateTime.now();
    final weekAgo = now.subtract(Duration(days: 7));
    
    return logs
        .where((log) => log.date.isAfter(weekAgo) && log.date.isBefore(now))
        .toList();
  }

  /// Get monthly average from logs
  static List<DailyLog> getMonthlyLogs(List<DailyLog> logs) {
    final now = DateTime.now();
    final monthAgo = DateTime(now.year, now.month - 1, now.day);
    
    return logs
        .where((log) => log.date.isAfter(monthAgo) && log.date.isBefore(now))
        .toList();
  }

  /// Calculate macro distribution (pie chart data)
  static Map<String, double> calculateMacroDistribution(DailyLog log) {
    final totalCalories = (log.totalProtein * 4) + 
                         (log.totalCarbs * 4) + 
                         (log.totalFats * 9);
    
    if (totalCalories == 0) {
      return {'protein': 0, 'carbs': 0, 'fat': 0};
    }

    return {
      'protein': (log.totalProtein * 4 / totalCalories * 100),
      'carbs': (log.totalCarbs * 4 / totalCalories * 100),
      'fat': (log.totalFats * 9 / totalCalories * 100),
    };
  }

  /// Get health status based on BMI
  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }
}
