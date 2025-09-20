import 'package:flutter/material.dart';

class Mater extends StatefulWidget {
  const Mater({super.key});

  @override
  State<Mater> createState() => _MaterState();
}

class _MaterState extends State<Mater> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('mat'),),);
  }
}