import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'daily_entry_controller.dart';
import 'daily_entry_form_view.dart';

class DailyEntryView extends GetView<DailyEntryController> {
  const DailyEntryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Today\'s Entries')),
      body: Obx(() {
        if (controller.staffList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.people_outline,
                  size: 64,
                  color: Colors.grey.withValues(alpha: 0.5),
                ),
                const SizedBox(height: 16),
                const Text(
                  'No staff found. Please add staff first.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                FilledButton.tonal(
                  onPressed: () => Get.toNamed('/staff'),
                  child: const Text('Manage Staff'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.staffList.length,
          itemBuilder: (context, index) {
            final staff = controller.staffList[index];
            final isDone = controller.isEntryDone(staff.id);
            final entry = controller.getEntry(staff.id);

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  child: Text(
                    staff.name[0],
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                title: Text(
                  staff.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(staff.role),
                trailing: isDone
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            entry!.isAbsent ? 'Absent' : 'Present',
                            style: TextStyle(
                              color: entry.isAbsent ? Colors.red : Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            entry.isAbsent ? Icons.cancel : Icons.check_circle,
                            color: entry.isAbsent ? Colors.red : Colors.green,
                          ),
                        ],
                      )
                    : const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Pending', style: TextStyle(color: Colors.grey)),
                          SizedBox(width: 8),
                          Icon(Icons.circle_outlined, color: Colors.grey),
                        ],
                      ),
                onTap: () {
                  controller.prepareEntryForm(staff.id);
                  Get.to(() => DailyEntryFormView(staff: staff));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
