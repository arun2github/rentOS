import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/info_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../controller/profile_controller.dart';

/// Profile screen view - user profile and settings
class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = controller.profile.value;
          if (profile == null) {
            return const Center(child: Text('No profile data'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                // Title
                Text(
                  'Profile',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 24),

                // Profile card
                InfoCard(
                  title: profile.name,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Avatar
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          profile.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Name
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 4),
                      // Phone
                      Text(
                        profile.phone,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      // Edit button
                      TextButton.icon(
                        onPressed: controller.editProfile,
                        icon: const Icon(Icons.edit_rounded, size: 18),
                        label: const Text('Edit Profile'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // KYC Status
                InfoCard(
                  title: 'KYC Status',
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'KYC Verification',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profile.isKycVerified
                                ? 'Your KYC is verified'
                                : 'Complete your KYC',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      StatusBadge(
                        status: profile.isKycVerified
                            ? BadgeStatus.verified
                            : BadgeStatus.pending,
                        customText: profile.isKycVerified
                            ? 'Verified'
                            : 'Pending',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Rent Passport Score
                InfoCard(
                  title: 'Rent Passport',
                  onTap: controller.viewRentPassport,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Rent Passport Score',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: AppColors.iconSecondary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            profile.rentPassportScore.toString(),
                            style: Theme.of(context).textTheme.displayLarge
                                ?.copyWith(color: AppColors.success),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '/ 900',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: profile.rentPassportScore / 900,
                        backgroundColor: AppColors.border,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Excellent score! Keep it up.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Menu items
                Text(
                  'Settings',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),

                _buildMenuItem(
                  context,
                  'Documents',
                  Icons.description_rounded,
                  controller.viewDocuments,
                ),
                const SizedBox(height: 8),
                _buildMenuItem(
                  context,
                  'Help & Support',
                  Icons.help_outline_rounded,
                  () {
                    Get.snackbar(
                      'Info',
                      'Opening help center...',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const SizedBox(height: 8),
                _buildMenuItem(
                  context,
                  'About',
                  Icons.info_outline_rounded,
                  () {
                    Get.snackbar(
                      'Info',
                      'RentOS v1.0.0',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Logout button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: controller.logout,
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Logout'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InfoCard(
      title: title,
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.iconPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.bodyLarge),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: AppColors.iconSecondary,
          ),
        ],
      ),
    );
  }
}
