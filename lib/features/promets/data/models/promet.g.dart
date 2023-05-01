// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promet.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PrometModelAdapter extends TypeAdapter<PrometModel> {
  @override
  final int typeId = 2;

  @override
  PrometModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PrometModel(
      system: fields[0] as String,
      user: fields[1] as String,
      assistant: fields[2] as String,
      id: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PrometModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.system)
      ..writeByte(1)
      ..write(obj.user)
      ..writeByte(2)
      ..write(obj.assistant)
      ..writeByte(3)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrometModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
