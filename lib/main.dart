import 'package:flutter/material.dart';
import 'services/index.dart';
import 'screens/home_screen.dart';
import 'screens/food_logging_screen.dart';
import 'screens/goal_setting_screen.dart';
import 'screens/workout_screen.dart';
import 'screens/stats_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set up error handling
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    print('=== FLUTTER ERROR ===');
    print(details.exception);
    print(details.stack);
  };
  
  try {
    print('[INIT] Starting StorageService initialization...');
    final storageService = StorageService();
    // Don't await - just start it so it doesn't block
    storageService.init().then((_) {
      print('[INIT] StorageService initialized successfully');
    }).catchError((e) {
      print('[ERROR] Failed to initialize StorageService: $e');
    });
    print('[INIT] Proceeding with app startup');
  } catch (e, stackTrace) {
    print('[ERROR] Failed to initialize StorageService: $e');
    print(stackTrace);
  }
  
  runApp(const WorkNPumpApp());
}

class WorkNPumpApp extends StatelessWidget {
  const WorkNPumpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WorkNPump',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2), // Modern Blue
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1976D2),
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: const Color(0xFF1976D2),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          elevation: 8,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF64B5F6),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0),
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: const Color(0xFF1565C0),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          elevation: 8,
        ),
      ),
      home: const MainApp(),
      builder: (context, widget) {
        ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('App Error',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          errorDetails.toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        };
        return widget ?? const Placeholder();
      },
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  Widget _getScreenBody() {
    try {
      switch (_selectedIndex) {
        case 0:
          return const HomeScreen();
        case 1:
          return const FoodLoggingScreen();
        case 2:
          return const GoalSettingScreen();
        case 3:
          return const WorkoutScreen();
        case 4:
          return const StatsScreen();
        default:
          return const HomeScreen();
      }
    } catch (e, stackTrace) {
      print('[ERROR] Error loading screen $_selectedIndex: $e');
      print(stackTrace);
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('Error loading screen\n$e',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          ],
        ),
      );
    }
  }

  String _getAppBarTitle() {
    final titles = ['Home', 'Add Food', 'Goals', 'Workouts', 'Stats'];
    return titles[_selectedIndex];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getAppBarTitle()),
        centerTitle: true,
        elevation: 4,
      ),
      body: _getScreenBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 28),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant, size: 28),
            label: 'Food',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.track_changes, size: 28),
            label: 'Goals',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center, size: 28),
            label: 'Workouts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, size: 28),
            label: 'Stats',
          ),
        ],
      ),
    );
  }
}

