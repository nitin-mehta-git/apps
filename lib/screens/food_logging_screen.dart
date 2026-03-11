import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/index.dart';

class FoodLoggingScreen extends StatefulWidget {
  const FoodLoggingScreen({super.key});

  @override
  State<FoodLoggingScreen> createState() => _FoodLoggingScreenState();
}

class _FoodLoggingScreenState extends State<FoodLoggingScreen> {
  late StorageService _storage;
  late FoodDatabaseService _foodDb;
  
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  
  List<Food> _searchResults = [];
  Food? _selectedFood;
  double _selectedQuantity = 1.0;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _storage = StorageService();
    _foodDb = FoodDatabaseService();
    _loadInitialFoods();
  }

  void _loadInitialFoods() async {
    await _storage.init();
    setState(() {
      _searchResults = _foodDb.getAllFoods();
    });
  }

  void _searchFoods(String query) {
    setState(() {
      if (query.isEmpty) {
        _searchResults = _foodDb.getAllFoods();
      } else {
        _searchResults = _foodDb.searchFoods(query);
      }
    });
  }

  void _addFoodToLog() async {
    if (_selectedFood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a food')),
      );
      return;
    }

    try {
      const uuid = Uuid();
      
      final entry = FoodEntry(
        id: uuid.v4(),
        food: _selectedFood!,
        quantity: _selectedQuantity,
        loggedAt: DateTime.now(),
      );

      var log = _storage.getDailyLogForDate(_selectedDate);
      if (log == null || log.foodEntries.isEmpty) {
        log = DailyLog(
          id: _selectedDate.toIso8601String(),
          date: _selectedDate,
          foodEntries: [entry],
        );
      } else {
        log.foodEntries.add(entry);
      }

      await _storage.saveDailyLog(log);

      final addedFoodName = _selectedFood!.name;

      // Clear form
      setState(() {
        _selectedFood = null;
        _quantityController.clear();
        _selectedQuantity = 1.0;
        _searchController.clear();
        _searchResults = _foodDb.getAllFoods();
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$addedFoodName added to ${_selectedDate.toString().split(" ")[0]}',
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding food: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _quantityController.dispose();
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
              // Date selector
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Date: ${_selectedDate.toString().split(' ')[0]}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _selectedDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          );
                          if (picked != null) {
                            setState(() {
                              _selectedDate = picked;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Search field
              Text(
                'Search Foods',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search by food name...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                onChanged: _searchFoods,
              ),
              const SizedBox(height: 16),

              // Category filter
              Text(
                'Categories',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _foodDb.getAllCategories().map((category) {
                  return FilterChip(
                    label: Text(category),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _searchResults = _foodDb.getFoodsByCategory(category);
                        });
                      } else {
                        setState(() {
                          _searchResults = _foodDb.getAllFoods();
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Food list
              Text(
                'Available Foods (${_searchResults.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _searchResults.length,
                itemBuilder: (context, index) {
                  final food = _searchResults[index];
                  final isSelected = _selectedFood?.id == food.id;
                  
                  return Card(
                    color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                    child: ListTile(
                      selected: isSelected,
                      title: Text(
                        food.name,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      subtitle: Text(
                        'P: ${food.protein}g | C: ${food.carbs}g | F: ${food.fat}g | ${food.calories} cal',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      trailing: Chip(
                        label: Text(food.category),
                        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.2),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedFood = food;
                        });
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Selected food details
              if (_selectedFood != null)
                Card(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selected: ${_selectedFood!.name}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        
                        // Quantity selector
                        Text(
                          'Servings (${_selectedFood!.servingSize}g per serving)',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle),
                              onPressed: _selectedQuantity > 0.5
                                  ? () {
                                      setState(() {
                                        _selectedQuantity -= 0.5;
                                      });
                                    }
                                  : null,
                            ),
                            Expanded(
                              child: TextField(
                                controller: _quantityController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: InputDecoration(
                                  hintText: '${_selectedQuantity}x',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    setState(() {
                                      _selectedQuantity = double.tryParse(value) ?? 1.0;
                                    });
                                  }
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle),
                              onPressed: () {
                                setState(() {
                                  _selectedQuantity += 0.5;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Macros for selected quantity
                        Divider(),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Macros (${(_selectedFood!.servingSize * _selectedQuantity).toStringAsFixed(0)}g)',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${(_selectedFood!.protein * _selectedQuantity).toStringAsFixed(1)}g',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                ),
                                Text('Protein', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${(_selectedFood!.carbs * _selectedQuantity).toStringAsFixed(1)}g',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                      ),
                                ),
                                Text('Carbs', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${(_selectedFood!.fat * _selectedQuantity).toStringAsFixed(1)}g',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.orange,
                                      ),
                                ),
                                Text('Fat', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${(_selectedFood!.calories * _selectedQuantity).toStringAsFixed(0)}',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                ),
                                Text('Calories', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Add button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.add),
                            label: const Text('Add to Log'),
                            onPressed: _addFoodToLog,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
  }
}
