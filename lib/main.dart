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
      body: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          // padding / space diantara child
          padding: EdgeInsets.all(16),
          child: Column(
            //Column paling atas
            // default CrossAxisAlignment.center
            //Todo rubah2 disini
            //crossAxisAlignment: CrossAxisAlignment.stretch
            crossAxisAlignment: CrossAxisAlignment.center,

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
                //Contoh Row
                child: Row(
                  //Todo change
                  mainAxisAlignment: MainAxisAlignment.start,
                  //mainAxisSize: MainAxisSize.max,
                  // menggunakan children untuk membuat column
                  //mainAxisSize: MainAxisSize.max,
                  children: [
                    LabeledBox("A", Colors.red, 50.0, 60.0),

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
              // Container untuk contoh Column
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black),
                ),
                //Contoh Column
                child: Column(
                  //crossAxisAlignment: CrossAxisAlignment.stretch,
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
              // Create Card manual
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    // Jarak antar card
                    margin: EdgeInsets.all(8),
                    // Ukuran card
                    width: 180,
                    height: 280,
                    // Styling card
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    // Clip image agar tidak keluar dari rounded corners
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.network(
                          "https://images.unsplash.com/flagged/photo-1559502867-c406bd78ff24?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=685&q=80",
                          width: 200.0,
                          height: 200.0,
                          fit: BoxFit.cover,
                        ),

                        // Info produk
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sepatu Nike Air Max",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Rp 1.299.000",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  //card buat pakai container
                  Container(
                    // Jarak antar card
                    margin: EdgeInsets.all(10),
                    // Ukuran card
                    width: 180,
                    height: 280,
                    // Styling card
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    // Clip image agar tidak keluar dari rounded corners
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          "https://images.unsplash.com/flagged/photo-1559502867-c406bd78ff24?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=685&q=80",
                          width: 200.0,
                          height: 200.0,
                          fit: BoxFit.cover,
                        ),

                        // Info produk
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sepatu Nike Air Max",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Rp 1.299.000",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              /////////
            ],
          ),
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
