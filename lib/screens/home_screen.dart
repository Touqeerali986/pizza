import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../models/pizza.dart';
import '../constants/app_constants.dart';
import '../constants/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/pizza_card.dart';
import '../widgets/search_bar.dart';
import 'pizza_details_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  int _currentIndex = 0;

  // Mock data - in real app, this would come from API
  final List<Category> _categories = [
    Category(id: '1', name: 'All', imageUrl: 'assets/images/all.png', itemCount: 24),
    Category(id: '2', name: 'Veg', imageUrl: 'assets/images/veg.png', itemCount: 12),
    Category(id: '3', name: 'Non-Veg', imageUrl: 'assets/images/nonveg.png', itemCount: 12),
    Category(id: '4', name: 'Deals', imageUrl: 'assets/images/deals.png', itemCount: 6),
    Category(id: '5', name: 'Sides', imageUrl: 'assets/images/sides.png', itemCount: 8),
    Category(id: '6', name: 'Beverages', imageUrl: 'assets/images/beverages.png', itemCount: 10),
  ];

  final List<Pizza> _popularPizzas = [
    Pizza(
      name: 'Pepperoni Feast',
      description: 'Double pepperoni with extra cheese',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 8.99,
        PizzaSize.medium: 12.99,
        PizzaSize.large: 16.99,
      },
      category: 'Non-Veg',
      isPopular: true,
      rating: 4.8,
      reviewCount: 234,
      preparationTime: 20,
      ingredients: ['Pepperoni', 'Cheese', 'Tomato Sauce', 'Dough'],
    ),
    Pizza(
      name: 'Margherita Classic',
      description: 'Fresh mozzarella, basil, and tomato sauce',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 7.99,
        PizzaSize.medium: 10.99,
        PizzaSize.large: 14.99,
      },
      category: 'Veg',
      isPopular: true,
      isVegetarian: true,
      rating: 4.6,
      reviewCount: 189,
      preparationTime: 18,
      ingredients: ['Mozzarella', 'Basil', 'Tomato Sauce', 'Dough'],
    ),
    Pizza(
      name: 'BBQ Chicken',
      description: 'Grilled chicken with BBQ sauce and onions',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 9.99,
        PizzaSize.medium: 13.99,
        PizzaSize.large: 17.99,
      },
      category: 'Non-Veg',
      isPopular: true,
      rating: 4.7,
      reviewCount: 156,
      preparationTime: 22,
      ingredients: ['Chicken', 'BBQ Sauce', 'Onions', 'Cheese', 'Dough'],
    ),
    Pizza(
      name: 'Veggie Supreme',
      description: 'Loaded with fresh vegetables and herbs',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 8.49,
        PizzaSize.medium: 11.99,
        PizzaSize.large: 15.99,
      },
      category: 'Veg',
      isPopular: true,
      isVegetarian: true,
      rating: 4.5,
      reviewCount: 98,
      preparationTime: 20,
      ingredients: ['Bell Peppers', 'Mushrooms', 'Olives', 'Onions', 'Cheese', 'Dough'],
    ),
  ];

  final List<Pizza> _allPizzas = [
    Pizza(
      name: 'Pepperoni Feast',
      description: 'Double pepperoni with extra cheese',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 8.99,
        PizzaSize.medium: 12.99,
        PizzaSize.large: 16.99,
      },
      category: 'Non-Veg',
      rating: 4.8,
      reviewCount: 234,
      preparationTime: 20,
      ingredients: ['Pepperoni', 'Cheese', 'Tomato Sauce', 'Dough'],
    ),
    Pizza(
      name: 'Margherita Classic',
      description: 'Fresh mozzarella, basil, and tomato sauce',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 7.99,
        PizzaSize.medium: 10.99,
        PizzaSize.large: 14.99,
      },
      category: 'Veg',
      isVegetarian: true,
      rating: 4.6,
      reviewCount: 189,
      preparationTime: 18,
      ingredients: ['Mozzarella', 'Basil', 'Tomato Sauce', 'Dough'],
    ),
    Pizza(
      name: 'BBQ Chicken',
      description: 'Grilled chicken with BBQ sauce and onions',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 9.99,
        PizzaSize.medium: 13.99,
        PizzaSize.large: 17.99,
      },
      category: 'Non-Veg',
      rating: 4.7,
      reviewCount: 156,
      preparationTime: 22,
      ingredients: ['Chicken', 'BBQ Sauce', 'Onions', 'Cheese', 'Dough'],
    ),
    Pizza(
      name: 'Veggie Supreme',
      description: 'Loaded with fresh vegetables and herbs',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 8.49,
        PizzaSize.medium: 11.99,
        PizzaSize.large: 15.99,
      },
      category: 'Veg',
      isVegetarian: true,
      rating: 4.5,
      reviewCount: 98,
      preparationTime: 20,
      ingredients: ['Bell Peppers', 'Mushrooms', 'Olives', 'Onions', 'Cheese', 'Dough'],
    ),
    Pizza(
      name: 'Hawaiian Paradise',
      description: 'Ham, pineapple, and extra cheese',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 8.99,
        PizzaSize.medium: 12.49,
        PizzaSize.large: 15.99,
      },
      category: 'Non-Veg',
      rating: 4.3,
      reviewCount: 67,
      preparationTime: 20,
      ingredients: ['Ham', 'Pineapple', 'Cheese', 'Tomato Sauce', 'Dough'],
    ),
    Pizza(
      name: 'Farmhouse',
      description: 'Fresh vegetables from the farm',
      imageUrl: 'https://via.placeholder.com/200x150',
      prices: {
        PizzaSize.small: 7.99,
        PizzaSize.medium: 10.99,
        PizzaSize.large: 14.49,
      },
      category: 'Veg',
      isVegetarian: true,
      rating: 4.4,
      reviewCount: 89,
      preparationTime: 18,
      ingredients: ['Tomatoes', 'Bell Peppers', 'Mushrooms', 'Olives', 'Cheese', 'Dough'],
    ),
  ];

  List<Pizza> get _filteredPizzas {
    var filtered = _allPizzas;
    
    // Filter by category
    if (_selectedCategory != 'All') {
      filtered = filtered.where((pizza) => pizza.category == _selectedCategory).toList();
    }
    
    // Filter by search
    if (_searchController.text.isNotEmpty) {
      filtered = filtered.where((pizza) =>
        pizza.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
        pizza.description.toLowerCase().contains(_searchController.text.toLowerCase())
      ).toList();
    }
    
    return filtered;
  }

  List<Widget> get _pages {
    return [
      _buildHomeContent(),
      const CartScreen(),
      const OrdersScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good ${_getGreeting()}!',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 4),
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return Text(
                          authProvider.user?.name ?? 'Guest',
                          style: AppTheme.bodyText1.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Consumer<CartProvider>(
                builder: (context, cartProvider, child) {
                  return Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _currentIndex = 1;
                          });
                        },
                        icon: const Icon(Icons.shopping_cart),
                      ),
                      if (cartProvider.cartBadgeCount > 0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              '${cartProvider.cartBadgeCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Search Bar
          CustomSearchBar(
            controller: _searchController,
            onChanged: (value) => setState(() {}),
            onClear: () {
              _searchController.clear();
              setState(() {});
            },
          ),
          
          const SizedBox(height: 24),
          
          // Location Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deliver to',
                        style: AppTheme.bodyText2.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'Home - 4517 Washington Ave',
                        style: AppTheme.subtitle2,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to address selection
                  },
                  child: Text(
                    'Change',
                    style: AppTheme.bodyText2.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Promotional Banner
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 20,
                  top: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '50% OFF',
                        style: AppTheme.heading1.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'On your first order',
                        style: AppTheme.bodyText1.copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 12),
                      CustomButton(
                        text: 'Order Now',
                        width: 120,
                        height: 36,
                        backgroundColor: Colors.white,
                        textColor: AppColors.primary,
                        onPressed: () {
                          // TODO: Navigate to menu
                        },
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(60),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Categories
          Text(
            AppStrings.categories,
            style: AppTheme.subtitle1,
          ),
          const SizedBox(height: 16),
          
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category.name;
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategory = category.name;
                    });
                  },
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.background,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.borderColor,
                            ),
                          ),
                          child: Icon(
                            _getCategoryIcon(category.name),
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category.name,
                          style: AppTheme.caption.copyWith(
                            color: isSelected ? AppColors.primary : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Popular Items
          Row(
            children: [
              Text(
                AppStrings.popular,
                style: AppTheme.subtitle1,
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  // TODO: Navigate to all items
                },
                child: Text(
                  'See all',
                  style: AppTheme.bodyText2.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Pizza Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: _filteredPizzas.length,
            itemBuilder: (context, index) {
              final pizza = _filteredPizzas[index];
              return PizzaCard(
                pizza: pizza,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PizzaDetailsScreen(pizza: pizza),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'All':
        return Icons.grid_view;
      case 'Veg':
        return Icons.eco;
      case 'Non-Veg':
        return Icons.restaurant;
      case 'Deals':
        return Icons.local_offer;
      case 'Sides':
        return Icons.fastfood;
      case 'Beverages':
        return Icons.local_bar;
      default:
        return Icons.local_pizza;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: AppStrings.cart,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: AppStrings.orders,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: AppStrings.profile,
          ),
        ],
      ),
    );
  }
}
