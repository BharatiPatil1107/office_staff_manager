import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'calendar_controller.dart';

class CalendarView extends GetView<CalendarController> {
  const CalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Calendar')),
      body: Column(
        children: [
          GetBuilder<CalendarController>(
            builder: (_) => TableCalendar(
              firstDay: DateTime.utc(2025, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: controller.focusedDay.value,
              calendarFormat: controller.calendarFormat,
              selectedDayPredicate: (day) =>
                  isSameDay(controller.selectedDay.value, day),
              onDaySelected: controller.onDaySelected,
              onFormatChanged: controller.onFormatChanged,
              eventLoader: controller.getEventsForDay,
              calendarStyle: CalendarStyle(
                markerDecoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),

                todayDecoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                  border: Border.all(color: Theme.of(context).primaryColor),
                ),
                todayTextStyle: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                ),

                selectedDecoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).primaryColor.withValues(alpha: 0.5),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                selectedTextStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekendStyle: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: Obx(() {
              if (controller.selectedDayEntries.isEmpty) {
                return const Center(
                  child: Text('No entries for selected date.'),
                );
              }
              return ListView.builder(
                itemCount: controller.selectedDayEntries.length,
                itemBuilder: (context, index) {
                  final entry = controller.selectedDayEntries[index];
                  final staffName = controller.getStaffName(entry.staffId);

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      leading: Icon(
                        entry.isAbsent ? Icons.cancel : Icons.check_circle,
                        color: entry.isAbsent ? Colors.red : Colors.green,
                      ),
                      title: Text(
                        staffName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: entry.isAbsent
                          ? Text(
                              'Absent: ${entry.remarks ?? "No Remarks"}',
                              style: const TextStyle(color: Colors.red),
                            )
                          : Text(
                              'Tea: ${entry.teaCount}, Coffee: ${entry.coffeeCount}, Water: ${entry.waterCount}, Cleaning: ${entry.isCleaningDone ? "Yes" : "No"}',
                              style: const TextStyle(fontSize: 12),
                            ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
