// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_record_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DayRecordModelAdapter extends TypeAdapter<DayRecordModel> {
  @override
  final int typeId = 6;

  @override
  DayRecordModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DayRecordModel(
      date: fields[0] as DateTime,
      completed: fields[1] as bool,
      failed: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DayRecordModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.completed)
      ..writeByte(2)
      ..write(obj.failed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayRecordModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
