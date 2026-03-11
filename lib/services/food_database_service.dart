import 'package:uuid/uuid.dart';
import '../models/food.dart';

class FoodDatabaseService {
  static const _uuid = Uuid();
  
  // Built-in food library (MVP version with common foods)
  static final List<Food> _foodLibrary = [
    // Proteins
    Food(
      id: _uuid.v4(),
      name: 'Chicken Breast',
      servingSize: 100,
      protein: 31,
      carbs: 0,
      fat: 3.6,
      calories: 165,
      category: 'Protein',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Salmon',
      servingSize: 100,
      protein: 25,
      carbs: 0,
      fat: 13,
      calories: 208,
      category: 'Protein',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Egg',
      servingSize: 50,
      protein: 6,
      carbs: 0.6,
      fat: 5,
      calories: 72,
      category: 'Protein',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Tofu',
      servingSize: 100,
      protein: 8,
      carbs: 1.6,
      fat: 5,
      calories: 76,
      category: 'Protein',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Beef',
      servingSize: 100,
      protein: 26,
      carbs: 0,
      fat: 15,
      calories: 250,
      category: 'Protein',
      createdAt: DateTime.now(),
    ),
    
    // Carbs
    Food(
      id: _uuid.v4(),
      name: 'Brown Rice',
      servingSize: 100,
      protein: 2.6,
      carbs: 23,
      fat: 0.9,
      calories: 111,
      category: 'Carbs',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Sweet Potato',
      servingSize: 100,
      protein: 1.6,
      carbs: 21,
      fat: 0.1,
      calories: 86,
      category: 'Carbs',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Banana',
      servingSize: 100,
      protein: 1.1,
      carbs: 23,
      fat: 0.3,
      calories: 89,
      category: 'Carbs',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Oats',
      servingSize: 50,
      protein: 5,
      carbs: 27,
      fat: 3,
      calories: 150,
      category: 'Carbs',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Pasta (cooked)',
      servingSize: 100,
      protein: 3.3,
      carbs: 25,
      fat: 0.3,
      calories: 131,
      category: 'Carbs',
      createdAt: DateTime.now(),
    ),
    
    // Fats
    Food(
      id: _uuid.v4(),
      name: 'Olive Oil',
      servingSize: 14,
      protein: 0,
      carbs: 0,
      fat: 14,
      calories: 119,
      category: 'Fats',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Almonds',
      servingSize: 28,
      protein: 6,
      carbs: 6,
      fat: 14,
      calories: 164,
      category: 'Fats',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Avocado',
      servingSize: 100,
      protein: 3,
      carbs: 9,
      fat: 15,
      calories: 160,
      category: 'Fats',
      createdAt: DateTime.now(),
    ),
    
    // Vegetables
    Food(
      id: _uuid.v4(),
      name: 'Broccoli',
      servingSize: 100,
      protein: 2.8,
      carbs: 7,
      fat: 0.4,
      calories: 34,
      category: 'Vegetable',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Spinach',
      servingSize: 100,
      protein: 2.7,
      carbs: 3.6,
      fat: 0.4,
      calories: 23,
      category: 'Vegetable',
      createdAt: DateTime.now(),
    ),
    Food(
      id: _uuid.v4(),
      name: 'Carrot',
      servingSize: 100,
      protein: 0.9,
      carbs: 10,
      fat: 0.2,
      calories: 41,
      category: 'Vegetable',
      createdAt: DateTime.now(),
    ),
  ];

  // Search foods by name
  List<Food> searchFoods(String query) {
    if (query.isEmpty) return _foodLibrary;
    
    return _foodLibrary
        .where((food) => food.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // Get foods by category
  List<Food> getFoodsByCategory(String category) {
    return _foodLibrary.where((food) => food.category == category).toList();
  }

  // Get all categories
  List<String> getAllCategories() {
    return _foodLibrary.map((food) => food.category).toSet().toList();
  }

  // Get a specific food by ID
  Food? getFoodById(String id) {
    try {
      return _foodLibrary.firstWhere((food) => food.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get all foods
  List<Food> getAllFoods() => _foodLibrary;

  // Add custom food to library
  Food addCustomFood({
    required String name,
    required double servingSize,
    required double protein,
    required double carbs,
    required double fat,
    required double calories,
    required String category,
  }) {
    final food = Food(
      id: _uuid.v4(),
      name: name,
      servingSize: servingSize,
      protein: protein,
      carbs: carbs,
      fat: fat,
      calories: calories,
      category: category,
      createdAt: DateTime.now(),
    );
    _foodLibrary.add(food);
    return food;
  }
}
