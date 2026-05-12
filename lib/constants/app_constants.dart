import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFE53935); // Red for pizza branding
  static const Color primaryDark = Color(0xFFC62828);
  static const Color primaryLight = Color(0xFFFF6659);
  
  // Secondary Colors
  static const Color secondary = Color(0xFFFFB300); // Gold/Orange
  static const Color secondaryDark = Color(0xFFFF8F00);
  static const Color secondaryLight = Color(0xFFFFE082);
  
  // Neutral Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF212121);
  static const Color onBackground = Color(0xFF212121);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Card and Border Colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color dividerColor = Color(0xFFEEEEEE);
  
  // Shadow Colors
  static const Color shadow = Color(0x1F000000);
  static const Color shadowLight = Color(0x0F000000);
}

class AppStrings {
  // App Info
  static const String appName = 'Pizza Express';
  static const String tagline = 'Fresh & Fast Delivery';
  
  // Navigation
  static const String home = 'Home';
  static const String cart = 'Cart';
  static const String orders = 'Orders';
  static const String profile = 'Profile';
  
  // Auth
  static const String login = 'Login';
  static const String signup = 'Sign Up';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';
  static const String phone = 'Phone Number';
  static const String forgotPassword = 'Forgot Password?';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String dontHaveAccount = "Don't have an account?";
  
  // Pizza Related
  static const String pizza = 'Pizza';
  static const String size = 'Size';
  static const String small = 'Small';
  static const String medium = 'Medium';
  static const String large = 'Large';
  static const String toppings = 'Toppings';
  static const String addToCart = 'Add to Cart';
  static const String quantity = 'Quantity';
  static const String price = 'Price';
  static const String description = 'Description';
  
  // Cart
  static const String myCart = 'My Cart';
  static const String subtotal = 'Subtotal';
  static const String deliveryFee = 'Delivery Fee';
  static const String discount = 'Discount';
  static const String total = 'Total';
  static const String proceedToCheckout = 'Proceed to Checkout';
  static const String promoCode = 'Promo Code';
  static const String apply = 'Apply';
  static const String remove = 'Remove';
  
  // Checkout
  static const String checkout = 'Checkout';
  static const String deliveryAddress = 'Delivery Address';
  static const String deliveryTime = 'Delivery Time';
  static const String paymentMethod = 'Payment Method';
  static const String payAndOrder = 'Pay & Order';
  static const String instant = 'Instant';
  static const String schedule = 'Schedule';
  static const String selectTime = 'Select Time';
  static const String change = 'Change';
  
  // Payment
  static const String cashOnDelivery = 'Cash on Delivery';
  static const String creditCard = 'Credit Card';
  static const String debitCard = 'Debit Card';
  static const String easyPaisa = 'EasyPaisa';
  static const String jazzCash = 'JazzCash';
  
  // Orders
  static const String orderHistory = 'Order History';
  static const String orderTracking = 'Order Tracking';
  static const String pending = 'Pending';
  static const String preparing = 'Preparing';
  static const String outForDelivery = 'Out for Delivery';
  static const String delivered = 'Delivered';
  static const String cancelled = 'Cancelled';
  static const String reorder = 'Reorder';
  static const String orderDetails = 'Order Details';
  
  // Profile
  static const String editProfile = 'Edit Profile';
  static const String savedAddresses = 'Saved Addresses';
  static const String addAddress = 'Add Address';
  static const String currentLocation = 'Current Location';
  
  // Common
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String categories = 'Categories';
  static const String popular = 'Popular';
  static const String bestSellers = 'Best Sellers';
  static const String offers = 'Offers';
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String update = 'Update';
  static const String close = 'Close';
  static const String done = 'Done';
}

class AppConstants {
  // API
  static const String baseUrl = 'https://api.pizzaexpress.com';
  static const String apiVersion = 'v1';
  
  // Storage Keys
  static const String userToken = 'user_token';
  static const String userInfo = 'user_info';
  static const String cartItems = 'cart_items';
  static const String savedAddresses = 'saved_addresses';
  
  // Delivery
  static const double defaultDeliveryFee = 2.0;
  static const int defaultDeliveryTime = 30; // minutes
  static const double freeDeliveryThreshold = 50.0;
  
  // Pizza
  static const List<String> pizzaSizes = ['Small', 'Medium', 'Large'];
  static const List<String> pizzaToppings = [
    'Extra Cheese',
    'Pepperoni',
    'Mushrooms',
    'Onions',
    'Sausage',
    'Bacon',
    'Olives',
    'Bell Peppers',
    'Pineapple',
    'Jalapeños'
  ];
  
  // Payment Methods
  static const List<String> paymentMethods = [
    'Cash on Delivery',
    'EasyPaisa',
    'JazzCash',
    'Credit Card',
    'Debit Card'
  ];
  
  // Order Status
  static const List<String> orderStatuses = [
    'Pending',
    'Confirmed',
    'Preparing',
    'Out for Delivery',
    'Delivered',
    'Cancelled'
  ];
}
