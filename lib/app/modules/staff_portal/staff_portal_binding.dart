import 'package:get/get.dart';
import 'staff_portal_controller.dart';

class StaffPortalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StaffPortalController>(() => StaffPortalController());
  }
}
