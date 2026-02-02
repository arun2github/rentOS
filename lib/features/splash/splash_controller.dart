import 'package:get/get.dart';
import '../../routes/app_routes.dart';

/// Controller for Splash screen
/// Handles navigation after delay
class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _navigateToLogin();
  }

  void _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    Get.offAllNamed(AppRoutes.login);
  }
}
