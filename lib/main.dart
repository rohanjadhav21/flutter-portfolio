import 'package:flutter/material.dart';
import 'package:profile/portfolio_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RohanJadhav - Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.white
       ),
      home: PortfolioHome(),
    );
  }
}

