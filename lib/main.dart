import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Assignment 8", home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Digital ID Card"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(child: SizedBox(width: 400, child: IDCard())),
    );
  }
}

class IDCard extends StatelessWidget {
  const IDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.black, width: 1),
      ),

      margin: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.black,
              backgroundImage: AssetImage('image/bean.png'),
            ),
            SizedBox(height: 16),
            Text(
              'Fahima Akter',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'Batch: 61st, Department of CSE',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 12),
            Divider(),

            ListTile(
              dense: true,
              leading: Icon(Icons.person),
              title: Text('ID: 0182310012101197'),
            ),
            ListTile(
              dense: true,
              leading: Icon(Icons.email),
              title: Text('Email: fahima11140.fa@gmail.com'),
            ),
            ListTile(
              dense: true,
              leading: Icon(Icons.phone),
              title: Text('Phone: +8801000000000'),
            ),
          ],
        ),
      ),
    );
  }
}
