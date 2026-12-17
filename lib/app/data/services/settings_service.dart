import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Service to manage app settings like theme mode and login state using GetStorage
class SettingsService extends GetxService {
  static const String _isDarkModeKey = 'isDarkMode';
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userRoleKey = 'userRole'; // 'manager' or 'staff'

  late GetStorage _box;

  // Observable state
  final isDarkMode = false.obs;
  final isLoggedIn = false.obs;
  final userRole = ''.obs;

  Future<SettingsService> init() async {
    _box = GetStorage();

    // Load saved values
    isDarkMode.value = _box.read(_isDarkModeKey) ?? false;
    isLoggedIn.value = _box.read(_isLoggedInKey) ?? false;
    userRole.value = _box.read(_userRoleKey) ?? '';

    return this;
  }

  /// Get the saved theme mode
  ThemeMode get savedThemeMode {
    return isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
  }

  /// Toggle and save dark mode
  Future<void> toggleDarkMode() async {
    isDarkMode.value = !isDarkMode.value;
    await _box.write(_isDarkModeKey, isDarkMode.value);
  }

  /// Set and save dark mode
  Future<void> setDarkMode(bool value) async {
    isDarkMode.value = value;
    await _box.write(_isDarkModeKey, value);
  }

  /// Save login state with user role
  Future<void> saveLoginState({
    required bool isLoggedIn,
    required String role,
  }) async {
    this.isLoggedIn.value = isLoggedIn;
    userRole.value = role;
    await _box.write(_isLoggedInKey, isLoggedIn);
    await _box.write(_userRoleKey, role);
  }

  /// Clear login state (logout)
  Future<void> clearLoginState() async {
    isLoggedIn.value = false;
    userRole.value = '';
    await _box.write(_isLoggedInKey, false);
    await _box.write(_userRoleKey, '');
  }

  /// Check if user is logged in as manager
  bool get isManager => isLoggedIn.value && userRole.value == 'manager';

  /// Check if user is logged in as staff
  bool get isStaff => isLoggedIn.value && userRole.value == 'staff';
}
