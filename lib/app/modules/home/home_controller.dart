import 'package:get/get.dart';
import '../../data/services/hive_service.dart';

class HomeController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();

  final RxString teaCount = '0'.obs;
  final RxString coffeeCount = '0'.obs;
  final RxString waterCount = '0'.obs;
  final RxString cleaningStatus = 'No'.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  void loadDashboard() {
    final now = DateTime.now();
    final todayEntries = _hiveService.getEntriesForDate(now);

    int t = 0;
    int c = 0;
    int w = 0;
    int clean = 0;

    for (var e in todayEntries) {
      if (!e.isAbsent) {
        t += e.teaCount;
        c += e.coffeeCount;
        w += e.waterCount;
        if (e.isCleaningDone) clean++;
      }
    }

    teaCount.value = t.toString();
    coffeeCount.value = c.toString();
    waterCount.value = w.toString();
    cleaningStatus.value = clean > 0 ? 'Yes ($clean)' : 'No';
  }
}
