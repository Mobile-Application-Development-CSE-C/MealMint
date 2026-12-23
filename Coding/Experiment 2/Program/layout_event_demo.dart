
import 'package:flutter/material.dart';

class LayoutEventDemo extends StatefulWidget {
const LayoutEventDemo({super.key});
@override
State<LayoutEventDemo> createState() => _LayoutEventDemoState();
}

class _LayoutEventDemoState extends State<LayoutEventDemo> {
int cartCount = 0;
String searchText = '';
final List<String> foods = [
    'Pizza',
    'Burger',
    'Pasta',
    'Sandwich',
    'Biryani',
    'Ice Cream',
];

@override
Widget build(BuildContext context) {
    final filteredFoods = foods
        .where((food) =>
            food.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
backgroundColor: const Color(0xFFF5EFE6),
appBar: AppBar(
        backgroundColor: const Color(0xFF1C1A17),
        foregroundColor: const Color(0xFFC9A24A),
        title: const Text('MealMint - Layout Demo'),
        actions: [
Center(
            child: Padding(
padding: const EdgeInsets.only(right: 20),
child: Text('Cart: $cartCount'),
            ),
          ),
        ],
      ),
body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Discover Delicious Food',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5A3825),
              ),
            ),
            const SizedBox(height: 16),

            // Event listener: onChanged
            TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search food...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Popular Foods',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Layout manager: GridView
            Expanded(
              child: filteredFoods.isEmpty
                  ? const Center(child: Text('No food found'))
                  : GridView.builder(
                      itemCount: filteredFoods.length,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 220,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 180,
                      ),
                      itemBuilder: (context, index) {
                        final food = filteredFoods[index];

                        return Card(
                          color: Colors.white,
                          child: InkWell(
                            // Event listener: onTap
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('You selected $food'),
                                ),
                              );
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.fastfood,
                                  size: 45,
                                  color: Color(0xFFC9A24A),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  food,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Event listener: onPressed
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      cartCount++;
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('$food added to cart!'),
                                      ),
                                    );
                                  },
                                  child: const Text('Add to Cart'),
                                ),
                              ],
                            ),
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
