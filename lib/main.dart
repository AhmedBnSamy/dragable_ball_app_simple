import 'package:flutter/material.dart';
import 'drag_drop_screen.dart';

// Main entry point of the app
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Interactive Drag Drop Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const DragDropScreen(),
    );
  }
}