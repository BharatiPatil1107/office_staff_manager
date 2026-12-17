import 'package:get/get.dart';
import '../../data/models/staff_model.dart';
import '../../data/services/hive_service.dart';
import '../daily_entry/daily_entry_controller.dart';
import '../daily_entry/daily_entry_form_view.dart';

class StaffPortalController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();
  final RxList<Staff> staffList = <Staff>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadStaff();
  }

  void loadStaff() {
    staffList.assignAll(_hiveService.getAllStaff());
  }

  void openStaffEntry(Staff staff) {
    // Ensure DailyEntryController is available
    if (!Get.isRegistered<DailyEntryController>()) {
      Get.put(DailyEntryController());
    }

    final controller = Get.find<DailyEntryController>();
    controller.prepareEntryForm(staff.id);

    Get.to(() => DailyEntryFormView(staff: staff));
  }
}
