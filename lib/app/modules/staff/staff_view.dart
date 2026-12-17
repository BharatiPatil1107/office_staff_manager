import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'staff_controller.dart';
import 'add_edit_staff_view.dart';

class StaffView extends GetView<StaffController> {
  const StaffView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Management')),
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
                  'No staff added yet.',
                  style: TextStyle(color: Colors.grey),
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
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.1),
                  child: Icon(
                    _getIconForRole(staff.role),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(
                  staff.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${staff.role} • ${staff.phone?.isNotEmpty == true ? staff.phone : "No Phone"}',
                ),
                trailing: PopupMenuButton(
                  onSelected: (value) {
                    if (value == 'edit') {
                      controller.prepareForEdit(staff);
                      Get.to(() => AddEditStaffView(staffId: staff.id));
                    } else if (value == 'delete') {
                      // Confirm delete
                      Get.defaultDialog(
                        title: 'Delete Staff',
                        middleText:
                            'Are you sure you want to delete ${staff.name}?',
                        textConfirm: 'Delete',
                        textCancel: 'Cancel',
                        confirmTextColor: Colors.white,
                        onConfirm: () {
                          controller.deleteStaff(staff.id);
                          Get.back();
                        },
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 20),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          controller.prepareForAdd();
          Get.to(() => const AddEditStaffView());
        },
        label: const Text('Add Staff'),
        icon: const Icon(Icons.person_add),
      ),
    );
  }

  IconData _getIconForRole(String role) {
    switch (role) {
      case 'Tea/Coffee':
        return Icons.coffee;
      case 'Cleaning':
        return Icons.cleaning_services;
      case 'Water':
        return Icons.water_drop;
      default:
        return Icons.person;
    }
  }
}
