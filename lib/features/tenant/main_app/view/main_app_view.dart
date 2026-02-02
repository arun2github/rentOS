import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../home/view/home_view.dart';
import '../../home/controller/home_controller.dart';
import '../../payments/view/payments_view.dart';
import '../../payments/controller/payments_controller.dart';
import '../../property/view/property_view.dart';
import '../../property/controller/property_controller.dart';
import '../../maintenance/view/maintenance_view.dart';
import '../../maintenance/controller/maintenance_controller.dart';
import '../../profile/view/profile_view.dart';
import '../../profile/controller/profile_controller.dart';
import '../controller/main_app_controller.dart';

/// Main app view - bottom navigation bar with all tabs
class MainAppView extends GetView<MainAppController> {
  const MainAppView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize all tab controllers
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => PaymentsController());
    Get.lazyPut(() => PropertyController());
    Get.lazyPut(() => MaintenanceController());
    Get.lazyPut(() => ProfileController());

    final List<Widget> pages = [
      const HomeView(),
      const PaymentsView(),
      const PropertyView(),
      const MaintenanceView(),
      const ProfileView(),
    ];

    return Scaffold(
      body: Obx(
        () =>
            IndexedStack(index: controller.currentIndex.value, children: pages),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: controller.changeTab,
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textSecondary,
              selectedFontSize: 12,
              unselectedFontSize: 11,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.payment_rounded),
                  label: 'Payments',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.apartment_rounded),
                  label: 'Property',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.build_rounded),
                  label: 'Support',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
