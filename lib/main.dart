import 'package:flutter/material.dart';
import 'package:my_portpolioo_flutter/screens/welcome_page.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WelcomePage(), // sabse pehle WelcomePage open hoga
      routes: {
        
      },
    );
  }
}
