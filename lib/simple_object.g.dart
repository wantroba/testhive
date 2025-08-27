// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simple_object.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SimpleObjectAdapter extends TypeAdapter<SimpleObject> {
  @override
  final int typeId = 1;

  @override
  SimpleObject read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SimpleObject(
      id: fields[0] as String,
      color: fields[1] as Color,
    );
  }

  @override
  void write(BinaryWriter writer, SimpleObject obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.color);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SimpleObjectAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
