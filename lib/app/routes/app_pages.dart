// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';

import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/staff/staff_binding.dart';
import '../modules/staff/staff_view.dart';
import '../modules/daily_entry/daily_entry_binding.dart';
import '../modules/daily_entry/daily_entry_view.dart';
import '../modules/calendar/calendar_binding.dart';
import '../modules/calendar/calendar_view.dart';
import '../modules/report/report_binding.dart';
import '../modules/report/report_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/staff_portal/staff_portal_binding.dart';
import '../modules/staff_portal/staff_portal_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.STAFF,
      page: () => const StaffView(),
      binding: StaffBinding(),
    ),
    GetPage(
      name: _Paths.DAILY_ENTRY,
      page: () => const DailyEntryView(),
      binding: DailyEntryBinding(),
    ),
    GetPage(
      name: _Paths.CALENDAR,
      page: () => const CalendarView(),
      binding: CalendarBinding(),
    ),
    GetPage(
      name: _Paths.REPORT,
      page: () => const ReportView(),
      binding: ReportBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.STAFF_PORTAL,
      page: () => const StaffPortalView(),
      binding: StaffPortalBinding(),
    ),
  ];
}
