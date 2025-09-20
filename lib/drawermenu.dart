import 'package:flutter/material.dart';

class Drawermenu extends StatefulWidget {
  const Drawermenu({super.key});

  @override
  State<Drawermenu> createState() => _DrawermenuState();
}

class _DrawermenuState extends State<Drawermenu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Drwaer  menu')),
      body: Center(child: Text("I am ramesh"),), 
      drawer:  Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('hello'),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              title: Text('hi'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('hi2'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('hi3'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Card(
              child: Text('hii'),
              
            ),
            Card(
              child: Icon(Icons.search),
            )
          ],
        ),
      ),
    );
  }
}
