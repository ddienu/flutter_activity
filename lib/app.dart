import 'package:flutter/material.dart';
import 'package:flutter_activity/homepage/presentation/homepage.dart';

class App extends StatelessWidget{
  const App({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter activity",
      theme: ThemeData(
        useMaterial3: true
      ),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}