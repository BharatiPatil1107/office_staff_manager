import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/data/services/hive_service.dart';
import 'app/data/services/settings_service.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetStorage
  await GetStorage.init();

  // Initialize Hive Service
  await Get.putAsync(() => HiveService().init());

  // Initialize Settings Service (for theme and login persistence)
  await Get.putAsync(() => SettingsService().init());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsService>();

    // Determine initial route based on login state
    String initialRoute = Routes.LOGIN;
    if (settings.isLoggedIn.value) {
      if (settings.userRole.value == 'manager') {
        initialRoute = Routes.HOME;
      } else if (settings.userRole.value == 'staff') {
        initialRoute = Routes.STAFF_PORTAL;
      }
    }

    return GetMaterialApp(
      title: 'Office Staff Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settings.savedThemeMode,
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    );
  }
}
