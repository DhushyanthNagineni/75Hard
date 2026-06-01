// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsModelAdapter extends TypeAdapter<SettingsModel> {
  @override
  final int typeId = 5;

  @override
  SettingsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingsModel(
      workout1Reminder: fields[0] as String,
      workout2Reminder: fields[1] as String,
      waterReminderStart: fields[2] as String,
      waterReminderInterval: fields[3] as int,
      waterGoal: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SettingsModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.workout1Reminder)
      ..writeByte(1)
      ..write(obj.workout2Reminder)
      ..writeByte(2)
      ..write(obj.waterReminderStart)
      ..writeByte(3)
      ..write(obj.waterReminderInterval)
      ..writeByte(4)
      ..write(obj.waterGoal);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
