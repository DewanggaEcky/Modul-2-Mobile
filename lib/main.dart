import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(title: Text('Row and Column')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Baris pertama
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakMerahLove(label: "Love 1", color: Colors.amber),
                  SizedBox(width: 20),
                  KotakMerahLove(label: "Love 2", color: Colors.red),
                ],
              ),
              SizedBox(height: 20),
              // Baris kedua
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakMerahLove(label: "Love 3", color: Colors.blue),
                  SizedBox(width: 20),
                  KotakMerahLove(label: "Love 4", color: Colors.green),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakMerahLove extends StatelessWidget {
  final String label;
  final Color color;
  KotakMerahLove({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.favorite,
            color: Colors.white, // putih biar kontras
            size: 40,
          ),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
