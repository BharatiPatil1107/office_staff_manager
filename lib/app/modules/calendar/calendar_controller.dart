import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../data/models/daily_entry_model.dart';
import '../../data/services/hive_service.dart';

class CalendarController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();

  final Rx<DateTime> focusedDay = DateTime.now().obs;
  final Rx<DateTime?> selectedDay = Rx<DateTime?>(null);
  final RxList<DailyEntry> selectedDayEntries = <DailyEntry>[].obs;

  // Cache for calendar events (markers)
  // We can just query Hive efficiently or load all (since list is small).
  // For simplicty, load all entries to memory?
  // Let's rely on HiveService to get relevant data or we can optimize later.
  // TableCalendar needs `eventLoader`.

  final Map<DateTime, List<DailyEntry>> _events = {};

  @override
  void onInit() {
    super.onInit();
    loadAllEntries();
    onDaySelected(DateTime.now(), DateTime.now());
  }

  void loadAllEntries() {
    final allEntries = _hiveService.getAllEntries();
    _events.clear();
    for (var entry in allEntries) {
      final date = DateTime(entry.date.year, entry.date.month, entry.date.day);
      if (_events[date] == null) _events[date] = [];
      _events[date]!.add(entry);
    }
    update(); // Update UI
  }

  List<DailyEntry> getEventsForDay(DateTime day) {
    final date = DateTime(day.year, day.month, day.day);
    return _events[date] ?? [];
  }

  void onDaySelected(DateTime selected, DateTime focused) {
    if (!isSameDay(selectedDay.value, selected)) {
      selectedDay.value = selected;
      focusedDay.value = focused;

      // Load entries for this day
      final date = DateTime(selected.year, selected.month, selected.day);
      // We can fetch from Hive directly or use _events
      // Using Hive directly to be sure
      selectedDayEntries.assignAll(_hiveService.getEntriesForDate(date));
    }
  }

  CalendarFormat calendarFormat = CalendarFormat.month;
  void onFormatChanged(CalendarFormat format) {
    calendarFormat = format;
    update();
  }

  String getStaffName(String staffId) {
    final staff = _hiveService.staffBox.get(staffId);
    return staff?.name ?? 'Unknown Staff';
  }
}
