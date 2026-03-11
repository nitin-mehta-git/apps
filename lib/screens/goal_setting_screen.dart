import 'package:flutter/material.dart';
import '../models/index.dart';
import '../services/index.dart';

class GoalSettingScreen extends StatefulWidget {
  const GoalSettingScreen({super.key});

  @override
  State<GoalSettingScreen> createState() => _GoalSettingScreenState();
}

class _GoalSettingScreenState extends State<GoalSettingScreen> {
  late StorageService _storage;
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  final TextEditingController _proteinController = TextEditingController();
  final TextEditingController _carbsController = TextEditingController();
  final TextEditingController _fatController = TextEditingController();

  MacroGoal? _currentGoal;
  String _selectedGoalType = 'maintenance';
  bool _useAutoCalculate = true;

  @override
  void initState() {
    super.initState();
    _storage = StorageService();
    _loadCurrentGoal();
  }

  void _loadCurrentGoal() async {
    await _storage.init();
    final goal = _storage.getMacroGoal();
    setState(() {
      _currentGoal = goal;
      if (goal != null) {
        _nameController.text = goal.name;
        _caloriesController.text = goal.targetCalories.toStringAsFixed(0);
        _proteinController.text = goal.targetProtein.toStringAsFixed(1);
        _carbsController.text = goal.targetCarbs.toStringAsFixed(1);
        _fatController.text = goal.targetFat.toStringAsFixed(1);
      }
    });
  }

  void _autoCalculateMacros() {
    final calories = double.tryParse(_caloriesController.text);
    if (calories == null || calories <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid calories')),
      );
      return;
    }

    final goal = MacroGoal.autoCalculate(
      name: _selectedGoalType.replaceAll('_', ' ').toUpperCase(),
      calories: calories,
      goalType: _selectedGoalType,
    );

    setState(() {
      _proteinController.text = goal.targetProtein.toStringAsFixed(1);
      _carbsController.text = goal.targetCarbs.toStringAsFixed(1);
      _fatController.text = goal.targetFat.toStringAsFixed(1);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Macros auto-calculated!')),
    );
  }

  void _saveGoal() async {
    final name = _nameController.text.isEmpty ? 'My Goal' : _nameController.text;
    final calories = double.tryParse(_caloriesController.text);
    final protein = double.tryParse(_proteinController.text);
    final carbs = double.tryParse(_carbsController.text);
    final fat = double.tryParse(_fatController.text);

    if (calories == null || protein == null || carbs == null || fat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields with valid numbers')),
      );
      return;
    }

    final goal = MacroGoal(
      id: _currentGoal?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      targetProtein: protein,
      targetCarbs: carbs,
      targetFat: fat,
      targetCalories: calories,
      createdAt: _currentGoal?.createdAt ?? DateTime.now(),
      isActive: true,
    );

    await _storage.saveMacroGoal(goal);

    setState(() {
      _currentGoal = goal;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Goal saved successfully!')),
      );
    }
  }

  Widget _buildGoalTypeButton(String type, String label) {
    final isSelected = _selectedGoalType == type;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: isSelected ? Theme.of(context).primaryColor : null,
            foregroundColor: isSelected ? Colors.white : null,
            side: BorderSide(
              color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
            ),
          ),
          onPressed: () {
            setState(() {
              _selectedGoalType = type;
            });
          },
          child: Text(label),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              // Current goal info
              if (_currentGoal != null)
                Card(
                  color: Colors.green.withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Current Goal',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _currentGoal!.name,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${_currentGoal!.targetProtein.toStringAsFixed(0)}g',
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
                                  '${_currentGoal!.targetCarbs.toStringAsFixed(0)}g',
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
                                  '${_currentGoal!.targetFat.toStringAsFixed(0)}g',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Text('Fat', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${_currentGoal!.targetCalories.toStringAsFixed(0)}',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Text('Calories', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  color: Colors.amber.withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.amber),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No goals set yet. Create your first goal below!',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 24),

              // Goal type selection
              Text(
                'Goal Type',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildGoalTypeButton('muscle_gain', 'Build\nMuscle'),
                  _buildGoalTypeButton('weight_loss', 'Lose\nWeight'),
                  _buildGoalTypeButton('maintenance', 'Maintain'),
                ],
              ),
              const SizedBox(height: 24),

              // Name
              Text(
                'Goal Name',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'e.g., Summer Shred 2026',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const SizedBox(height: 24),

              // Calories
              Text(
                'Daily Calories',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _caloriesController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '2500',
                  suffix: const Text('kcal'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const SizedBox(height: 16),

              // Auto-calculate button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _autoCalculateMacros,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.8),
                  ),
                  child: const Text('Auto-Calculate Macros'),
                ),
              ),
              const SizedBox(height: 24),

              // Manual macro inputs
              Text(
                'Or Set Manually',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Protein (g)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _proteinController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            hintText: '200',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Carbs (g)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _carbsController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            hintText: '250',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fat (g)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _fatController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            hintText: '75',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Info card
              Card(
                color: Colors.blue.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Macro Tips:',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '• Muscle Gain: 40% Protein, 45% Carbs, 15% Fat\n• Weight Loss: 35% Protein, 45% Carbs, 20% Fat\n• Maintenance: 30% Protein, 50% Carbs, 20% Fat',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Save Goal'),
                  onPressed: _saveGoal,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      );
  }
}
