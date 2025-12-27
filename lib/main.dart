import 'package:flutter/material.dart';
import 'package:hwork_flutter17/provider/tasks_provider.dart';
import 'package:hwork_flutter17/screens/task_screen.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    ChangeNotifierProvider(create:(context) => TasksProvider(),
    child: MyApp(),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskScreen(),
    );
  }
}