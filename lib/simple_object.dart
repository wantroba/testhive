import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

class SimpleObject extends HiveObject{
  String id;
  Color color;

  SimpleObject({required this.id, required this.color});

}