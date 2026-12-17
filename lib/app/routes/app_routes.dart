// ignore_for_file: constant_identifier_names

part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const STAFF = _Paths.STAFF;
  static const ADD_STAFF = _Paths.ADD_STAFF;
  static const DAILY_ENTRY = _Paths.DAILY_ENTRY;
  static const CALENDAR = _Paths.CALENDAR;
  static const REPORT = _Paths.REPORT;
  static const LOGIN = _Paths.LOGIN;
  static const STAFF_PORTAL = _Paths.STAFF_PORTAL;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const LOGIN = '/login';
  static const STAFF_PORTAL = '/staff_portal';
  static const STAFF = '/staff';
  static const ADD_STAFF = '/staff/add';
  static const DAILY_ENTRY = '/daily_entry';
  static const CALENDAR = '/calendar';
  static const REPORT = '/report';
}
