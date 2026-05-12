import 'package:uuid/uuid.dart';
import 'user.dart';
import 'pizza.dart';

enum OrderStatus { pending, confirmed, preparing, outForDelivery, delivered, cancelled }

enum PaymentMethod { cashOnDelivery, easyPaisa, jazzCash, creditCard, debitCard }

enum DeliveryType { instant, scheduled }

class Order {
  final String id;
  final User user;
  final List<CartItem> items;
  final Address deliveryAddress;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final DeliveryType deliveryType;
  final DateTime? scheduledDeliveryTime;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double total;
  final String? promoCode;
  final String? instructions;
  final DateTime createdAt;
  final DateTime? confirmedAt;
  final DateTime? preparingAt;
  final DateTime? outForDeliveryAt;
  final DateTime? deliveredAt;
  final String? trackingId;
  final String? deliveryPartnerName;
  final String? deliveryPartnerPhone;
  final double? deliveryPartnerLatitude;
  final double? deliveryPartnerLongitude;

  Order({
    String? id,
    required this.user,
    required this.items,
    required this.deliveryAddress,
    this.status = OrderStatus.pending,
    required this.paymentMethod,
    this.deliveryType = DeliveryType.instant,
    this.scheduledDeliveryTime,
    double? subtotal,
    double? deliveryFee,
    this.discount = 0.0,
    double? total,
    this.promoCode,
    this.instructions,
    DateTime? createdAt,
    this.confirmedAt,
    this.preparingAt,
    this.outForDeliveryAt,
    this.deliveredAt,
    this.trackingId,
    this.deliveryPartnerName,
    this.deliveryPartnerPhone,
    this.deliveryPartnerLatitude,
    this.deliveryPartnerLongitude,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now(),
       subtotal = subtotal ?? items.fold(0.0, (sum, item) => sum + item.totalPrice),
       deliveryFee = deliveryFee ?? 2.0,
       total = total ?? (items.fold(0.0, (sum, item) => sum + item.totalPrice) + 2.0);

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      user: User.fromJson(json['user']),
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItem.fromJson(item))
          .toList(),
      deliveryAddress: Address.fromJson(json['delivery_address']),
      status: OrderStatus.values.firstWhere(
        (status) => status.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (method) => method.name == json['payment_method'],
        orElse: () => PaymentMethod.cashOnDelivery,
      ),
      deliveryType: DeliveryType.values.firstWhere(
        (type) => type.name == json['delivery_type'],
        orElse: () => DeliveryType.instant,
      ),
      scheduledDeliveryTime: json['scheduled_delivery_time'] != null
          ? DateTime.parse(json['scheduled_delivery_time'])
          : null,
      subtotal: (json['subtotal'] ?? 0.0).toDouble(),
      deliveryFee: (json['delivery_fee'] ?? 0.0).toDouble(),
      discount: (json['discount'] ?? 0.0).toDouble(),
      total: (json['total'] ?? 0.0).toDouble(),
      promoCode: json['promo_code'],
      instructions: json['instructions'],
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      confirmedAt: json['confirmed_at'] != null
          ? DateTime.parse(json['confirmed_at'])
          : null,
      preparingAt: json['preparing_at'] != null
          ? DateTime.parse(json['preparing_at'])
          : null,
      outForDeliveryAt: json['out_for_delivery_at'] != null
          ? DateTime.parse(json['out_for_delivery_at'])
          : null,
      deliveredAt: json['delivered_at'] != null
          ? DateTime.parse(json['delivered_at'])
          : null,
      trackingId: json['tracking_id'],
      deliveryPartnerName: json['delivery_partner_name'],
      deliveryPartnerPhone: json['delivery_partner_phone'],
      deliveryPartnerLatitude: json['delivery_partner_latitude']?.toDouble(),
      deliveryPartnerLongitude: json['delivery_partner_longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'items': items.map((item) => item.toJson()).toList(),
      'delivery_address': deliveryAddress.toJson(),
      'status': status.name,
      'payment_method': paymentMethod.name,
      'delivery_type': deliveryType.name,
      'scheduled_delivery_time': scheduledDeliveryTime?.toIso8601String(),
      'subtotal': subtotal,
      'delivery_fee': deliveryFee,
      'discount': discount,
      'total': total,
      'promo_code': promoCode,
      'instructions': instructions,
      'created_at': createdAt.toIso8601String(),
      'confirmed_at': confirmedAt?.toIso8601String(),
      'preparing_at': preparingAt?.toIso8601String(),
      'out_for_delivery_at': outForDeliveryAt?.toIso8601String(),
      'delivered_at': deliveredAt?.toIso8601String(),
      'tracking_id': trackingId,
      'delivery_partner_name': deliveryPartnerName,
      'delivery_partner_phone': deliveryPartnerPhone,
      'delivery_partner_latitude': deliveryPartnerLatitude,
      'delivery_partner_longitude': deliveryPartnerLongitude,
    };
  }

