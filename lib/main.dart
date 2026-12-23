import 'package:flutter/material.dart';
import 'layout_event_demo.dart';
void main() {
  runApp(const MealMintApp());
}

// ==========================================
// ROYAL GOURMET COLOUR PALETTE
// ==========================================

class AppColors {
  static const Color black = Color(0xFF1C1A17);
  static const Color gold = Color(0xFFC9A24A);
  static const Color beige = Color(0xFFF5EFE6);
  static const Color chocolate = Color(0xFF5A3825);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGold = Color(0xFFE8D6AE);
}

// ==========================================
// MAIN APPLICATION
// ==========================================

class MealMintApp extends StatelessWidget {
  const MealMintApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MealMint',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.beige,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.gold,
          primary: AppColors.gold,
          surface: AppColors.beige,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.black,
          foregroundColor: AppColors.gold,
          elevation: 0,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// ==========================================
// COMMON INPUT DECORATION
// ==========================================

InputDecoration mealMintInput(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: AppColors.gold),
    filled: true,
    fillColor: AppColors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  );
}

// ==========================================
// LOGIN PAGE
// ==========================================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LandingPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.restaurant_menu,
                        size: 75, color: AppColors.gold),
                    const SizedBox(height: 10),
                    const Text(
                      'MealMint',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'A Taste of Luxury',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.chocolate),
                    ),
                    const SizedBox(height: 35),
                    const Text(
                      'Welcome Back!',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Login to continue your food journey.',
                      style: TextStyle(color: AppColors.chocolate),
                    ),
                    const SizedBox(height: 28),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: mealMintInput(
                        'Email Address',
                        Icons.email_outlined,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: AppColors.gold,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() => hidePassword = !hidePassword);
                          },
                        ),
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ForgotPasswordPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: AppColors.chocolate,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.black,
                          foregroundColor: AppColors.gold,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'LOGIN',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Flexible(
                          child: Text(
                            "Don't have an account? ",
                            style: TextStyle(color: AppColors.chocolate),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignUpPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              color: AppColors.gold,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// FOOD DATA
// ==========================================

class Food {
  final String name;
  final String description;
  final String price;
  final String category;
  final String emoji;
  final String image;
  final String restaurant;

  const Food({
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.emoji,
    required this.image,
    required this.restaurant,
  });
}

const List<Food> foodItems = [
  Food(
    name: 'Cheese Pizza',
    description: 'Loaded with mozzarella cheese',
    price: '199',
    category: 'Pizza',
    emoji: '🍕',
    image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=700',
    restaurant: 'Italian Kitchen',
  ),
  Food(
    name: 'Classic Burger',
    description: 'Juicy patty with fresh vegetables',
    price: '149',
    category: 'Burger',
    emoji: '🍔',
    image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=700',
    restaurant: 'Burger House',
  ),
  Food(
    name: 'Healthy Salad',
    description: 'Fresh and nutritious vegetables',
    price: '129',
    category: 'Healthy',
    emoji: '🥗',
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=700',
    restaurant: 'Green Bowl',
  ),
  Food(
    name: 'Creamy Pasta',
    description: 'Rich and creamy Italian pasta',
    price: '179',
    category: 'Meals',
    emoji: '🍝',
    image: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=700',
    restaurant: 'Italian Kitchen',
  ),
  Food(
    name: 'Chocolate Cake',
    description: 'Soft chocolate dessert',
    price: '99',
    category: 'Desserts',
    emoji: '🍰',
    image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=700',
    restaurant: 'Sweet Treats',
  ),
  Food(
    name: 'Noodles',
    description: 'Spicy vegetable noodles',
    price: '139',
    category: 'Noodles',
    emoji: '🍜',
    image: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=700',
    restaurant: 'Asian Kitchen',
  ),
];

// ==========================================
// IMPROVED HYBRID LANDING PAGE
// ==========================================

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  int selectedTab = 0;
  String selectedCategory = 'All';
  String searchText = '';

  final TextEditingController searchController = TextEditingController();

  final List<Food> cart = [];
  final List<Food> favorites = [];

  int get cartCount => cart.length;

  double get cartTotal => cart.fold(
        0,
        (total, food) => total + (double.tryParse(food.price) ?? 0),
      );

  List<Food> get filteredFoods {
    return foodItems.where((food) {
      final matchesCategory = selectedCategory == 'All' ||
          food.category == selectedCategory;

      final matchesSearch =
          food.name.toLowerCase().contains(searchText.toLowerCase()) ||
          food.restaurant.toLowerCase().contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  void addToCart(Food food) {
    setState(() => cart.add(food));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${food.name} added to cart'),
        backgroundColor: AppColors.chocolate,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void toggleFavorite(Food food) {
    setState(() {
      if (favorites.contains(food)) {
        favorites.remove(food);
      } else {
        favorites.add(food);
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.restaurant_menu, color: AppColors.gold),
            SizedBox(width: 9),
            Text(
              'MealMint',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Shopping Cart',
            onPressed: () => setState(() => selectedTab = 2),
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: selectedTab == 0
          ? buildHome()
          : selectedTab == 1
              ? buildFavorites()
              : selectedTab == 2
                  ? buildCart()
                  : buildProfile(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (index) => setState(() => selectedTab = index),
        backgroundColor: AppColors.black,
        selectedItemColor: AppColors.gold,
        unselectedItemColor: AppColors.lightGold,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // ========================================
  // HOME PAGE
  // ========================================

  Widget buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
  buildWelcomeBanner(),
  const SizedBox(height: 24),

          // ADVANCED SEARCH

          const Text(
            'Find Your Favourite Food',
            style: sectionTitle,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() => searchText = value);
            },
            decoration: InputDecoration(
              hintText: 'Search food or restaurant...',
              prefixIcon: const Icon(Icons.search, color: AppColors.gold),
              suffixIcon: IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.close),
                onPressed: () {
                  searchController.clear();
                  setState(() => searchText = '');
                },
              ),
              filled: true,
              fillColor: AppColors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // CATEGORIES

          const Text('Food Categories', style: sectionTitle),
          const SizedBox(height: 14),
          SizedBox(
            height: 105,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                categoryButton('All', '🍽️'),
                categoryButton('Pizza', '🍕'),
                categoryButton('Burger', '🍔'),
                categoryButton('Noodles', '🍜'),
                categoryButton('Healthy', '🥗'),
                categoryButton('Desserts', '🍰'),
                categoryButton('Meals', '🍛'),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // SPECIAL OFFERS

          buildOfferBanner(),
          const SizedBox(height: 28),

          // PERSONALIZED RECOMMENDATIONS

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recommended For You', style: sectionTitle),
              Text(
                'Popular picks',
                style: TextStyle(
                  color: AppColors.chocolate.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          if (filteredFoods.isEmpty)
            const Padding(
              padding: EdgeInsets.all(25),
              child: Center(child: Text('No matching food found.')),
            )
          else
            ...filteredFoods.map((food) => buildFoodCard(food)),

          const SizedBox(height: 25),

          // RESTAURANTS

          const Text('Popular Restaurants', style: sectionTitle),
          const SizedBox(height: 15),
          buildRestaurant(
            'Italian Kitchen',
            'Italian • Pizza • Pasta',
            '4.8',
            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=700',
          ),
          buildRestaurant(
            'Burger House',
            'Fast Food • Burgers',
            '4.6',
            'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=700',
          ),
          buildRestaurant(
            'Green Bowl',
            'Healthy • Salads',
            '4.7',
            'https://images.unsplash.com/photo-1547592180-85f173990554?w=700',
          ),

          const SizedBox(height: 25),

          // DAILY MEAL PLANNER

          buildMealPlanner(),
          const SizedBox(height: 25),

          // ORDER TRACKING

          buildOrderTracking(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ========================================
  // WELCOME BANNER
  // ========================================

  Widget buildWelcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.gold),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'WELCOME TO MEALMINT',
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Hello, Food Lover!',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Discover Your Next Favourite Meal.',
            style: TextStyle(color: AppColors.lightGold, fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Icon(Icons.star, color: AppColors.gold),
              SizedBox(width: 7),
              Text(
                'Taste the luxury',
                style: TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ========================================
  // CATEGORY BUTTON
  // ========================================

  Widget categoryButton(String name, String emoji) {
    final isSelected = selectedCategory == name;

    return GestureDetector(
      onTap: () => setState(() => selectedCategory = name),
      child: Container(
        width: 82,
        margin: const EdgeInsets.only(right: 11),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : AppColors.black,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gold),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 29)),
            const SizedBox(height: 7),
            Text(
              name,
              style: TextStyle(
                color: isSelected ? AppColors.black : AppColors.gold,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========================================
  // SPECIAL OFFERS
  // ========================================

  Widget buildOfferBanner() {
    return Container(
      height: 165,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.chocolate,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=900',
          ),
          fit: BoxFit.cover,
          colorFilter: const ColorFilter.mode(
  Colors.black54,
  BlendMode.darken,
),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SPECIAL OFFER',
            style: TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Get 20% OFF',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'On your delicious food orders!',
            style: TextStyle(color: AppColors.white),
          ),
          const Spacer(),
          const Text(
            'Use code: MEALMINT20',
            style: TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // FOOD CARD
  // ========================================

  Widget buildFoodCard(Food food) {
    final isFavorite = favorites.contains(food);

    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.network(
                food.image,
                height: 175,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 175,
                  color: AppColors.lightGold,
                  child: Center(
                    child: Text(
                      food.emoji,
                      style: const TextStyle(fontSize: 65),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : AppColors.chocolate,
                    ),
                    onPressed: () => toggleFavorite(food),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  food.description,
                  style: const TextStyle(
                    color: AppColors.chocolate,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '₹${food.price}',
                      style: const TextStyle(
                        color: AppColors.chocolate,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: () => addToCart(food),
                      icon: const Icon(Icons.add_shopping_cart, size: 17),
                      label: const Text('Add'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.black,
                        foregroundColor: AppColors.gold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // RESTAURANT LISTINGS
  // ========================================

  Widget buildRestaurant(
    String name,
    String details,
    String rating,
    String image,
  ) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 13),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            image,
            width: 75,
            height: 75,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.restaurant,
              size: 45,
              color: AppColors.gold,
            ),
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(details),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: AppColors.gold, size: 17),
            Text(rating),
          ],
        ),
      ),
    );
  }

  // ========================================
  // DAILY MEAL PLANNER
  // ========================================

  Widget buildMealPlanner() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lightGold),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Daily Meal Planner', style: sectionTitle),
          const SizedBox(height: 15),
          mealPlanRow(Icons.wb_sunny, 'Breakfast', 'Healthy Oats'),
          const Divider(),
          mealPlanRow(Icons.wb_cloudy, 'Lunch', 'Vegetable Rice'),
          const Divider(),
          mealPlanRow(Icons.nights_stay, 'Dinner', 'Grilled Pasta'),
        ],
      ),
    );
  }

  Widget mealPlanRow(IconData icon, String time, String meal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.gold, size: 27),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              time,
              style: const TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            meal,
            style: const TextStyle(color: AppColors.chocolate),
          ),
        ],
      ),
    );
  }

  // ========================================
  // ORDER TRACKING
  // ========================================

  Widget buildOrderTracking() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Tracking',
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Your sample order is being prepared.',
            style: TextStyle(color: AppColors.lightGold),
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TrackingStep(icon: Icons.check_circle, label: 'Placed'),
              TrackingStep(icon: Icons.restaurant, label: 'Preparing'),
              TrackingStep(icon: Icons.delivery_dining, label: 'Delivery'),
            ],
          ),
        ],
      ),
    );
  }

  // ========================================
  // FAVORITES PAGE
  // ========================================

  Widget buildFavorites() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Favourite Foods', style: sectionTitle),
          const SizedBox(height: 15),
          Expanded(
            child: favorites.isEmpty
                ? const Center(
                    child: Text(
                      'No favourites yet!\nTap the heart on a food item.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.chocolate,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView(
                    children: favorites
                        .map((food) => buildFoodCard(food))
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // SHOPPING CART PAGE
  // ========================================

  Widget buildCart() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Shopping Cart', style: sectionTitle),
          const SizedBox(height: 15),
          Expanded(
            child: cart.isEmpty
                ? const Center(
                    child: Text(
                      'Your cart is empty!\nAdd delicious food to continue.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.chocolate,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final food = cart[index];
                      return Card(
                        color: AppColors.white,
                        child: ListTile(
                          leading: Text(
                            food.emoji,
                            style: const TextStyle(fontSize: 30),
                          ),
                          title: Text(food.name),
                          subtitle: Text('₹${food.price}'),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              setState(() => cart.removeAt(index));
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
          if (cart.isNotEmpty) ...[
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Amount',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '₹${cartTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: AppColors.chocolate,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Order Confirmation'),
                      content: const Text(
                        'This is a sample checkout. Real payment and order placement will be added with backend integration.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  foregroundColor: AppColors.gold,
                ),
                child: const Text('PROCEED TO CHECKOUT'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ========================================
  // PROFILE PAGE
  // ========================================

  Widget buildProfile() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.black,
              child: Icon(
                Icons.person,
                color: AppColors.gold,
                size: 55,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Welcome to MealMint!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Manage your account and food preferences.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.chocolate),
            ),
            const SizedBox(height: 25),
            ListTile(
              leading: const Icon(Icons.favorite, color: AppColors.gold),
              title: const Text('My Favorites'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => setState(() => selectedTab = 1),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: AppColors.gold),
              title: const Text('My Cart'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => setState(() => selectedTab = 2),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.black,
                foregroundColor: AppColors.gold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// SECTION TITLE STYLE
// ==========================================

const TextStyle sectionTitle = TextStyle(
  fontSize: 21,
  fontWeight: FontWeight.bold,
  color: AppColors.black,
);

// ==========================================
// ORDER TRACKING STEP
// ==========================================

class TrackingStep extends StatelessWidget {
  final IconData icon;
  final String label;

  const TrackingStep({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.gold, size: 28),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

// ==========================================
// SIGN UP PAGE
// ==========================================

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void createAccount() {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all the fields')),
      );
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must contain at least 6 characters'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Sign Up page completed! Connect an authentication service to register your account.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.restaurant_menu,
                      size: 75,
                      color: AppColors.gold,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Join MealMint!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Create your account and enjoy a premium dining experience.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.chocolate),
                    ),
                    const SizedBox(height: 30),
                    TextField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: mealMintInput(
                        'Full Name',
                        Icons.person_outline,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: mealMintInput(
                        'Email Address',
                        Icons.email_outlined,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        labelText: 'Create Password',
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: AppColors.gold,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() => hidePassword = !hidePassword);
                          },
                        ),
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: createAccount,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.black,
                          foregroundColor: AppColors.gold,
                        ),
                        child: const Text(
                          'CREATE ACCOUNT',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Already have an account? Login',
                        style: TextStyle(
                          color: AppColors.chocolate,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// FORGOT PASSWORD PAGE
// ==========================================

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void resetPassword() {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your email address'),
        ),
      );
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Reset Password page completed! Connect an email authentication service to send a reset link.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(title: const Text('Forgot Password')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.lock_reset,
                      size: 85,
                      color: AppColors.gold,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Forgot Password?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No worries! Enter your registered email address below. We will help you reset your password.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.chocolate,
                      ),
                    ),
                    const SizedBox(height: 30),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email Address',
                        hintText: 'Enter your registered email',
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: AppColors.gold,
                        ),
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: resetPassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.black,
                          foregroundColor: AppColors.gold,
                        ),
                        child: const Text(
                          'RESET PASSWORD',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Back to Login',
                        style: TextStyle(
                          color: AppColors.chocolate,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
