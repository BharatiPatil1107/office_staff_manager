// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_entry_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyEntryAdapter extends TypeAdapter<DailyEntry> {
  @override
  final int typeId = 1;

  @override
  DailyEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyEntry(
      id: fields[0] as String,
      staffId: fields[1] as String,
      date: fields[2] as DateTime,
      teaCount: fields[3] as int,
      coffeeCount: fields[4] as int,
      waterCount: fields[5] as int,
      isCleaningDone: fields[6] as bool,
      isAbsent: fields[7] as bool,
      remarks: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, DailyEntry obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.staffId)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.teaCount)
      ..writeByte(4)
      ..write(obj.coffeeCount)
      ..writeByte(5)
      ..write(obj.waterCount)
      ..writeByte(6)
      ..write(obj.isCleaningDone)
      ..writeByte(7)
      ..write(obj.isAbsent)
      ..writeByte(8)
      ..write(obj.remarks);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
