import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/staff_model.dart';
import '../../data/services/hive_service.dart';

class StaffController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();

  final RxList<Staff> staffList = <Staff>[].obs;

  // Controllers for Add/Edit Form
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final pricePerItemController = TextEditingController(text: '0');
  final pricePerDayController = TextEditingController(text: '0');
  final RxString selectedRole = 'Tea/Coffee'.obs;

  final List<String> roles = [
    'Tea/Coffee',
    'Cleaning',
    'Water',
    'Both',
    'Custom',
  ];

  @override
  void onInit() {
    super.onInit();
    loadStaff();
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    pricePerItemController.dispose();
    pricePerDayController.dispose();
    super.onClose();
  }

  void loadStaff() {
    staffList.assignAll(_hiveService.getAllStaff());
  }

  void prepareForAdd() {
    clearForm();
  }

  void prepareForEdit(Staff staff) {
    nameController.text = staff.name;
    phoneController.text = staff.phone ?? '';
    pricePerItemController.text = staff.pricePerItem.toString();
    pricePerDayController.text = staff.pricePerDay.toString();
    selectedRole.value = staff.role;
  }

  void clearForm() {
    nameController.clear();
    phoneController.clear();
    pricePerItemController.text = '0';
    pricePerDayController.text = '0';
    selectedRole.value = roles[0];
  }

  void saveStaff({String? id}) async {
    if (!formKey.currentState!.validate()) return;

    if (nameController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Name is required',
        backgroundColor: Colors.red.withValues(alpha: 0.2),
      );
      return;
    }

    final staff = Staff(
      id: id ?? const Uuid().v4(),
      name: nameController.text.trim(),
      role: selectedRole.value,
      phone: phoneController.text.trim(),
      pricePerItem: double.tryParse(pricePerItemController.text) ?? 0.0,
      pricePerDay: double.tryParse(pricePerDayController.text) ?? 0.0,
      createdAt: DateTime.now(),
    );

    await _hiveService.addStaff(staff);

    loadStaff();
    Get.back();
    Get.snackbar(
      'Success',
      'Staff saved successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void deleteStaff(String id) async {
    await _hiveService.deleteStaff(id);
    loadStaff();
    Get.snackbar(
      'Deleted',
      'Staff member removed',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
