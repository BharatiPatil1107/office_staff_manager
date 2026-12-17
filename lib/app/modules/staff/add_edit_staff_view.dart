import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'staff_controller.dart';

class AddEditStaffView extends GetView<StaffController> {
  final String? staffId;
  const AddEditStaffView({super.key, this.staffId});

  @override
  Widget build(BuildContext context) {
    final isEditing = staffId != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Staff' : 'Add New Staff')),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            Obx(
              () => DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: controller.selectedRole.value,
                decoration: const InputDecoration(
                  labelText: 'Role',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),
                items: controller.roles
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (val) => controller.selectedRole.value = val!,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: controller.phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number (Optional)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            const Text(
              'Pricing Configuration',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.pricePerItemController,
                    decoration: const InputDecoration(
                      labelText: 'Price Per Item',
                      helperText: 'e.g. per cup/can',
                      border: OutlineInputBorder(),
                      prefixText: '₹ ',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: controller.pricePerDayController,
                    decoration: const InputDecoration(
                      labelText: 'Price Per Day',
                      helperText: 'e.g. daily cleaning',
                      border: OutlineInputBorder(),
                      prefixText: '₹ ',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () => controller.saveStaff(id: staffId),
                child: Text(isEditing ? 'Update Staff' : 'Save Staff'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
