import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/index.dart';
import '../services/index.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  late StorageService _storage;
  late MacroCalculationService _calculations;

  String _selectedPeriod = 'week';
  List<DailyLog>? _logs;
  MacroGoal? _goal;

  @override
  void initState() {
    super.initState();
    _storage = StorageService();
    _calculations = MacroCalculationService();
    _loadData();
  }

  void _loadData() async {
    await _storage.init();
    
    final goal = _storage.getMacroGoal();
    final logs = _selectedPeriod == 'week'
        ? _storage.getWeeklyLogs()
        : _storage.getMonthlyLogs();

    setState(() {
      _goal = goal;
      _logs = logs;
    });
  }

  void _changePeriod(String period) {
    setState(() {
      _selectedPeriod = period;
    });
    _loadData();
  }

  List<FlSpot> _getCalorieChartData() {
    if (_logs == null || _logs!.isEmpty) {
      return [];
    }

    return List.generate(_logs!.length, (index) {
      final date = _logs![index].date;
      final calories = _logs![index].totalCalories;
      final x = date.day.toDouble();
      final y = calories;
      return FlSpot(x, y);
    });
  }

  List<PieChartSectionData> _getMacroDistribution() {
    if (_logs == null || _logs!.isEmpty) {
      return [];
    }

    double totalProtein = 0;
    double totalCarbs = 0;
    double totalFat = 0;

    for (final log in _logs!) {
      totalProtein += log.totalProtein;
      totalCarbs += log.totalCarbs;
      totalFat += log.totalFats;
    }

    final total = totalProtein * 4 + totalCarbs * 4 + totalFat * 9;
    if (total == 0) return [];

    return [
      PieChartSectionData(
        color: Colors.red,
        value: (totalProtein * 4 / total * 100),
        title: '${(totalProtein * 4 / total * 100).toStringAsFixed(0)}%',
        radius: 60,
        titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      PieChartSectionData(
        color: Colors.blue,
        value: (totalCarbs * 4 / total * 100),
        title: '${(totalCarbs * 4 / total * 100).toStringAsFixed(0)}%',
        radius: 60,
        titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      PieChartSectionData(
        color: Colors.orange,
        value: (totalFat * 9 / total * 100),
        title: '${(totalFat * 9 / total * 100).toStringAsFixed(0)}%',
        radius: 60,
        titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    ];
  }

  double _getAverageDailyCalories() {
    if (_logs == null || _logs!.isEmpty) return 0;
    final total = _logs!.fold<double>(0, (sum, log) => sum + log.totalCalories);
    return total / _logs!.length;
  }

  double _getTotalCalories() {
    if (_logs == null || _logs!.isEmpty) return 0;
    return _logs!.fold<double>(0, (sum, log) => sum + log.totalCalories);
  }

  @override
  Widget build(BuildContext context) {
    final avgCalories = _getAverageDailyCalories();
    final totalCalories = _getTotalCalories();
    final pieData = _getMacroDistribution();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics & Progress'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Period selector
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'week', label: Text('Weekly')),
                  ButtonSegment(value: 'month', label: Text('Monthly')),
                ],
                selected: {_selectedPeriod},
                onSelectionChanged: (Set<String> newSelection) {
                  _changePeriod(newSelection.first);
                },
              ),
              const SizedBox(height: 24),

              // Summary cards
              if (_logs != null && _logs!.isNotEmpty)
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Total Calories',
                            '${totalCalories.toStringAsFixed(0)} kcal',
                            Icons.local_fire_department,
                            Colors.red,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Daily Average',
                            '${avgCalories.toStringAsFixed(0)} kcal',
                            Icons.show_chart,
                            Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Days Logged',
                            '${_logs!.length} days',
                            Icons.calendar_today,
                            Colors.green,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Goal Progress',
                            _goal != null ? '${(_getTotalCalories() / (_goal!.targetCalories * _logs!.length) * 100).toStringAsFixed(0)}%' : 'N/A',
                            Icons.auto_graph,
                            Colors.purple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                )
              else
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32.0),
                    child: Column(
                      children: [
                        Icon(
                          Icons.bar_chart,
                          size: 48,
                          color: Theme.of(context).primaryColor.withOpacity(0.3),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No data yet this ${_selectedPeriod == 'week' ? 'week' : 'month'}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),

              // Calorie chart
              if (_logs != null && _logs!.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Calorie Intake',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: SizedBox(
                          height: 250,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: true,
                                horizontalInterval: 500,
                                verticalInterval: 1,
                              ),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 2,
                                    getTitlesWidget: (value, meta) {
                                      if (_logs == null || value.toInt() >= _logs!.length) {
                                        return const SizedBox();
                                      }
                                      final date = _logs![value.toInt()].date;
                                      return Text(
                                        DateFormat('M/d').format(date),
                                        style: const TextStyle(fontSize: 10),
                                      );
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        '${value.toInt()}',
                                        style: const TextStyle(fontSize: 10),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(show: true),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: _getCalorieChartData(),
                                  isCurved: true,
                                  color: Colors.red,
                                  barWidth: 2,
                                  dotData: FlDotData(
                                    show: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),

              // Macro distribution pie chart
              if (pieData.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Macro Distribution',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 200,
                              child: PieChart(
                                PieChartData(
                                  sections: pieData,
                                  centerSpaceRadius: 40,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      color: Colors.red,
                                    ),
                                    const SizedBox(height: 4),
                                    const Text('Protein', style: TextStyle(fontSize: 12)),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      color: Colors.blue,
                                    ),
                                    const SizedBox(height: 4),
                                    const Text('Carbs', style: TextStyle(fontSize: 12)),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      color: Colors.orange,
                                    ),
                                    const SizedBox(height: 4),
                                    const Text('Fat', style: TextStyle(fontSize: 12)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),

              // Daily breakdown table
              if (_logs != null && _logs!.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Breakdown',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _logs!.length,
                      itemBuilder: (context, index) {
                        final log = _logs![index];
                        final goalPercent = _goal != null
                            ? (log.totalCalories / _goal!.targetCalories * 100)
                            : 0.0;
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      DateFormat('EEE, MMM d').format(log.date),
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    Text(
                                      '${log.totalCalories.toStringAsFixed(0)} kcal',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.red,
                                          ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    _macroLabel('P', '${log.totalProtein.toStringAsFixed(0)}g', Colors.red),
                                    _macroLabel('C', '${log.totalCarbs.toStringAsFixed(0)}g', Colors.blue),
                                    _macroLabel('F', '${log.totalFats.toStringAsFixed(0)}g', Colors.orange),
                                  ],
                                ),
                                if (_goal != null)
                                  Column(
                                    children: [
                                      const SizedBox(height: 8),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: LinearProgressIndicator(
                                          value: (goalPercent / 100).clamp(0, 1),
                                          minHeight: 6,
                                          backgroundColor: Colors.grey.withOpacity(0.3),
                                          valueColor: AlwaysStoppedAnimation<Color>(
                                            goalPercent >= 90 && goalPercent <= 110
                                                ? Colors.green
                                                : goalPercent > 70 && goalPercent < 130
                                                    ? Colors.orange
                                                    : Colors.red,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${goalPercent.toStringAsFixed(0)}% of goal',
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _macroLabel(String label, String value, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color.withOpacity(0.2),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
