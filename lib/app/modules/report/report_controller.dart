import 'package:get/get.dart';
import '../../data/services/hive_service.dart';

class ReportController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();

  final RxList<StaffReport> reports = <StaffReport>[].obs;
  final Rx<DateTime> selectedMonth = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    generateReport();
  }

  void previousMonth() {
    selectedMonth.value = DateTime(
      selectedMonth.value.year,
      selectedMonth.value.month - 1,
    );
    generateReport();
  }

  void nextMonth() {
    selectedMonth.value = DateTime(
      selectedMonth.value.year,
      selectedMonth.value.month + 1,
    );
    generateReport();
  }

  void generateReport() {
    final entries = _hiveService.getEntriesForMonth(
      selectedMonth.value.year,
      selectedMonth.value.month,
    );
    final allStaff = _hiveService.getAllStaff();

    final List<StaffReport> tempReports = [];

    for (var staff in allStaff) {
      final staffEntries = entries.where((e) => e.staffId == staff.id).toList();

      int totalTea = 0;
      int totalCoffee = 0;
      int totalWater = 0;
      int cleaningDays = 0;
      int presentDays = 0;

      for (var e in staffEntries) {
        if (!e.isAbsent) {
          presentDays++;
          totalTea += e.teaCount;
          totalCoffee += e.coffeeCount;
          totalWater += e.waterCount;
          if (e.isCleaningDone) cleaningDays++;
        }
      }

      // Calculation Logic
      // Assuming pricePerItem applies to Tea + Coffee + Water (e.g. Can price)
      // Assuming pricePerDay applies to Cleaning Days.
      // Note: This logic can be refined based on User feedback.

      double totalAmount = 0;
      final totalItems = totalTea + totalCoffee + totalWater;

      totalAmount += totalItems * staff.pricePerItem;

      // If Staff role is cleaning, use cleaningDays. If Custom/Other maybe PresentDays?
      // Defaulting to Cleaning Days as per prompt "Total cleaning days".
      // But if user sets "Price Per Day" for a helper, it usually means Present Days.
      // Let's use PresentDays if pricePerDay > 0 and CleaningDays == 0?
      // Safest: Use CleaningDays * PricePerDay (as cleaning is explicit).
      // What if "helper" comes daily?
      // Let's stick to CleaningDays for now as "Cleaning Done" toggle exists.
      // Update: If cleaning is not done but present, maybe daily wage?
      // Prompt says: "Total cleaning days".
      // I'll use CleaningDays * PricePerDay.

      totalAmount += cleaningDays * staff.pricePerDay;

      tempReports.add(
        StaffReport(
          staffName: staff.name,
          role: staff.role,
          totalTea: totalTea,
          totalCoffee: totalCoffee,
          totalWater: totalWater,
          cleaningDays: cleaningDays,
          presentDays: presentDays,
          totalAmount: totalAmount,
        ),
      );
    }

    reports.assignAll(tempReports);
  }
}

class StaffReport {
  final String staffName;
  final String role;
  final int totalTea;
  final int totalCoffee;
  final int totalWater;
  final int cleaningDays;
  final int presentDays;
  final double totalAmount;

  StaffReport({
    required this.staffName,
    required this.role,
    required this.totalTea,
    required this.totalCoffee,
    required this.totalWater,
    required this.cleaningDays,
    required this.presentDays,
    required this.totalAmount,
  });
}
