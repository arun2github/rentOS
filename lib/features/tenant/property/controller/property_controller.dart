import 'package:get/get.dart';
import '../model/property_model.dart';

/// Property Controller - handles property logic
class PropertyController extends GetxController {
  // Observable state
  final Rxn<PropertyModel> property = Rxn<PropertyModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPropertyData();
  }

  // Load property data (dummy data for now)
  void loadPropertyData() async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy data
    property.value = PropertyModel(
      id: '1',
      name: 'Sunrise Apartments',
      address: '123, MG Road, Bangalore - 560001',
      roomType: 'Private Room',
      bedInfo: 'Single Bed',
      leaseStartDate: '1st Jan 2026',
      leaseEndDate: '31st Dec 2026',
      amenities: ['WiFi', 'AC', 'Parking', 'Security', 'Water Supply'],
      moveInPhotosCount: 8,
    );

    isLoading.value = false;
  }

  // View lease
  void viewLease() {
    Get.snackbar(
      'Info',
      'Opening lease document...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // View move-in photos
  void viewMoveInPhotos() {
    Get.snackbar(
      'Info',
      'Opening move-in photos gallery...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