  Order copyWith({
    String? id,
    User? user,
    List<CartItem>? items,
    Address? deliveryAddress,
    OrderStatus? status,
    PaymentMethod? paymentMethod,
    DeliveryType? deliveryType,
    DateTime? scheduledDeliveryTime,
    double? subtotal,
    double? deliveryFee,
    double? discount,
    double? total,
    String? promoCode,
    String? instructions,
    DateTime? createdAt,
    DateTime? confirmedAt,
    DateTime? preparingAt,
    DateTime? outForDeliveryAt,
    DateTime? deliveredAt,
    String? trackingId,
    String? deliveryPartnerName,
    String? deliveryPartnerPhone,
    double? deliveryPartnerLatitude,
    double? deliveryPartnerLongitude,
  }) {
    return Order(
      id: id ?? this.id,
      user: user ?? this.user,
      items: items ?? this.items,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      deliveryType: deliveryType ?? this.deliveryType,
      scheduledDeliveryTime: scheduledDeliveryTime ?? this.scheduledDeliveryTime,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      promoCode: promoCode ?? this.promoCode,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      preparingAt: preparingAt ?? this.preparingAt,
      outForDeliveryAt: outForDeliveryAt ?? this.outForDeliveryAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      trackingId: trackingId ?? this.trackingId,
      deliveryPartnerName: deliveryPartnerName ?? this.deliveryPartnerName,
      deliveryPartnerPhone: deliveryPartnerPhone ?? this.deliveryPartnerPhone,
      deliveryPartnerLatitude: deliveryPartnerLatitude ?? this.deliveryPartnerLatitude,
      deliveryPartnerLongitude: deliveryPartnerLongitude ?? this.deliveryPartnerLongitude,
    );
  }

  String get statusDisplay {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get paymentMethodDisplay {
    switch (paymentMethod) {
      case PaymentMethod.cashOnDelivery:
        return 'Cash on Delivery';
      case PaymentMethod.easyPaisa:
        return 'EasyPaisa';
      case PaymentMethod.jazzCash:
        return 'JazzCash';
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
    }
  }

  String get deliveryTypeDisplay {
    switch (deliveryType) {
      case DeliveryType.instant:
        return 'Instant Delivery';
      case DeliveryType.scheduled:
        return 'Scheduled Delivery';
    }
  }

  Duration? get estimatedPreparationTime {
    return Duration(minutes: items.fold(0, (sum, item) => 
      sum + item.pizza.preparationTime));
  }

  DateTime? get estimatedDeliveryTime {
    if (deliveryType == DeliveryType.instant) {
      return createdAt.add(Duration(minutes: 30));
    } else {
      return scheduledDeliveryTime;
    }
  }
}

class PromoCode {
  final String id;
  final String code;
  final String description;
  final double discountPercentage;
  final double maxDiscount;
  final double minOrderAmount;
  final int usageLimit;
  final int usedCount;
  final DateTime validFrom;
  final DateTime validUntil;
  final bool isActive;

  PromoCode({
    String? id,
    required this.code,
    required this.description,
    required this.discountPercentage,
    required this.maxDiscount,
    required this.minOrderAmount,
    this.usageLimit = 100,
    this.usedCount = 0,
    required this.validFrom,
    required this.validUntil,
    this.isActive = true,
  }) : id = id ?? const Uuid().v4();

  factory PromoCode.fromJson(Map<String, dynamic> json) {
    return PromoCode(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
      description: json['description'] ?? '',
      discountPercentage: (json['discount_percentage'] ?? 0.0).toDouble(),
      maxDiscount: (json['max_discount'] ?? 0.0).toDouble(),
      minOrderAmount: (json['min_order_amount'] ?? 0.0).toDouble(),
      usageLimit: json['usage_limit'] ?? 100,
      usedCount: json['used_count'] ?? 0,
      validFrom: DateTime.parse(json['valid_from'] ?? DateTime.now().toIso8601String()),
      validUntil: DateTime.parse(json['valid_until'] ?? DateTime.now().toIso8601String()),
      isActive: json['is_active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'description': description,
      'discount_percentage': discountPercentage,
      'max_discount': maxDiscount,
      'min_order_amount': minOrderAmount,
      'usage_limit': usageLimit,
      'used_count': usedCount,
      'valid_from': validFrom.toIso8601String(),
      'valid_until': validUntil.toIso8601String(),
      'is_active': isActive,
    };
  }

  bool isValid(double orderAmount) {
    final now = DateTime.now();
    return isActive &&
           now.isAfter(validFrom) &&
           now.isBefore(validUntil) &&
           orderAmount >= minOrderAmount &&
           usedCount < usageLimit;
  }

  double calculateDiscount(double orderAmount) {
    if (!isValid(orderAmount)) return 0.0;
    
    double discount = orderAmount * (discountPercentage / 100);
    return discount > maxDiscount ? maxDiscount : discount;
  }
}
