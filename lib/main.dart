import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Row and Column",
      home: MyHome(),
      debugShowMaterialGrid: false,
    );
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
      //Latihan Column and Row
      body: Padding(
        // padding / space diantara child
        padding: EdgeInsets.all(16),
        child: Column(
          //Column paling atas
          children: [
            Text(
              "Row Horizontal ( → )",
              style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black),
              ),
              child: Row(
                // menggunakan children untuk membuat column
                children: [
                  LabeledBox("A", Colors.red, 40.0, 60.0),

                  SizedBox(width: 10),
                  LabeledBox("B", Colors.blue, 40.0, 60.0),

                  SizedBox(width: 10),
                  LabeledBox("C", Colors.yellow, 40.0, 60.0),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Column Vertical (↓) ",
              style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black),
              ),
              child: Column(
                // menggunakan children untuk membuat column
                children: [
                  LabeledBox("A", Colors.red, 40.0, 60.0),
                  SizedBox(height: 10),
                  LabeledBox("B", Colors.blue, 40.0, 60.0),
                  SizedBox(height: 10),
                  LabeledBox("C", Colors.yellow, 40.0, 60.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget LabeledBox(String label, Color warna, double lebar, double tinggi) {
  return Container(
    width: lebar,
    height: tinggi,
    decoration: BoxDecoration(
      color: warna,
      borderRadius: BorderRadius.circular(5),
    ),
    alignment: Alignment.center,
    child: Text(
      label,
      style: TextStyle(
        fontSize: 10.0,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}
