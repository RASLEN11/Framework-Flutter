import 'package:flutter/material.dart';
import 'WelcomePage.dart';
import 'HomePage.dart';
import 'TasksPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Welcome App',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        useMaterial3: true,
      ),
      // Define the routes
      routes: {
        '/': (context) => const WelcomePage(),
        '/home': (context) => const HomePage(),
        '/tasks': (context) => const TasksPage(), // Add this route
      },
      initialRoute: '/',
      debugShowCheckedModeBanner: false,
    );
  }
}
