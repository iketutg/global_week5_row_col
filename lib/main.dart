import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Row and Column", home: MyHome());
  }
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text("PageTitle"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 24.0, color: Colors.black),
          ),
        ],
      ),
      body: Center(
        child: Card(
          color: Colors.blue,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text("text", style: TextStyle(fontSize: 10.0)),
          ),
        ),
      ),
    );
  }
}
