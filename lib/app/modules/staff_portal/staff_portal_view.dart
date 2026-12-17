import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'staff_portal_controller.dart';
import '../../data/services/settings_service.dart';
import '../../routes/app_pages.dart';

class StaffPortalView extends GetView<StaffPortalController> {
  const StaffPortalView({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsService settings = Get.find<SettingsService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Portal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await settings.clearLoginState();
              Get.offAllNamed(Routes.LOGIN);
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.staffList.isEmpty) {
          return const Center(child: Text('No staff members found.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.staffList.length,
          itemBuilder: (context, index) {
            final staff = controller.staffList[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Text(staff.name[0].toUpperCase())),
                title: Text(staff.name),
                subtitle: Text(staff.role),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => controller.openStaffEntry(staff),
              ),
            );
          },
        );
      }),
    );
  }
}
