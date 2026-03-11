// Model for workout exercises
class Workout {
  final String id;
  final String name; // e.g., "Bench Press"
  final String description;
  final String muscleGroup; // e.g., "Chest", "Legs", "Back"
  final String difficulty; // "Beginner", "Intermediate", "Advanced"
  final int recommendedSets;
  final int recommendedReps;
  final int estimatedDurationMinutes;
  final String category; // "Strength", "Cardio", "Flexibility"
  final DateTime createdAt;

  Workout({
    required this.id,
    required this.name,
    required this.description,
    required this.muscleGroup,
    required this.difficulty,
    required this.recommendedSets,
    required this.recommendedReps,
    required this.estimatedDurationMinutes,
    required this.category,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'muscleGroup': muscleGroup,
    'difficulty': difficulty,
    'recommendedSets': recommendedSets,
    'recommendedReps': recommendedReps,
    'estimatedDurationMinutes': estimatedDurationMinutes,
    'category': category,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    muscleGroup: json['muscleGroup'] as String,
    difficulty: json['difficulty'] as String,
    recommendedSets: json['recommendedSets'] as int,
    recommendedReps: json['recommendedReps'] as int,
    estimatedDurationMinutes: json['estimatedDurationMinutes'] as int,
    category: json['category'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}

// Model for daily workout log/history
class WorkoutLog {
  final String id;
  final Workout workout;
  final DateTime completedAt;
  final int setsCompleted;
  final int repsCompleted;
  final int durationMinutes;
  final double weight; // in kg/lbs

  WorkoutLog({
    required this.id,
    required this.workout,
    required this.completedAt,
    required this.setsCompleted,
    required this.repsCompleted,
    required this.durationMinutes,
    required this.weight,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'workout': workout.toJson(),
    'completedAt': completedAt.toIso8601String(),
    'setsCompleted': setsCompleted,
    'repsCompleted': repsCompleted,
    'durationMinutes': durationMinutes,
    'weight': weight,
  };

  factory WorkoutLog.fromJson(Map<String, dynamic> json) => WorkoutLog(
    id: json['id'] as String,
    workout: Workout.fromJson(json['workout'] as Map<String, dynamic>),
    completedAt: DateTime.parse(json['completedAt'] as String),
    setsCompleted: json['setsCompleted'] as int,
    repsCompleted: json['repsCompleted'] as int,
    durationMinutes: json['durationMinutes'] as int,
    weight: (json['weight'] as num).toDouble(),
  );
}
