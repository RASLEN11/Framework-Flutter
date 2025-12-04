import 'package:flutter/material.dart';
import 'pages/welcome.dart';
import 'Auth/login.dart';
import 'Auth/signup.dart';
import 'pages/home.dart';
import 'pages/list_data.dart';
import 'pages/item_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Store Application',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/loginPage': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(),
        '/dataList': (context) => const ListDataPage(),
        '/itemDetail': (context) => const ItemDetailPage(),
      },
    );
  }
}
