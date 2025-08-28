import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';
import 'package:testhive/hive/hive_registrar.g.dart';
import 'package:testhive/simple_object.dart';

String dbName = "simpleObjects";
void main() async{
  Directory? dir;
  String? path;
  dir = await getApplicationDocumentsDirectory();
  path = dir.path;
  if (Platform.isWindows) {
    path = "$path/test";
  }
  Hive..initFlutter(path)..registerAdapters();
  runApp(const MyApp());
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color color = Colors.black;

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async{
    SimpleObject? simpleObject;
    //UNCOMMENT TO SAVE
    // simpleObject = SimpleObject(id: "1", color: Colors.red);
    // save(simpleObject);

    //UNCOMMENT TO LOAD
    // simpleObject = await load("1");

    setState(() {
      color = simpleObject?.color ?? Colors.grey;
    });
  }

  Future<SimpleObject?> load(String id) async{
    Box<SimpleObject> box = await openBox();
    return box.get(id);
  }

  Future<void> save(SimpleObject simpleObject) async {
    Box<SimpleObject> box = await openBox();
    return box.put(simpleObject.id, simpleObject);
  }

  Future<Box<T>> openBox<T>() async {
    await Hive.openBox<T>(dbName);
    return Hive.box<T>(dbName);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(color: color,),
    );
  }
}

class HomePage extends StatefulWidget {
  final Color color;
  const HomePage({super.key, required this.color});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color,
    );
  }
}


