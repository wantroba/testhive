import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:testhive/simple_object.dart';

@GenerateAdapters([
  AdapterSpec<SimpleObject>(),
])
part 'hive_adapters.g.dart';
