import 'package:hive/hive.dart';

part 'staff_model.g.dart';

@HiveType(typeId: 0)
class Staff extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String role; // "Tea/Coffee", "Cleaning", "Water", "Custom"

  @HiveField(3)
  final String? phone;

  @HiveField(4)
  final double pricePerItem; // e.g. price per cup

  @HiveField(5)
  final double pricePerDay; // e.g. price per cleaning day

  @HiveField(6)
  final DateTime createdAt;

  Staff({
    required this.id,
    required this.name,
    required this.role,
    this.phone,
    this.pricePerItem = 0.0,
    this.pricePerDay = 0.0,
    required this.createdAt,
  });
}
