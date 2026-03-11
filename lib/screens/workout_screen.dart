import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/index.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  late StorageService _storage;
  late WorkoutRecommendationService _workoutService;
  
  MacroGoal? _goal;
  List<Workout> _recommendations = [];
  String _selectedCategory = 'All';
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _storage = StorageService();
    _workoutService = WorkoutRecommendationService();
    _loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadData();
  }

  void _loadData() async {
    await _storage.init();
    
    final goal = _storage.getMacroGoal();
    setState(() {
      _goal = goal;
      if (goal != null) {
        _recommendations = _workoutService.getRecommendedWorkouts(goal);
      }
    });
  }

  Future<void> _logWorkout(Workout workout) async {
    final controller = TextEditingController();
    final repsController = TextEditingController();
    final durationController = TextEditingController();
    final weightController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Log ${workout.name}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Sets (${workout.recommendedSets})',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: repsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Reps (${workout.recommendedReps})',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: durationController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Duration minutes (${workout.estimatedDurationMinutes})',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: weightController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Weight (kg) - optional',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final sets = int.tryParse(controller.text) ?? workout.recommendedSets;
              final reps = int.tryParse(repsController.text) ?? workout.recommendedReps;
              final duration = int.tryParse(durationController.text) ?? workout.estimatedDurationMinutes;
              final weight = double.tryParse(weightController.text) ?? 0.0;

              const uuid = Uuid();
              final log = WorkoutLog(
                id: uuid.v4(),
                workout: workout,
                completedAt: DateTime.now(),
                setsCompleted: sets,
                repsCompleted: reps,
                durationMinutes: duration,
                weight: weight,
              );

              await _storage.saveWorkoutLog(log);

              if (mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${workout.name} logged successfully!'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text('Log'),
          ),
        ],
      ),
    );
  }

  List<Workout> _filterWorkouts() {
    if (_selectedCategory == 'All') {
      return _recommendations;
    }
    return _recommendations.where((w) => w.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_goal == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fitness_center,
              size: 64,
              color: Theme.of(context).primaryColor.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'Set a goal to get\nworkout recommendations!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      );
    }

    final filteredWorkouts = _filterWorkouts();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              // Goal info
              Card(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Personalized for: ${_goal!.name}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                '${(_goal!.targetProtein * 4 / _goal!.targetCalories * 100).toStringAsFixed(0)}%',
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text('Protein', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(_goal!.targetCarbs * 4 / _goal!.targetCalories * 100).toStringAsFixed(0)}%',
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text('Carbs', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(_goal!.targetFat * 9 / _goal!.targetCalories * 100).toStringAsFixed(0)}%',
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text('Fat', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Recommendation explanation
              Card(
                color: Colors.blue.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _getRecommendationMessage(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Category filter
              Text(
                'Filter by Category',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ['All', 'Strength', 'Cardio', 'Flexibility'].map((category) {
                  final isSelected = _selectedCategory == category;
                  return FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Workouts list
              Text(
                'Recommended Workouts (${filteredWorkouts.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredWorkouts.length,
                itemBuilder: (context, index) {
                  final workout = filteredWorkouts[index];
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '💪 ${workout.name}',
                                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      workout.description,
                                      style: Theme.of(context).textTheme.bodySmall,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              Chip(
                                label: Text(workout.difficulty),
                                backgroundColor: _getDifficultyColor(workout.difficulty),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 16,
                            runSpacing: 8,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    '${workout.recommendedSets}x${workout.recommendedReps}',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text('Sets x Reps', style: Theme.of(context).textTheme.bodySmall),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    '${workout.estimatedDurationMinutes}m',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text('Duration', style: Theme.of(context).textTheme.bodySmall),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    workout.muscleGroup,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text('Target', style: Theme.of(context).textTheme.bodySmall),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.check_circle),
                              label: const Text('Log Completed'),
                              onPressed: () => _logWorkout(workout),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      );
  }

  String _getRecommendationMessage() {
    final proteinPercent = _goal!.targetProtein * 4 / _goal!.targetCalories * 100;
    final carbsPercent = _goal!.targetCarbs * 4 / _goal!.targetCalories * 100;

    if (proteinPercent > 32) {
      return 'Your high-protein diet is perfect for strength training! Focus on compound movements like squats, bench press, and deadlifts.';
    } else if (carbsPercent > 50 && proteinPercent < 30) {
      return 'Your high-carb diet is great for cardio! Include HIIT, running, and other endurance activities.';
    } else {
      return 'Your balanced macro split is perfect for a hybrid approach! Mix strength training with cardio and flexibility work.';
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return Colors.green.withOpacity(0.2);
      case 'intermediate':
        return Colors.orange.withOpacity(0.2);
      case 'advanced':
        return Colors.red.withOpacity(0.2);
      default:
        return Colors.grey.withOpacity(0.2);
    }
  }
}
