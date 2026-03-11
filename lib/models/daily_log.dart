import 'food.dart';

// Model for a single day's food logging
class DailyLog {
  final String id;
  final DateTime date;
  final List<FoodEntry> foodEntries;

  DailyLog({
    required this.id,
    required this.date,
    required this.foodEntries,
  });

  // Calculate total macros for the day
  double get totalProtein => 
    foodEntries.fold(0, (sum, entry) => sum + entry.protein);
  
  double get totalCarbs => 
    foodEntries.fold(0, (sum, entry) => sum + entry.carbs);
  
  double get totalFats => 
    foodEntries.fold(0, (sum, entry) => sum + entry.fat);
  
  double get totalCalories => 
    foodEntries.fold(0, (sum, entry) => sum + entry.calories);

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'foodEntries': foodEntries.map((e) => e.toJson()).toList(),
  };

  // Create from JSON
  factory DailyLog.fromJson(Map<String, dynamic> json) => DailyLog(
    id: json['id'] as String,
    date: DateTime.parse(json['date'] as String),
    foodEntries: (json['foodEntries'] as List)
        .map((e) => FoodEntry.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

// Represents a food entry in a daily log (includes quantity)
class FoodEntry {
  final String id;
  final Food food;
  final double quantity; // multiplier for serving size (e.g., 1.5 = 1.5x serving)
  final DateTime loggedAt;

  FoodEntry({
    required this.id,
    required this.food,
    required this.quantity,
    required this.loggedAt,
  });

  double get protein => food.protein * quantity;
  double get carbs => food.carbs * quantity;
  double get fat => food.fat * quantity;
  double get calories => food.calories * quantity;

  Map<String, dynamic> toJson() => {
    'id': id,
    'food': food.toJson(),
    'quantity': quantity,
    'loggedAt': loggedAt.toIso8601String(),
  };

  factory FoodEntry.fromJson(Map<String, dynamic> json) => FoodEntry(
    id: json['id'] as String,
    food: Food.fromJson(json['food'] as Map<String, dynamic>),
    quantity: (json['quantity'] as num).toDouble(),
    loggedAt: DateTime.parse(json['loggedAt'] as String),
  );
}
