import 'package:uuid/uuid.dart';

enum PizzaSize { small, medium, large }

class Pizza {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final Map<PizzaSize, double> prices;
  final String category;
  final List<String> toppings;
  final bool isPopular;
  final bool isVegetarian;
  final double rating;
  final int reviewCount;
  final int preparationTime;
  final List<String> ingredients;

  Pizza({
    String? id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.prices,
    required this.category,
    this.toppings = const [],
    this.isPopular = false,
    this.isVegetarian = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.preparationTime = 20,
    this.ingredients = const [],
  }) : id = id ?? const Uuid().v4();

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      prices: (json['prices'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          PizzaSize.values.firstWhere(
            (size) => size.name == key,
            orElse: () => PizzaSize.medium,
          ),
          (value as num).toDouble(),
        ),
      ),
      category: json['category'] ?? '',
      toppings: List<String>.from(json['toppings'] ?? []),
      isPopular: json['is_popular'] ?? false,
      isVegetarian: json['is_vegetarian'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      preparationTime: json['preparation_time'] ?? 20,
      ingredients: List<String>.from(json['ingredients'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'prices': prices.map((key, value) => MapEntry(key.name, value)),
      'category': category,
      'toppings': toppings,
      'is_popular': isPopular,
      'is_vegetarian': isVegetarian,
      'rating': rating,
      'review_count': reviewCount,
      'preparation_time': preparationTime,
      'ingredients': ingredients,
    };
  }

  double getPriceForSize(PizzaSize size) {
    return prices[size] ?? prices[PizzaSize.medium] ?? 0.0;
  }

  Pizza copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    Map<PizzaSize, double>? prices,
    String? category,
    List<String>? toppings,
    bool? isPopular,
    bool? isVegetarian,
    double? rating,
    int? reviewCount,
    int? preparationTime,
    List<String>? ingredients,
  }) {
    return Pizza(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      prices: prices ?? this.prices,
      category: category ?? this.category,
      toppings: toppings ?? this.toppings,
      isPopular: isPopular ?? this.isPopular,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      preparationTime: preparationTime ?? this.preparationTime,
      ingredients: ingredients ?? this.ingredients,
    );
  }
}

class CartItem {
  final String id;
  final Pizza pizza;
  final PizzaSize size;
  final List<String> selectedToppings;
  final int quantity;
  final double itemPrice;
  final DateTime addedAt;

  CartItem({
    String? id,
    required this.pizza,
    required this.size,
    this.selectedToppings = const [],
    this.quantity = 1,
    double? itemPrice,
    DateTime? addedAt,
  }) : id = id ?? const Uuid().v4(),
       itemPrice = itemPrice ?? pizza.getPriceForSize(size),
       addedAt = addedAt ?? DateTime.now();

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? '',
      pizza: Pizza.fromJson(json['pizza']),
      size: PizzaSize.values.firstWhere(
        (size) => size.name == json['size'],
        orElse: () => PizzaSize.medium,
      ),
      selectedToppings: List<String>.from(json['selected_toppings'] ?? []),
      quantity: json['quantity'] ?? 1,
      itemPrice: (json['item_price'] ?? 0.0).toDouble(),
      addedAt: DateTime.parse(json['added_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pizza': pizza.toJson(),
      'size': size.name,
      'selected_toppings': selectedToppings,
      'quantity': quantity,
      'item_price': itemPrice,
      'added_at': addedAt.toIso8601String(),
    };
  }

  double get totalPrice {
    double basePrice = itemPrice;
    double toppingsPrice = selectedToppings.length * 0.99; // $0.99 per topping
    return (basePrice + toppingsPrice) * quantity;
  }

  CartItem copyWith({
    String? id,
    Pizza? pizza,
    PizzaSize? size,
    List<String>? selectedToppings,
    int? quantity,
    double? itemPrice,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      pizza: pizza ?? this.pizza,
      size: size ?? this.size,
      selectedToppings: selectedToppings ?? this.selectedToppings,
      quantity: quantity ?? this.quantity,
      itemPrice: itemPrice ?? this.itemPrice,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}

class Category {
  final String id;
  final String name;
  final String imageUrl;
  final String? icon;
  final int itemCount;

  Category({
    String? id,
    required this.name,
    required this.imageUrl,
    this.icon,
    this.itemCount = 0,
  }) : id = id ?? const Uuid().v4();

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['image_url'] ?? '',
      icon: json['icon'],
      itemCount: json['item_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_url': imageUrl,
      'icon': icon,
      'item_count': itemCount,
    };
  }

  Category copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? icon,
    int? itemCount,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      icon: icon ?? this.icon,
      itemCount: itemCount ?? this.itemCount,
    );
  }
}
