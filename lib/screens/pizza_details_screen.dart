import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/pizza.dart';
import '../providers/cart_provider.dart';
import '../constants/app_constants.dart';
import '../constants/app_theme.dart';
import '../widgets/custom_button.dart';

class PizzaDetailsScreen extends StatefulWidget {
  final Pizza pizza;

  const PizzaDetailsScreen({
    super.key,
    required this.pizza,
  });

  @override
  State<PizzaDetailsScreen> createState() => _PizzaDetailsScreenState();
}

class _PizzaDetailsScreenState extends State<PizzaDetailsScreen> {
  PizzaSize _selectedSize = PizzaSize.medium;
  List<String> _selectedToppings = [];
  int _quantity = 1;

  double get _basePrice => widget.pizza.getPriceForSize(_selectedSize);
  double get _toppingsPrice => _selectedToppings.length * 0.99;
  double get _totalPrice => (_basePrice + _toppingsPrice) * _quantity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: widget.pizza.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.background,
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.background,
                      child: Icon(
                        Icons.local_pizza,
                        size: 80,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                  
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              Consumer<CartProvider>(
                builder: (context, cartProvider, child) {
                  return Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/cart');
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
                              color: AppColors.secondary,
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
          
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Badges
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.pizza.name,
                          style: AppTheme.heading2,
                        ),
                      ),
                      if (widget.pizza.isPopular)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Popular',
                            style: AppTheme.caption.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Rating and Category
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            widget.pizza.rating.toStringAsFixed(1),
                            style: AppTheme.bodyText1.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            ' (${widget.pizza.reviewCount} reviews)',
                            style: AppTheme.bodyText2.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      if (widget.pizza.isVegetarian)
                        Row(
                          children: [
                            Icon(Icons.eco, color: Colors.green, size: 20),
                            const SizedBox(width: 4),
                            Text(
                              'Vegetarian',
                              style: AppTheme.bodyText2.copyWith(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Description
                  Text(
                    widget.pizza.description,
                    style: AppTheme.bodyText1.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Size Selection
                  Text(
                    'Select Size',
                    style: AppTheme.subtitle1,
                  ),
                  const SizedBox(height: 12),
                  
                  Row(
                    children: PizzaSize.values.map((size) {
                      final isSelected = _selectedSize == size;
                      final price = widget.pizza.getPriceForSize(size);
                      
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedSize = size;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : AppColors.borderColor,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.2),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  size.name.toUpperCase(),
                                  style: AppTheme.subtitle2.copyWith(
                                    color: isSelected ? Colors.white : AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '\$${price.toStringAsFixed(2)}',
                                  style: AppTheme.price.copyWith(
                                    color: isSelected ? Colors.white : AppColors.primary,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Toppings
                  Text(
                    'Extra Toppings (\$0.99 each)',
                    style: AppTheme.subtitle1,
                  ),
                  const SizedBox(height: 12),
                  
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: AppConstants.pizzaToppings.map((topping) {
                      final isSelected = _selectedToppings.contains(topping);
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedToppings.remove(topping);
                            } else {
                              _selectedToppings.add(topping);
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.borderColor,
                            ),
                          ),
                          child: Text(
                            topping,
                            style: AppTheme.bodyText2.copyWith(
                              color: isSelected ? Colors.white : AppColors.textPrimary,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Quantity Selector
                  Row(
                    children: [
                      Text(
                        'Quantity',
                        style: AppTheme.subtitle1,
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: _quantity > 1
                                  ? () {
                                      setState(() {
                                        _quantity--;
                                      });
                                    }
                                  : null,
                              icon: const Icon(Icons.remove),
                            ),
                            Container(
                              width: 40,
                              alignment: Alignment.center,
                              child: Text(
                                '$_quantity',
                                style: AppTheme.subtitle2,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _quantity++;
                                });
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Ingredients
                  Text(
                    'Ingredients',
                    style: AppTheme.subtitle1,
                  ),
                  const SizedBox(height: 8),
                  
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: widget.pizza.ingredients.map((ingredient) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          ingredient,
                          style: AppTheme.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Preparation Time
                  Row(
                    children: [
                      Icon(Icons.access_time, color: AppColors.textSecondary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Preparation time: ${widget.pizza.preparationTime} minutes',
                        style: AppTheme.bodyText2.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Add to Cart Button
                  Consumer<CartProvider>(
                    builder: (context, cartProvider, child) {
                      final itemQuantity = cartProvider.getItemQuantity(
                        widget.pizza.id,
                        _selectedSize,
                        _selectedToppings,
                      );
                      
                      return CustomButton(
                        text: itemQuantity > 0
                            ? 'Update Cart ($itemQuantity)'
                            : 'Add to Cart',
                        onPressed: () {
                          if (itemQuantity > 0) {
                            // Update existing item
                            final existingItem = cartProvider.getItemFromCart(
                              widget.pizza.id,
                              _selectedSize,
                              _selectedToppings,
                            );
                            if (existingItem != null) {
                              cartProvider.updateQuantity(
                                existingItem.id,
                                _quantity,
                              );
                            }
                          } else {
                            // Add new item
                            cartProvider.addToCart(
                              pizza: widget.pizza,
                              size: _selectedSize,
                              selectedToppings: _selectedToppings,
                              quantity: _quantity,
                            );
                          }
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                itemQuantity > 0
                                    ? 'Cart updated successfully!'
                                    : 'Added to cart successfully!',
                              ),
                              backgroundColor: AppColors.success,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Bottom Price Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total Price',
                  style: AppTheme.bodyText2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  '\$${_totalPrice.toStringAsFixed(2)}',
                  style: AppTheme.price,
                ),
              ],
            ),
            const Spacer(),
            Consumer<CartProvider>(
              builder: (context, cartProvider, child) {
                final itemQuantity = cartProvider.getItemQuantity(
                  widget.pizza.id,
                  _selectedSize,
                  _selectedToppings,
                );
                
                return CustomButton(
                  text: itemQuantity > 0
                      ? 'Update Cart'
                      : 'Add to Cart',
                  width: 120,
                  onPressed: () {
                    if (itemQuantity > 0) {
                      // Update existing item
                      final existingItem = cartProvider.getItemFromCart(
                        widget.pizza.id,
                        _selectedSize,
                        _selectedToppings,
                      );
                      if (existingItem != null) {
                        cartProvider.updateQuantity(
                          existingItem.id,
                          _quantity,
                        );
                      }
                    } else {
                      // Add new item
                      cartProvider.addToCart(
                        pizza: widget.pizza,
                        size: _selectedSize,
                        selectedToppings: _selectedToppings,
                        quantity: _quantity,
                      );
                    }
                    
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
