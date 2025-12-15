import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/src/providers/food_provider.dart';
import 'package:restaurant_app/src/widgets/food_card.dart';


class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final foodProvider = Provider.of<FoodProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search menu items...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {
                    // Show filter dialog
                  },
                ),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                foodProvider.searchFoods(value);
              },
            ),
            const SizedBox(height: 16),
            
            // Food Items
            Expanded(
              child: foodProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : foodProvider.foods.isEmpty
                      ? const Center(
                          child: Text('No food items found'),
                        )
                      : ListView.builder(
                          itemCount: foodProvider.foods.length,
                          itemBuilder: (context, index) {
                            final food = foodProvider.foods[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: FoodCard(
                                food: food,
                                showAddButton: true,
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}