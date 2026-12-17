import 'package:hive/hive.dart';

part 'daily_entry_model.g.dart';

@HiveType(typeId: 1)
class DailyEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String staffId;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final int teaCount;

  @HiveField(4)
  final int coffeeCount;

  @HiveField(5)
  final int waterCount;

  @HiveField(6)
  final bool isCleaningDone;

  @HiveField(7)
  final bool isAbsent;

  @HiveField(8)
  final String? remarks;

  DailyEntry({
    required this.id,
    required this.staffId,
    required this.date,
    this.teaCount = 0,
    this.coffeeCount = 0,
    this.waterCount = 0,
    this.isCleaningDone = false,
    this.isAbsent = false,
    this.remarks,
  });
}
