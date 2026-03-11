// Food model representing a food item with nutritional information
class Food {
  final String id;
  final String name;
  final double servingSize; // in grams
  final double protein; // in grams
  final double carbs; // in grams
  final double fat; // in grams
  final double calories;
  final String category; // e.g., "Protein", "Vegetable", "Grain"
  final DateTime createdAt;

  Food({
    required this.id,
    required this.name,
    required this.servingSize,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.calories,
    required this.category,
    required this.createdAt,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'servingSize': servingSize,
    'protein': protein,
    'carbs': carbs,
    'fat': fat,
    'calories': calories,
    'category': category,
    'createdAt': createdAt.toIso8601String(),
  };

  // Create from JSON
  factory Food.fromJson(Map<String, dynamic> json) => Food(
    id: json['id'] as String,
    name: json['name'] as String,
    servingSize: (json['servingSize'] as num).toDouble(),
    protein: (json['protein'] as num).toDouble(),
    carbs: (json['carbs'] as num).toDouble(),
    fat: (json['fat'] as num).toDouble(),
    calories: (json['calories'] as num).toDouble(),
    category: json['category'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}
