import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class LoginController extends GetxController {
  void toggleTheme() {
    if (Get.isDarkMode) {
      Get.changeThemeMode(ThemeMode.light);
    } else {
      Get.changeThemeMode(ThemeMode.dark);
    }
  }

  void loginAsManager() {
    Get.offNamed(Routes.HOME);
  }

  void loginAsStaff() {
    Get.offNamed(Routes.STAFF_PORTAL);
  }
}
