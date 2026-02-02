import 'package:get/get.dart';
import '../model/user_model.dart';
import '../../../routes/app_routes.dart';

/// Auth Controller - handles authentication logic
class AuthController extends GetxController {
  // Observable state
  final phone = ''.obs;
  final otp = ''.obs;
  final isLoading = false.obs;
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  // Login with phone
  void loginWithPhone(String phoneNumber) {
    if (phoneNumber.isEmpty || phoneNumber.length < 10) {
      Get.snackbar(
        'Error',
        'Please enter a valid phone number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    phone.value = phoneNumber;

    // Simulate OTP send (in production, call API here)
    Get.snackbar(
      'Success',
      'OTP sent to $phoneNumber',
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.toNamed(AppRoutes.otp);
  }

  // Verify OTP
  void verifyOtp(String otpCode) async {
    if (otpCode.isEmpty || otpCode.length < 4) {
      Get.snackbar(
        'Error',
        'Please enter a valid OTP',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Dummy verification (accept any 4+ digit OTP)
    if (otpCode.length >= 4) {
      // Create dummy user
      currentUser.value = UserModel(
        id: '1',
        name: 'John Doe',
        phone: phone.value,
        isKycVerified: true,
        rentPassportScore: 750,
      );

      isLoading.value = false;

      Get.snackbar(
        'Success',
        'Login successful!',
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAllNamed(AppRoutes.mainApp);
    } else {
      isLoading.value = false;
      Get.snackbar('Error', 'Invalid OTP', snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Logout
  void logout() {
    currentUser.value = null;
    phone.value = '';
    otp.value = '';
    Get.offAllNamed(AppRoutes.login);
  }
}
