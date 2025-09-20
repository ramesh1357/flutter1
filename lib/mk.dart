import 'package:flutter/material.dart';

class Mk extends StatefulWidget {
  const Mk({super.key});

  @override
  State<Mk> createState() => _MkState();
}

class _MkState extends State<Mk> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Container(margin: EdgeInsets.only(top: 50,left: 10,right: 10),
        child: Column(
          children: [
            Text(
              'hi mahi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30,color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
