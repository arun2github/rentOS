import 'package:get/get.dart';

/// Main App Controller - handles bottom navigation
class MainAppController extends GetxController {
  // Observable state for current tab index
  final currentIndex = 0.obs;

  // Change tab
  void changeTab(int index) {
    currentIndex.value = index;
  }
}
