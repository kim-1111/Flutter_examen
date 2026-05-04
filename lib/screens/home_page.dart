import 'package:flutter/material.dart';
import 'package:flutter_examen/routes.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network("https://icon.com"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.person),
                Container(
                  decoration: BoxDecoration(color: Colors.grey),
                  child: Column(
                    children: [
                      Text("Texto 1", style: TextStyle(color: Colors.blue)),
                      Text("Texto 2", style: TextStyle(color: Colors.amber)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/list');
              },
              child: Text("Listado de tareas"),
            ),
          ],
        ),
      ),
    );
  }
}
