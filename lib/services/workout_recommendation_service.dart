import 'package:uuid/uuid.dart';
import '../models/workout.dart';
import '../models/macro_goal.dart';

class WorkoutRecommendationService {
  static const _uuid = Uuid();

  // Complete workout library
  static final List<Workout> _workoutLibrary = [
    // Strength Training - Chest
    Workout(
      id: _uuid.v4(),
      name: 'Bench Press',
      description: 'Compound movement for chest development',
      muscleGroup: 'Chest',
      difficulty: 'Intermediate',
      recommendedSets: 4,
      recommendedReps: 8,
      estimatedDurationMinutes: 10,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'Push Ups',
      description: 'Bodyweight chest exercise',
      muscleGroup: 'Chest',
      difficulty: 'Beginner',
      recommendedSets: 3,
      recommendedReps: 15,
      estimatedDurationMinutes: 8,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    
    // Strength Training - Back
    Workout(
      id: _uuid.v4(),
      name: 'Deadlift',
      description: 'Full body compound movement focusing on back',
      muscleGroup: 'Back',
      difficulty: 'Advanced',
      recommendedSets: 4,
      recommendedReps: 5,
      estimatedDurationMinutes: 12,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'Pull Ups',
      description: 'Upper back and lat exercise',
      muscleGroup: 'Back',
      difficulty: 'Intermediate',
      recommendedSets: 4,
      recommendedReps: 8,
      estimatedDurationMinutes: 10,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    
    // Strength Training - Legs
    Workout(
      id: _uuid.v4(),
      name: 'Squats',
      description: 'Compound movement for leg development',
      muscleGroup: 'Legs',
      difficulty: 'Intermediate',
      recommendedSets: 4,
      recommendedReps: 8,
      estimatedDurationMinutes: 12,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'Leg Press',
      description: 'Machine-based leg exercise',
      muscleGroup: 'Legs',
      difficulty: 'Beginner',
      recommendedSets: 3,
      recommendedReps: 10,
      estimatedDurationMinutes: 10,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    
    // Strength Training - Shoulders
    Workout(
      id: _uuid.v4(),
      name: 'Shoulder Press',
      description: 'Overhead pressing movement',
      muscleGroup: 'Shoulders',
      difficulty: 'Intermediate',
      recommendedSets: 4,
      recommendedReps: 8,
      estimatedDurationMinutes: 10,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    
    // Strength Training - Arms
    Workout(
      id: _uuid.v4(),
      name: 'Barbell Curl',
      description: 'Bicep isolation exercise',
      muscleGroup: 'Biceps',
      difficulty: 'Beginner',
      recommendedSets: 3,
      recommendedReps: 10,
      estimatedDurationMinutes: 8,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'Tricep Dips',
      description: 'Tricep compound movement',
      muscleGroup: 'Triceps',
      difficulty: 'Intermediate',
      recommendedSets: 3,
      recommendedReps: 8,
      estimatedDurationMinutes: 8,
      category: 'Strength',
      createdAt: DateTime.now(),
    ),
    
    // Cardio
    Workout(
      id: _uuid.v4(),
      name: 'Running',
      description: 'Steady state cardio',
      muscleGroup: 'Full Body',
      difficulty: 'Beginner',
      recommendedSets: 1,
      recommendedReps: 20,
      estimatedDurationMinutes: 30,
      category: 'Cardio',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'HIIT Training',
      description: 'High intensity interval training',
      muscleGroup: 'Full Body',
      difficulty: 'Advanced',
      recommendedSets: 8,
      recommendedReps: 20,
      estimatedDurationMinutes: 20,
      category: 'Cardio',
      createdAt: DateTime.now(),
    ),
    Workout(
      id: _uuid.v4(),
      name: 'Cycling',
      description: 'Cardio on bicycle',
      muscleGroup: 'Legs',
      difficulty: 'Beginner',
      recommendedSets: 1,
      recommendedReps: 45,
      estimatedDurationMinutes: 45,
      category: 'Cardio',
      createdAt: DateTime.now(),
    ),
    
    // Flexibility
    Workout(
      id: _uuid.v4(),
      name: 'Yoga',
      description: 'Flexibility and balance training',
      muscleGroup: 'Full Body',
      difficulty: 'Beginner',
      recommendedSets: 1,
      recommendedReps: 60,
      estimatedDurationMinutes: 60,
      category: 'Flexibility',
      createdAt: DateTime.now(),
    ),
  ];

  /// Smart workout recommendations based on macro goals
  /// 
  /// Logic:
  /// - High protein goals (>30% of calories) → Strength training
  /// - High carbs (>50% of calories) → Cardio/HIIT
  /// - Balanced macros → Mix of strength and cardio
  List<Workout> getRecommendedWorkouts(MacroGoal goal) {
    List<Workout> recommendations = [];
    
    // Calculate macro percentages
    double proteinPercent = (goal.targetProtein * 4 / goal.targetCalories * 100);
    double carbsPercent = (goal.targetCarbs * 4 / goal.targetCalories * 100);
    double fatPercent = (goal.targetFat * 9 / goal.targetCalories * 100);

    // High Protein Goal (>32%) - Muscle Building
    if (proteinPercent > 32) {
      recommendations.addAll([
        // Priority: Compound strength movements
        _workoutLibrary.firstWhere((w) => w.name == 'Squats'),
        _workoutLibrary.firstWhere((w) => w.name == 'Bench Press'),
        _workoutLibrary.firstWhere((w) => w.name == 'Deadlift'),
        // Secondary: Isolation with lighter cardio
        _workoutLibrary.firstWhere((w) => w.name == 'Shoulder Press'),
        _workoutLibrary.firstWhere((w) => w.name == 'Pull Ups'),
        _workoutLibrary.firstWhere((w) => w.name == 'Running'),
      ]);
    }
    // High Carbs Goal (>50%) - Endurance/Cardio
    else if (carbsPercent > 50 && proteinPercent < 30) {
      recommendations.addAll([
        // Priority: Cardio and HIIT
        _workoutLibrary.firstWhere((w) => w.name == 'Running'),
        _workoutLibrary.firstWhere((w) => w.name == 'HIIT Training'),
        _workoutLibrary.firstWhere((w) => w.name == 'Cycling'),
        // Secondary: Light strength training
        _workoutLibrary.firstWhere((w) => w.name == 'Push Ups'),
        _workoutLibrary.firstWhere((w) => w.name == 'Yoga'),
      ]);
    }
    // Balanced Macros - Hybrid Approach
    else {
      recommendations.addAll([
        // Mix of strength and cardio
        _workoutLibrary.firstWhere((w) => w.name == 'Squats'),
        _workoutLibrary.firstWhere((w) => w.name == 'Running'),
        _workoutLibrary.firstWhere((w) => w.name == 'Bench Press'),
        _workoutLibrary.firstWhere((w) => w.name == 'HIIT Training'),
        _workoutLibrary.firstWhere((w) => w.name == 'Pull Ups'),
        _workoutLibrary.firstWhere((w) => w.name == 'Yoga'),
      ]);
    }

    return recommendations;
  }

  /// Get workouts by category
  List<Workout> getWorkoutsByCategory(String category) {
    return _workoutLibrary.where((w) => w.category == category).toList();
  }

  /// Get workouts by difficulty level
  List<Workout> getWorkoutsByDifficulty(String difficulty) {
    return _workoutLibrary.where((w) => w.difficulty == difficulty).toList();
  }

  /// Get workouts targeting specific muscle group
  List<Workout> getWorkoutsByMuscleGroup(String muscleGroup) {
    return _workoutLibrary.where((w) => w.muscleGroup == muscleGroup).toList();
  }

  /// Search workouts
  List<Workout> searchWorkouts(String query) {
    if (query.isEmpty) return _workoutLibrary;
    return _workoutLibrary
        .where((w) => w.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Get all available categories
  List<String> getAllCategories() {
    return _workoutLibrary.map((w) => w.category).toSet().toList();
  }

  /// Get all muscle groups
  List<String> getAllMuscleGroups() {
    return _workoutLibrary.map((w) => w.muscleGroup).toSet().toList();
  }
}
