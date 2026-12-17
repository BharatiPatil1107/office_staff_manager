import 'package:get/get.dart';
import 'daily_entry_controller.dart';

class DailyEntryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DailyEntryController>(() => DailyEntryController());
  }
}
