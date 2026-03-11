import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/macro_goal.dart';
import '../models/daily_log.dart';
import '../models/workout.dart';

class StorageService {
  static const String _macroGoalKey = 'macro_goal';
  static const String _dailyLogsKey = 'daily_logs';
  static const String _workoutLogsKey = 'workout_logs';
  static const String _userNameKey = 'user_name';
  static const String _userWeightKey = 'user_weight';

  // Singleton pattern — all screens share the same instance
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late SharedPreferences _prefs;
  bool _initialized = false;

  // Initialize shared preferences (safe to call multiple times)
  Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  // Save current macro goal
  Future<bool> saveMacroGoal(MacroGoal goal) async {
    try {
      return await _prefs.setString(_macroGoalKey, jsonEncode(goal.toJson()));
    } catch (e) {
      print('Error saving macro goal: $e');
      return false;
    }
  }

  // Get current macro goal
  MacroGoal? getMacroGoal() {
    try {
      final jsonString = _prefs.getString(_macroGoalKey);
      if (jsonString == null) return null;
      return MacroGoal.fromJson(jsonDecode(jsonString));
    } catch (e) {
      print('Error loading macro goal: $e');
      return null;
    }
  }

  // Save daily log
  Future<bool> saveDailyLog(DailyLog log) async {
    try {
      final logs = getDailyLogs() ?? [];
      // Remove existing log for same date
      logs.removeWhere((l) => 
        l.date.year == log.date.year &&
        l.date.month == log.date.month &&
        l.date.day == log.date.day
      );
      logs.add(log);
      
      final jsonList = logs.map((l) => l.toJson()).toList();
      return await _prefs.setString(_dailyLogsKey, jsonEncode(jsonList));
    } catch (e) {
      print('Error saving daily log: $e');
      return false;
    }
  }

  // Get all daily logs
  List<DailyLog>? getDailyLogs() {
    try {
      final jsonString = _prefs.getString(_dailyLogsKey);
      if (jsonString == null) return null;
      
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList.map((json) => DailyLog.fromJson(json)).toList();
    } catch (e) {
      print('Error loading daily logs: $e');
      return null;
    }
  }

  // Get daily log for specific date
  DailyLog? getDailyLogForDate(DateTime date) {
    try {
      final logs = getDailyLogs();
      if (logs == null) return null;
      
      return logs.firstWhere(
        (log) =>
          log.date.year == date.year &&
          log.date.month == date.month &&
          log.date.day == date.day,
        orElse: () => DailyLog(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          date: date,
          foodEntries: [],
        ),
      );
    } catch (e) {
      print('Error getting daily log for date: $e');
      return null;
    }
  }

  // Save workout log
  Future<bool> saveWorkoutLog(WorkoutLog log) async {
    try {
      final logs = getWorkoutLogs() ?? [];
      logs.add(log);
      
      final jsonList = logs.map((l) => l.toJson()).toList();
      return await _prefs.setString(_workoutLogsKey, jsonEncode(jsonList));
    } catch (e) {
      print('Error saving workout log: $e');
      return false;
    }
  }

  // Get all workout logs
  List<WorkoutLog>? getWorkoutLogs() {
    try {
      final jsonString = _prefs.getString(_workoutLogsKey);
      if (jsonString == null) return null;
      
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList.map((json) => WorkoutLog.fromJson(json)).toList();
    } catch (e) {
      print('Error loading workout logs: $e');
      return null;
    }
  }

  // Get workout logs for a specific date
  List<WorkoutLog> getWorkoutLogsForDate(DateTime date) {
    try {
      final logs = getWorkoutLogs();
      if (logs == null) return [];
      
      return logs
          .where((log) =>
            log.completedAt.year == date.year &&
            log.completedAt.month == date.month &&
            log.completedAt.day == date.day)
          .toList();
    } catch (e) {
      print('Error getting workout logs for date: $e');
      return [];
    }
  }

  // Get daily logs for the past 7 days (weekly)
  List<DailyLog> getWeeklyLogs() {
    try {
      final logs = getDailyLogs() ?? [];
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(const Duration(days: 7));
      
      return logs
          .where((log) => log.date.isAfter(sevenDaysAgo) && log.date.isBefore(now.add(const Duration(days: 1))))
          .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    } catch (e) {
      print('Error getting weekly logs: $e');
      return [];
    }
  }

  // Get daily logs for the past 30 days (monthly)
  List<DailyLog> getMonthlyLogs() {
    try {
      final logs = getDailyLogs() ?? [];
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));
      
      return logs
          .where((log) => log.date.isAfter(thirtyDaysAgo) && log.date.isBefore(now.add(const Duration(days: 1))))
          .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    } catch (e) {
      print('Error getting monthly logs: $e');
      return [];
    }
  }

  // Save user info
  Future<bool> saveUserInfo({
    required String name,
    required double weight,
  }) async {
    try {
      await _prefs.setString(_userNameKey, name);
      await _prefs.setDouble(_userWeightKey, weight);
      return true;
    } catch (e) {
      print('Error saving user info: $e');
      return false;
    }
  }

  // Get user info
  Map<String, dynamic>? getUserInfo() {
    try {
      final name = _prefs.getString(_userNameKey);
      final weight = _prefs.getDouble(_userWeightKey);
      
      if (name == null || weight == null) return null;
      
      return {'name': name, 'weight': weight};
    } catch (e) {
      print('Error loading user info: $e');
      return null;
    }
  }

  // Clear all data
  Future<bool> clearAllData() async {
    try {
      return await _prefs.clear();
    } catch (e) {
      print('Error clearing data: $e');
      return false;
    }
  }
}
