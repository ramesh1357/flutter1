import 'package:flutter/material.dart';

class Chechbox extends StatefulWidget {
  const Chechbox({super.key});

  @override
  State<Chechbox> createState() => _ChechboxState();
}

class _ChechboxState extends State<Chechbox> {
  bool? ischecked=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Checkbox(value: ischecked, onChanged: (val){
            print('checked $val');
            setState(() {
              ischecked= val;
            });
          })
          ,CheckboxListTile(  value: ischecked, onChanged: (val){
            print('checked $val');
            setState(() {
              ischecked= val;
            });
          },title: Text('agrre terms&conditions'),)
        ],
      ),
    );
  }
}