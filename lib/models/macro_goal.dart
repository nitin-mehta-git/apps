// Model for macro goals/targets
class MacroGoal {
  final String id;
  final String name; // e.g., "Muscle Gain", "Weight Loss", "Maintenance"
  final double targetProtein; // grams per day
  final double targetCarbs; // grams per day
  final double targetFat; // grams per day
  final double targetCalories; // total per day
  final DateTime createdAt;
  final bool isActive;

  MacroGoal({
    required this.id,
    required this.name,
    required this.targetProtein,
    required this.targetCarbs,
    required this.targetFat,
    required this.targetCalories,
    required this.createdAt,
    this.isActive = true,
  });

  // Calculate macro percentages
  double get proteinPercentage => (targetProtein * 4 / targetCalories * 100).clamp(0, 100);
  double get carbsPercentage => (targetCarbs * 4 / targetCalories * 100).clamp(0, 100);
  double get fatPercentage => (targetFat * 9 / targetCalories * 100).clamp(0, 100);

  // Auto-calculate macros based on common ratios
  factory MacroGoal.autoCalculate({
    required String name,
    required double calories,
    required String goalType, // "muscle_gain", "weight_loss", "maintenance"
  }) {
    double protein, carbs, fat;

    switch (goalType.toLowerCase()) {
      case 'muscle_gain':
        // 40% protein, 45% carbs, 15% fat
        protein = (calories * 0.40) / 4;
        carbs = (calories * 0.45) / 4;
        fat = (calories * 0.15) / 9;
        break;
      case 'weight_loss':
        // 35% protein, 45% carbs, 20% fat
        protein = (calories * 0.35) / 4;
        carbs = (calories * 0.45) / 4;
        fat = (calories * 0.20) / 9;
        break;
      case 'maintenance':
      default:
        // 30% protein, 50% carbs, 20% fat
        protein = (calories * 0.30) / 4;
        carbs = (calories * 0.50) / 4;
        fat = (calories * 0.20) / 9;
        break;
    }

    return MacroGoal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      targetProtein: protein,
      targetCarbs: carbs,
      targetFat: fat,
      targetCalories: calories,
      createdAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'targetProtein': targetProtein,
    'targetCarbs': targetCarbs,
    'targetFat': targetFat,
    'targetCalories': targetCalories,
    'createdAt': createdAt.toIso8601String(),
    'isActive': isActive,
  };

  factory MacroGoal.fromJson(Map<String, dynamic> json) => MacroGoal(
    id: json['id'] as String,
    name: json['name'] as String,
    targetProtein: (json['targetProtein'] as num).toDouble(),
    targetCarbs: (json['targetCarbs'] as num).toDouble(),
    targetFat: (json['targetFat'] as num).toDouble(),
    targetCalories: (json['targetCalories'] as num).toDouble(),
    createdAt: DateTime.parse(json['createdAt'] as String),
    isActive: json['isActive'] as bool? ?? true,
  );
}
