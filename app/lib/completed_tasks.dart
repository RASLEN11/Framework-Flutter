import 'package:flutter/material.dart';
import 'home.dart';

class CompletedTasksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Task> completedTasks =
        ModalRoute.of(context)!.settings.arguments as List<Task>;

    return Scaffold(
      appBar: AppBar(title: Text('Tâches Complétées')),
      body: ListView.builder(
        itemCount: completedTasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              completedTasks[index].name,
              style: TextStyle(color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}
