import 'package:get/get.dart';
import '../../features/auth/controller/auth_controller.dart';

/// Initial bindings - inject controllers that need to be available globally
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Put AuthController as a singleton
    Get.put(AuthController(), permanent: true);
  }
}
