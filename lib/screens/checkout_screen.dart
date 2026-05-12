import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../models/order.dart';
import '../models/user.dart';
import '../constants/app_constants.dart';
import '../constants/app_theme.dart';
import '../widgets/custom_button.dart';
import 'payment_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  Address? _selectedAddress;
  DeliveryType _deliveryType = DeliveryType.instant;
  DateTime? _scheduledDeliveryTime;
  PaymentMethod _selectedPaymentMethod = PaymentMethod.cashOnDelivery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.checkout,
          style: AppTheme.heading3.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer2<CartProvider, AuthProvider>(
        builder: (context, cartProvider, authProvider, child) {
          if (cartProvider.isEmpty) {
            return const Center(
              child: Text('Your cart is empty'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Delivery Address Section
                _buildSectionTitle('Delivery Address'),
                const SizedBox(height: 12),
                _buildDeliveryAddressSection(authProvider),
                
                const SizedBox(height: 24),
                
                // Delivery Time Section
                _buildSectionTitle('Delivery Time'),
                const SizedBox(height: 12),
                _buildDeliveryTimeSection(),
                
                const SizedBox(height: 24),
                
                // Payment Method Section
                _buildSectionTitle('Payment Method'),
                const SizedBox(height: 12),
                _buildPaymentMethodSection(),
                
                const SizedBox(height: 24),
                
                // Order Summary
                _buildSectionTitle('Order Summary'),
                const SizedBox(height: 12),
                _buildOrderSummary(cartProvider),
                
                const SizedBox(height: 32),
                
                // Pay & Order Button
                CustomButton(
                  text: 'Pay & Order',
                  onPressed: () => _placeOrder(cartProvider, authProvider),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTheme.subtitle1.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildDeliveryAddressSection(AuthProvider authProvider) {
    // Mock address - in real app, this would come from user's saved addresses
    final mockAddress = Address(
      id: '1',
      title: 'Home',
      street: '4517 Washington Ave.',
      city: 'Manchester',
      state: 'Kentucky',
      zipCode: '39495',
      latitude: 37.4316,
      longitude: -78.6569,
      isDefault: true,
    );

    final address = _selectedAddress ?? mockAddress;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on,
            color: AppColors.primary,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address.title,
                  style: AppTheme.subtitle2.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  address.fullAddress,
                  style: AppTheme.bodyText2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              // TODO: Navigate to address selection
              _showAddressSelectionBottomSheet();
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
    );
  }

  Widget _buildDeliveryTimeSection() {
    return Column(
      children: [
        // Instant Delivery
        GestureDetector(
          onTap: () {
            setState(() {
              _deliveryType = DeliveryType.instant;
              _scheduledDeliveryTime = null;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _deliveryType == DeliveryType.instant
                  ? AppColors.primary.withOpacity(0.1)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _deliveryType == DeliveryType.instant
                    ? AppColors.primary
                    : AppColors.borderColor,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time,
                  color: _deliveryType == DeliveryType.instant
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Instant ${AppConstants.defaultDeliveryTime} Min',
                        style: AppTheme.subtitle2.copyWith(
                          color: _deliveryType == DeliveryType.instant
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Fast delivery to your doorstep',
                        style: AppTheme.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Radio<DeliveryType>(
                  value: DeliveryType.instant,
                  groupValue: _deliveryType,
                  onChanged: (value) {
                    setState(() {
                      _deliveryType = value!;
                      _scheduledDeliveryTime = null;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 12),
        
        // Scheduled Delivery
        GestureDetector(
          onTap: () {
            setState(() {
              _deliveryType = DeliveryType.scheduled;
            });
            _showDateTimePicker();
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _deliveryType == DeliveryType.scheduled
                  ? AppColors.primary.withOpacity(0.1)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _deliveryType == DeliveryType.scheduled
                    ? AppColors.primary
                    : AppColors.borderColor,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.schedule,
                  color: _deliveryType == DeliveryType.scheduled
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _scheduledDeliveryTime != null
                            ? 'Schedule - ${_formatDateTime(_scheduledDeliveryTime!)}'
                            : 'Schedule Select Time',
                        style: AppTheme.subtitle2.copyWith(
                          color: _deliveryType == DeliveryType.scheduled
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Choose your preferred delivery time',
                        style: AppTheme.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Radio<DeliveryType>(
                  value: DeliveryType.scheduled,
                  groupValue: _deliveryType,
                  onChanged: (value) {
                    setState(() {
                      _deliveryType = value!;
                    });
                    _showDateTimePicker();
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSection() {
    final paymentMethods = [
      {'method': PaymentMethod.creditCard, 'name': 'Visa', 'last4': '4245'},
      {'method': PaymentMethod.debitCard, 'name': 'NC', 'last4': '6789'},
      {'method': PaymentMethod.cashOnDelivery, 'name': 'Cash', 'last4': ''},
    ];

    return Column(
      children: paymentMethods.map((paymentData) {
        final method = paymentData['method'] as PaymentMethod;
        final name = paymentData['name'] as String;
        final last4 = paymentData['last4'] as String;
        final isSelected = _selectedPaymentMethod == method;

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedPaymentMethod = method;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.borderColor,
              ),
            ),
            child: Row(
              children: [
                // Payment Icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getPaymentIcon(method),
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    size: 24,
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Payment Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getPaymentMethodName(method),
                        style: AppTheme.subtitle2.copyWith(
                          color: isSelected ? AppColors.primary : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (last4.isNotEmpty)
                        Text(
                          '**** **** **** $last4',
                          style: AppTheme.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                
                Radio<PaymentMethod>(
                  value: method,
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value!;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildOrderSummary(CartProvider cartProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', '\$${cartProvider.subtotal.toStringAsFixed(2)}'),
          const SizedBox(height: 8),
          _buildSummaryRow('Delivery Fee', '\$${cartProvider.deliveryFee.toStringAsFixed(2)}'),
          if (cartProvider.discount > 0) ...[
            const SizedBox(height: 8),
            _buildSummaryRow('Discount', '-\$${cartProvider.discount.toStringAsFixed(2)}',
                isDiscount: true),
          ],
          const Divider(height: 24),
          _buildSummaryRow('Total Amount', '\$${cartProvider.total.toStringAsFixed(2)}',
              isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isDiscount = false, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTheme.subtitle1.copyWith(fontWeight: FontWeight.w600)
              : AppTheme.bodyText2,
        ),
        Text(
          value,
          style: isTotal
              ? AppTheme.price.copyWith(fontSize: 20)
              : AppTheme.bodyText2.copyWith(
                  color: isDiscount ? AppColors.success : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }

  IconData _getPaymentIcon(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.creditCard:
      case PaymentMethod.debitCard:
        return Icons.credit_card;
      case PaymentMethod.cashOnDelivery:
        return Icons.money;
      case PaymentMethod.easyPaisa:
        return Icons.account_balance_wallet;
      case PaymentMethod.jazzCash:
        return Icons.account_balance_wallet;
    }
  }

  String _getPaymentMethodName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
      case PaymentMethod.cashOnDelivery:
        return 'Cash on Delivery';
      case PaymentMethod.easyPaisa:
        return 'EasyPaisa';
      case PaymentMethod.jazzCash:
        return 'JazzCash';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _showAddressSelectionBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Select Delivery Address',
                style: AppTheme.subtitle1,
              ),
              const SizedBox(height: 20),
              // TODO: Add list of saved addresses
              ListTile(
                title: const Text('Home'),
                subtitle: const Text('4517 Washington Ave. Manchester, Kentucky 39495'),
                trailing: const Icon(Icons.check, color: AppColors.primary),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Work'),
                subtitle: const Text('123 Office Street, Business District'),
                trailing: const Icon(Icons.add),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'Add New Address',
                onPressed: () {
                  Navigator.pop(context);
                  // TODO: Navigate to add address screen
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDateTimePicker() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    ).then((date) {
      if (date != null) {
        showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(
            DateTime.now().add(const Duration(hours: 2)),
          ),
        ).then((time) {
          if (time != null) {
            setState(() {
              _scheduledDeliveryTime = DateTime(
                date.year,
                date.month,
                date.day,
                time.hour,
                time.minute,
              );
              _deliveryType = DeliveryType.scheduled;
            });
          }
        });
      }
    });
  }

  void _placeOrder(CartProvider cartProvider, AuthProvider authProvider) {
    // Create mock order
    final order = Order(
      user: authProvider.user!,
      items: cartProvider.items,
      deliveryAddress: _selectedAddress ?? Address(
        id: '1',
        title: 'Home',
        street: '4517 Washington Ave.',
        city: 'Manchester',
        state: 'Kentucky',
        zipCode: '39495',
        latitude: 37.4316,
        longitude: -78.6569,
      ),
      paymentMethod: _selectedPaymentMethod,
      deliveryType: _deliveryType,
      scheduledDeliveryTime: _scheduledDeliveryTime,
      subtotal: cartProvider.subtotal,
      deliveryFee: cartProvider.deliveryFee,
      discount: cartProvider.discount,
      total: cartProvider.total,
      promoCode: cartProvider.appliedPromoCode,
    );

    // Clear cart
    cartProvider.clearCart();

    // Navigate to success screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentSuccessScreen(order: order),
      ),
    );
  }
}
