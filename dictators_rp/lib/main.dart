import 'package:flutter/material.dart';
import 'Pages/welcomePage.dart';
import 'Pages/homePage.dart';
import 'Pages/AppPage.dart';
import 'Pages/StorePage.dart';
import 'Auth/AccountPage.dart';
import 'Home/FAQPage.dart';
import 'Home/EventsPage.dart';
import 'Home/NewsPage.dart';
import 'Home/RulesPage.dart';
import 'Home/TronPage.dart';
import 'Applications/WhitelistApplicationPage.dart';
import 'Applications/PoliceApplicationPage.dart';
import 'Applications/SheriffApplicationPage.dart';
import 'Applications/StreamerApplicationPage.dart';
import 'Applications/EMSApplicationPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dictators RP',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        fontFamily: 'Roboto',
      ),
      home: const WelcomePage(),
      debugShowCheckedModeBanner: false,
      // Define routes for navigation
      routes: {
        '/home': (context) => const HomePage(),
        '/tron': (context) => const TronPage(),
        '/app': (context) => const AppPage(),
        '/store': (context) => const StorePage(),
        '/account': (context) => const AccountPage(),
        '/faq': (context) => const FAQPage(),
        '/events': (context) => const EventsPage(),
        '/news': (context) => const NewsPage(),
        '/rules': (context) => const RulesPage(),
        '/whitelist_application': (context) => const WhitelistApplicationPage(),
        '/police_application': (context) => const PoliceApplicationPage(),
        '/sheriff_application': (context) => const SheriffApplicationPage(),
        '/streamer_application': (context) => const StreamerApplicationPage(),
        '/ems_application': (context) => const EMSApplicationPage(),
      },
    );
  }
}
