import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/profile_model.dart';
import '../../../auth/controller/auth_controller.dart';

/// Profile Controller - handles profile logic
class ProfileController extends GetxController {
  // Observable state
  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // Load profile data (dummy data for now)
  void loadProfile() async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy data
    profile.value = ProfileModel(
      name: 'John Doe',
      phone: '+91 9876543210',
      email: 'john.doe@example.com',
      isKycVerified: true,
      rentPassportScore: 750,
    );

    isLoading.value = false;
  }

  // Edit profile
  void editProfile() {
    Get.snackbar(
      'Info',
      'Edit profile functionality coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // View documents
  void viewDocuments() {
    Get.snackbar(
      'Info',
      'Opening documents...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // View rent passport
  void viewRentPassport() {
    Get.snackbar(
      'Info',
      'Opening rent passport details...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Logout
  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Get.back();
              final authController = Get.find<AuthController>();
              authController.logout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
