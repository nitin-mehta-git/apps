import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/index.dart';
import '../services/index.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late StorageService _storage;
  late DateTime _selectedDate;
  DailyLog? _todayLog;
  MacroGoal? _goal;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _storage = StorageService();
    _selectedDate = DateTime.now();
    _loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reload data every time this screen becomes visible
    _loadData();
  }

  void _loadData() async {
    try {
      print('[HomeScreen] Loading data...');
      await _storage.init();
      print('[HomeScreen] StorageService initialized');
      
      final log = _storage.getDailyLogForDate(_selectedDate);
      final goal = _storage.getMacroGoal();
      
      if (mounted) {
        setState(() {
          _todayLog = log;
          _goal = goal;
          _isLoading = false;
          _errorMessage = null;
          print('[HomeScreen] Data loaded successfully');
        });
      }
    } catch (e, stackTrace) {
      print('[HomeScreen ERROR] $e');
      print(stackTrace);
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Error loading data: $e';
        });
      }
    }
  }

  void _changeDate(int days) {
    final newDate = _selectedDate.add(Duration(days: days));
    setState(() {
      _selectedDate = newDate;
      _todayLog = _storage.getDailyLogForDate(newDate);
    });
  }

  Color _getProgressColor(double progress) {
    if (progress >= 90 && progress <= 110) return Colors.green;
    if (progress >= 70 && progress <= 130) return Colors.amber;
    return Colors.red;
  }

  Widget _buildMacroCircle(String macro, double consumed, double target) {
    final progress = target > 0 ? (consumed / target * 100).toDouble() : 0.0;
    final color = _getProgressColor(progress);
    
    return Column(
      children: [
        SizedBox(
          height: 100,
          width: 100,
          child: Stack(
            children: [
              CircularProgressIndicator(
                value: (progress / 200).clamp(0, 1),
                strokeWidth: 8,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                backgroundColor: Colors.grey[300],
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${progress.toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                    ),
                    Text(
                      '${consumed.toStringAsFixed(0)}g',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          macro,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          '/ ${target.toStringAsFixed(0)}g',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Show error if there was one
    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error,
              size: 64,
              color: Colors.red.withOpacity(0.7),
            ),
            const SizedBox(height: 16),
            Text(
              'Error',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.red),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }

    // Show loading if still loading
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_goal == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.track_changes,
              size: 64,
              color: Theme.of(context).primaryColor.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No goals set yet!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the Goals tab below to get started.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date selector
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => _changeDate(-1),
                      ),
                      Column(
                        children: [
                          Text(
                            DateFormat('EEE, MMM d').format(_selectedDate),
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            DateFormat('yyyy').format(_selectedDate),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => _changeDate(1),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Macro circles
              Text(
                'Daily Progress',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 16,
                children: [
                  _buildMacroCircle(
                    'Protein',
                    _todayLog?.totalProtein ?? 0,
                    _goal?.targetProtein ?? 0,
                  ),
                  _buildMacroCircle(
                    'Carbs',
                    _todayLog?.totalCarbs ?? 0,
                    _goal?.targetCarbs ?? 0,
                  ),
                  _buildMacroCircle(
                    'Fats',
                    _todayLog?.totalFats ?? 0,
                    _goal?.targetFat ?? 0,
                  ),
                  _buildMacroCircle(
                    'Calories',
                    _todayLog?.totalCalories ?? 0,
                    _goal?.targetCalories ?? 0,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Foods logged
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Foods Logged',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    '${_todayLog?.foodEntries.length ?? 0} items',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_todayLog?.foodEntries.isEmpty ?? true)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: Text(
                        'No foods logged yet',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _todayLog?.foodEntries.length ?? 0,
                  itemBuilder: (context, index) {
                    final entry = _todayLog!.foodEntries[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${entry.food.name} (${entry.quantity}x)',
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'P: ${entry.protein.toStringAsFixed(1)}g | C: ${entry.carbs.toStringAsFixed(1)}g | F: ${entry.fat.toStringAsFixed(1)}g',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${entry.calories.toStringAsFixed(0)} cal',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 24),

              // Summary
              Card(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Remaining for Today',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                                '${(_goal!.targetProtein - (_todayLog?.totalProtein ?? 0)).clamp(0, _goal!.targetProtein).toStringAsFixed(0)}g',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text('Protein', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(_goal!.targetCarbs - (_todayLog?.totalCarbs ?? 0)).clamp(0, _goal!.targetCarbs).toStringAsFixed(0)}g',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text('Carbs', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(_goal!.targetFat - (_todayLog?.totalFats ?? 0)).clamp(0, _goal!.targetFat).toStringAsFixed(0)}g',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
              const SizedBox(height: 20),
            ],
          ),
        ),
    );
  }
}
