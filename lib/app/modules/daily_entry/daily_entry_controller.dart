import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/staff_model.dart';
import '../../data/models/daily_entry_model.dart';
import '../../data/services/hive_service.dart';
import '../home/home_controller.dart';

class DailyEntryController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();

  final RxList<Staff> staffList = <Staff>[].obs;
  final RxList<DailyEntry> todayEntries = <DailyEntry>[].obs;

  // Form Variables
  final RxBool isPresent = true.obs;
  final RxInt teaCount = 0.obs;
  final RxInt coffeeCount = 0.obs;
  final RxInt waterCount = 0.obs;
  final RxBool isCleaning = false.obs;
  final remarksController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  @override
  void onClose() {
    remarksController.dispose();
    super.onClose();
  }

  void loadData() {
    staffList.assignAll(_hiveService.getAllStaff());
    fetchTodayEntries();
  }

  void fetchTodayEntries() {
    final now = DateTime.now();
    todayEntries.assignAll(_hiveService.getEntriesForDate(now));
  }

  bool isEntryDone(String staffId) {
    return todayEntries.any((e) => e.staffId == staffId);
  }

  DailyEntry? getEntry(String staffId) {
    return todayEntries.firstWhereOrNull((e) => e.staffId == staffId);
  }

  void prepareEntryForm(String staffId) {
    final entry = getEntry(staffId);
    if (entry != null) {
      isPresent.value = !entry.isAbsent;
      teaCount.value = entry.teaCount;
      coffeeCount.value = entry.coffeeCount;
      waterCount.value = entry.waterCount;
      isCleaning.value = entry.isCleaningDone;
      remarksController.text = entry.remarks ?? '';
    } else {
      // Default values
      isPresent.value = true;
      teaCount.value = 0;
      coffeeCount.value = 0;
      waterCount.value = 0;
      isCleaning.value = false;
      remarksController.clear();
    }
  }

  void saveEntry(String staffId) async {
    final now = DateTime.now();
    // Logic to update existing entry or create new
    // We used date-checking in HiveService.
    // If entry exists by ID, Hive overwrites it.
    // If we're updating, we reuse the ID.

    final existingEntry = getEntry(staffId);
    final entryId = existingEntry?.id ?? const Uuid().v4();

    // Ensure we keep the exact DateTime of the existing entry if we want to preserve time,
    // or just use today's date (midnight) for consistency?
    // User wants "Date-wise record". Storing DateTime.now() includes time.
    // Better to store DateTime(y, m, d) to avoid multiple entries per day if logic fails.
    // But for now, I'll rely on the existing ID if present.

    final dateToSave =
        existingEntry?.date ?? DateTime(now.year, now.month, now.day);

    final entry = DailyEntry(
      id: entryId,
      staffId: staffId,
      date: dateToSave,
      isAbsent: !isPresent.value,
      teaCount: isPresent.value ? teaCount.value : 0,
      coffeeCount: isPresent.value ? coffeeCount.value : 0,
      waterCount: isPresent.value ? waterCount.value : 0,
      isCleaningDone: isPresent.value ? isCleaning.value : false,
      remarks: remarksController.text,
    );

    await _hiveService.addEntry(entry);
    fetchTodayEntries();

    // Update Home Dashboard if active
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().loadDashboard();
    }

    Get.back();
    Get.snackbar(
      'Success',
      'Entry saved successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
