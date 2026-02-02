import 'package:get/get.dart';
import '../features/splash/splash_view.dart';
import '../features/splash/splash_controller.dart';
import '../features/auth/view/login_view.dart';
import '../features/auth/view/otp_view.dart';
import '../features/auth/controller/auth_controller.dart';
import '../features/tenant/main_app/view/main_app_view.dart';
import '../features/tenant/main_app/controller/main_app_controller.dart';
import '../features/tenant/payments/view/pay_rent_view.dart';
import '../features/tenant/home/view/property_detail_view.dart';
import 'app_routes.dart';

/// GetX pages configuration with bindings
class AppPages {
  static final pages = [
    // Splash
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),

    // Auth
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController());
      }),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController());
      }),
    ),

    // Main App
    GetPage(
      name: AppRoutes.mainApp,
      page: () => const MainAppView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MainAppController());
      }),
    ),

    // Pay Rent
    GetPage(name: AppRoutes.payRent, page: () => const PayRentView()),

    // Property Detail
    GetPage(name: '/property-detail', page: () => const PropertyDetailView()),
  ];
}
