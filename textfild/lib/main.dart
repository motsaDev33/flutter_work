import 'package:flutter/material.dart';
import 'Homepage.dart';//كل صفحة نعرف فيها الصفحة التي ستنتقل لها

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
      home: Homepage(), // هنا اسم الصفحة

    );

  }
}

