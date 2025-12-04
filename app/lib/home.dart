import 'package:flutter/material.dart';

class Task {
  String name;
  bool isCompleted;

  Task({required this.name, this.isCompleted = false});
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];

  void deleteTask(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirmation"),
          content: Text("Etes-vous sûr de supprimer?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Non"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  tasks.removeAt(index);
                });
                Navigator.of(context).pop();
              },
              child: Text("Oui"),
            ),
          ],
        );
      },
    );
  }

  void toggleTaskCompletion(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  void addTask(String name) {
    Task t = Task(name: name);
    tasks.add(t);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des tâches'),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: () {
              List<Task> completedTasks = tasks
                  .where((task) => task.isCompleted)
                  .toList();
              Navigator.pushNamed(
                context,
                '/completed',
                arguments: completedTasks,
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              tasks[index].name,
              style: TextStyle(
                color: tasks[index].isCompleted ? Colors.green : Colors.black,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                deleteTask(index);
              },
              icon: Icon(Icons.delete),
            ),
            leading: Checkbox(
              value: tasks[index].isCompleted,
              onChanged: (value) {
                toggleTaskCompletion(index);
                if (value == true) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Succès"),
                        content: Text("Tâche marquée comme complétée!!"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          String newTask = "";
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text("Ajouter une tâche"),
                content: TextField(
                  onChanged: (value) {
                    newTask = value;
                  },
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text("Annuler"),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        if (newTask.isNotEmpty) {
                          addTask(newTask);
                        }
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text("Ajouter"),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
