import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/staff_model.dart';
import '../models/daily_entry_model.dart';

class HiveService extends GetxService {
  late Box<Staff> staffBox;
  late Box<DailyEntry> dailyEntryBox;

  Future<HiveService> init() async {
    await Hive.initFlutter();

    // Register Adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(StaffAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DailyEntryAdapter());
    }

    // Open Boxes
    staffBox = await Hive.openBox<Staff>('staff');
    dailyEntryBox = await Hive.openBox<DailyEntry>('daily_entries');

    return this;
  }

  // --- Staff Operations ---
  List<Staff> getAllStaff() {
    return staffBox.values.toList();
  }

  Future<void> addStaff(Staff staff) async {
    await staffBox.put(staff.id, staff);
  }

  Future<void> updateStaff(Staff staff) async {
    await staff.save();
  }

  Future<void> deleteStaff(String id) async {
    await staffBox.delete(id);
  }

  // --- Daily Entry Operations ---
  List<DailyEntry> getAllEntries() {
    return dailyEntryBox.values.toList();
  }

  List<DailyEntry> getEntriesForDate(DateTime date) {
    return dailyEntryBox.values.where((entry) {
      return entry.date.year == date.year &&
          entry.date.month == date.month &&
          entry.date.day == date.day;
    }).toList();
  }

  List<DailyEntry> getEntriesForMonth(int year, int month) {
    return dailyEntryBox.values.where((entry) {
      return entry.date.year == year && entry.date.month == month;
    }).toList();
  }

  DailyEntry? getEntryForStaffAndDate(String staffId, DateTime date) {
    try {
      return dailyEntryBox.values.firstWhere(
        (entry) =>
            entry.staffId == staffId &&
            entry.date.year == date.year &&
            entry.date.month == date.month &&
            entry.date.day == date.day,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> addEntry(DailyEntry entry) async {
    await dailyEntryBox.put(entry.id, entry);
  }

  Future<void> saveEntry(DailyEntry entry) async {
    // Check if entry exists for this staff and date to prevent duplicates if creating new
    // logic usually handled in controller, but here we just put by ID.
    await dailyEntryBox.put(entry.id, entry);
  }

  Future<void> deleteEntry(String id) async {
    await dailyEntryBox.delete(id);
  }
}
