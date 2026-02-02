import 'package:get/get.dart';
import '../model/payment_model.dart';

/// Payments Controller - handles payment logic
class PaymentsController extends GetxController {
  // Observable state
  final RxList<PaymentModel> paymentHistory = <PaymentModel>[].obs;
  final isLoading = false.obs;
  final isPaymentProcessing = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPaymentHistory();
  }

  // Load payment history (dummy data for now)
  void loadPaymentHistory() async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy data
    paymentHistory.value = [
      PaymentModel(
        id: '1',
        amount: 15000,
        month: 'February',
        year: '2026',
        isPaid: false,
        dueDate: '5th Feb 2026',
      ),
      PaymentModel(
        id: '2',
        amount: 15000,
        month: 'January',
        year: '2026',
        isPaid: true,
        paidDate: '3rd Jan 2026',
        dueDate: '5th Jan 2026',
        transactionId: 'TXN123456789',
      ),
      PaymentModel(
        id: '3',
        amount: 15000,
        month: 'December',
        year: '2025',
        isPaid: true,
        paidDate: '4th Dec 2025',
        dueDate: '5th Dec 2025',
        transactionId: 'TXN987654321',
      ),
    ];

    isLoading.value = false;
  }

  // Pay rent
  void payRent(double amount) async {
    isPaymentProcessing.value = true;

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));

    // Update payment status (in production, call API here)
    final index = paymentHistory.indexWhere((p) => !p.isPaid);
    if (index != -1) {
      paymentHistory[index] = PaymentModel(
        id: paymentHistory[index].id,
        amount: paymentHistory[index].amount,
        month: paymentHistory[index].month,
        year: paymentHistory[index].year,
        isPaid: true,
        paidDate: '30th Jan 2026',
        dueDate: paymentHistory[index].dueDate,
        transactionId: 'TXN${DateTime.now().millisecondsSinceEpoch}',
      );
    }

    isPaymentProcessing.value = false;

    Get.back();
    Get.snackbar(
      'Success',
      'Payment of ₹${amount.toStringAsFixed(0)} completed successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Download receipt
  void downloadReceipt(String transactionId) {
    Get.snackbar(
      'Success',
      'Receipt downloaded for $transactionId',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
