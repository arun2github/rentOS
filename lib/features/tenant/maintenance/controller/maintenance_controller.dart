import 'package:get/get.dart';
import '../model/maintenance_model.dart';

/// Maintenance Controller - handles maintenance ticket logic
class MaintenanceController extends GetxController {
  // Observable state
  final RxList<MaintenanceModel> tickets = <MaintenanceModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTickets();
  }

  // Load maintenance tickets (dummy data for now)
  void loadTickets() async {
    isLoading.value = true;

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy data
    tickets.value = [
      MaintenanceModel(
        id: '1',
        title: 'Bathroom Tap Leaking',
        description: 'The tap in the bathroom is leaking continuously',
        status: 'Open',
        category: 'Plumbing',
        createdDate: '28th Jan 2026',
        priority: 'High',
      ),
      MaintenanceModel(
        id: '2',
        title: 'AC Not Cooling',
        description: 'Air conditioner is not cooling properly',
        status: 'Open',
        category: 'Electrical',
        createdDate: '25th Jan 2026',
        priority: 'Medium',
      ),
      MaintenanceModel(
        id: '3',
        title: 'Door Lock Issue',
        description: 'Main door lock is stuck',
        status: 'Resolved',
        category: 'General',
        createdDate: '20th Jan 2026',
        resolvedDate: '22nd Jan 2026',
        priority: 'Low',
      ),
    ];

    isLoading.value = false;
  }

  // Raise new ticket
  void raiseTicket(String title, String description, String category) {
    if (title.isEmpty || description.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Create new ticket (in production, call API here)
    final newTicket = MaintenanceModel(
      id: (tickets.length + 1).toString(),
      title: title,
      description: description,
      status: 'Open',
      category: category,
      createdDate: '30th Jan 2026',
      priority: 'Medium',
    );

    tickets.insert(0, newTicket);

    Get.back();
    Get.snackbar(
      'Success',
      'Maintenance request raised successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
