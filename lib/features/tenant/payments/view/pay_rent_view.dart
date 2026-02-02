import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/primary_button.dart';
import '../controller/payments_controller.dart';

/// Pay rent screen view
class PayRentView extends GetView<PaymentsController> {
  const PayRentView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the unpaid payment
    final unpaidPayment = controller.paymentHistory.firstWhereOrNull(
      (p) => !p.isPaid,
    );

    if (unpaidPayment == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pay Rent')),
        body: const Center(child: Text('No pending payments')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Pay Rent')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Payment details card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.primary),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Rent Amount',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '₹${unpaidPayment.amount.toStringAsFixed(0)}',
                            style: Theme.of(context).textTheme.displayLarge
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${unpaidPayment.month} ${unpaidPayment.year}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Payment details
                    _buildDetailRow(context, 'Due Date', unpaidPayment.dueDate),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      context,
                      'Late Fee',
                      'None',
                      valueColor: AppColors.success,
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      context,
                      'Payment Method',
                      'UPI / Card / Net Banking',
                    ),
                    const SizedBox(height: 24),

                    // Info box
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.success.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            color: AppColors.success,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Payment is secured and processed through our trusted payment gateway',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: AppColors.success),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Pay button
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Obx(
                () => PrimaryButton(
                  text: 'Pay ₹${unpaidPayment.amount.toStringAsFixed(0)}',
                  isLoading: controller.isPaymentProcessing.value,
                  onPressed: () {
                    controller.payRent(unpaidPayment.amount);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
