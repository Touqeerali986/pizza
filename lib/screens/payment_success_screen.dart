import 'package:flutter/material.dart';
import '../models/order.dart';
import '../constants/app_constants.dart';
import '../constants/app_theme.dart';
import '../widgets/custom_button.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final Order order;

  const PaymentSuccessScreen({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 60,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Success Message
              Text(
                'Order Confirmed!',
                style: AppTheme.heading2,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                'Your order has been successfully placed and will be delivered soon.',
                style: AppTheme.bodyText1.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 32),
              
              // Order Details
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Details',
                      style: AppTheme.subtitle1,
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow('Order ID', '#${order.id.substring(0, 8)}'),
                    _buildDetailRow('Total Amount', '\$${order.total.toStringAsFixed(2)}'),
                    _buildDetailRow('Payment Method', order.paymentMethodDisplay),
                    _buildDetailRow('Delivery Time', order.deliveryTypeDisplay),
                    if (order.estimatedDeliveryTime != null)
                      _buildDetailRow(
                        'Estimated Delivery',
                        _formatDateTime(order.estimatedDeliveryTime!),
                      ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Buttons
              CustomButton(
                text: 'Track Order',
                onPressed: () {
                  // TODO: Navigate to order tracking
                  Navigator.pushReplacementNamed(context, '/orders');
                },
              ),
              
              const SizedBox(height: 16),
              
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: Text(
                  'Back to Home',
                  style: AppTheme.bodyText2.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTheme.bodyText2.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTheme.bodyText2.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
