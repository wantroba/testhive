import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
part 'simple_object.g.dart';

@HiveType(typeId: 1)
class SimpleObject extends HiveObject{
  @HiveField(0)
  String id;
  @HiveField(1)
  Color color;

  SimpleObject({required this.id, required this.color});

}