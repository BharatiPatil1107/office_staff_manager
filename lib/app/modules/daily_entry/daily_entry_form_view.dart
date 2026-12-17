import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/staff_model.dart';
import 'daily_entry_controller.dart';

class DailyEntryFormView extends GetView<DailyEntryController> {
  final Staff staff;
  const DailyEntryFormView({super.key, required this.staff});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Entry for ${staff.name}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Present/Absent Toggle
          Card(
            child: Obx(
              () => SwitchListTile(
                title: const Text(
                  'Present Today?',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  controller.isPresent.value
                      ? 'Staff is Present'
                      : 'Staff is Absent',
                ),
                value: controller.isPresent.value,
                onChanged: (val) => controller.isPresent.value = val,
                activeTrackColor: Colors.green.withValues(alpha: 0.5),
                activeThumbColor: Colors.green,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Obx(() {
            if (!controller.isPresent.value) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: controller.remarksController,
                    decoration: const InputDecoration(
                      labelText: 'Reason for Absence (Optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.comment),
                    ),
                    maxLines: 2,
                  ),
                ),
              );
            }

            // If Present, show counters
            return Column(
              children: [
                if (staff.role == 'Tea/Coffee' ||
                    staff.role == 'Water' ||
                    staff.role == 'Both' ||
                    staff.role == 'Custom')
                  Card(
                    child: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text(
                            'Service Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Divider(height: 1),
                        _buildCounterRow(
                          'Tea Cups',
                          controller.teaCount,
                          Icons.coffee,
                          Colors.brown,
                        ),
                        const Divider(height: 1),
                        _buildCounterRow(
                          'Coffee Cups',
                          controller.coffeeCount,
                          Icons.coffee_maker,
                          Colors.orange[800]!,
                        ),
                        const Divider(height: 1),
                        _buildCounterRow(
                          'Water Cans',
                          controller.waterCount,
                          Icons.water_drop,
                          Colors.blue,
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                if (staff.role == 'Cleaning' ||
                    staff.role == 'Both' ||
                    staff.role == 'Custom')
                  Card(
                    child: SwitchListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: const Text(
                        'Cleaning Done?',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      secondary: const CircleAvatar(
                        backgroundColor: Colors.orange,
                        child: Icon(
                          Icons.cleaning_services,
                          color: Colors.white,
                        ),
                      ),
                      value: controller.isCleaning.value,
                      onChanged: (val) => controller.isCleaning.value = val,
                    ),
                  ),
              ],
            );
          }),

          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton.icon(
              onPressed: () => controller.saveEntry(staff.id),
              icon: const Icon(Icons.save),
              label: const Text(
                'Save Daily Entry',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterRow(
    String label,
    RxInt count,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    if (count.value > 0) count.value--;
                  },
                  icon: const Icon(Icons.remove),
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  padding: EdgeInsets.zero,
                ),
                Obx(
                  () => Container(
                    width: 32,
                    alignment: Alignment.center,
                    child: Text(
                      '${count.value}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    count.value++;
                  },
                  icon: const Icon(Icons.add),
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
