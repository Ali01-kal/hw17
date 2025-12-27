import 'package:flutter/material.dart';
import 'package:hwork_flutter17/provider/tasks_provider.dart';
import 'package:provider/provider.dart';


class TaskScreen extends StatelessWidget {
  const TaskScreen({
    super.key,
    });
    
  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TasksProvider>().tasks;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Список задач"),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder:(context, index,) {
          return ListTile(
            title: Text(tasks[index]),
            onLongPress: () {
              context.read<TasksProvider>().removeTask(index);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          context.read<TasksProvider>().addTask("Новая задача");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}