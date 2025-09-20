import 'package:flutter/material.dart';

class Tabpagecontroller extends StatelessWidget {
  List tabs = ["tab1", 'tab2', 'tab3'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Scaffold(
            appBar: AppBar(title: Text('employee')),
            body: DefaultTabController(
              length: tabs.length,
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
