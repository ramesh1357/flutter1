import 'package:flutter/material.dart';

class MyTabPageController extends StatelessWidget {
  
  List tabs=['Tab1','Tab2','tab3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Scaffold(
            appBar: AppBar(title: Text('hello')),
            body: DefaultTabController(
              length:tabs.length,
              child: Builder(
                builder: (context) {
                  return Column(children: [TabPageSelector()]);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}