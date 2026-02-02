import 'package:get/get.dart';
import '../model/rent_model.dart';
import '../model/deposit_model.dart';
import '../../../../routes/app_routes.dart';

/// Home Controller - handles home screen logic
class HomeController extends GetxController {
  // Observable state
  final Rxn<RentModel> currentRent = Rxn<RentModel>();
  final Rxn<DepositModel> deposit = Rxn<DepositModel>();
  final isLoading = false.obs;
  final selectedCategory = 0.obs; // 0: For Sale, 1: For Rent, 2: PG/Hostel

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  // Change property category
  void changeCategory(int index) {
    selectedCategory.value = index;
  }

  // Load home data (dummy data for now)
  void loadHomeData() async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy data
    currentRent.value = RentModel(
      amount: 15000,
      isPaid: false,
      dueDate: '5th Feb 2026',
      month: 'February',
      year: '2026',
    );

    deposit.value = DepositModel(
      amount: 30000,
      status: 'Safe in Escrow',
      depositDate: '1st Jan 2026',
    );

    isLoading.value = false;
  }

  // Navigate to pay rent
  void navigateToPayRent() {
    Get.toNamed(AppRoutes.payRent);
  }

  // Navigate to raise maintenance
  void navigateToRaiseMaintenance() {
    Get.snackbar(
      'Info',
      'Navigating to raise maintenance request',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
