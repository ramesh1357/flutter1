import 'package:flutter/material.dart';

class Tabbarpage extends StatelessWidget {
  const Tabbarpage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.email)),
              Tab(icon: Icon(Icons.logout)),
              Tab(icon: Icon(Icons.call)),
            ],
            
          ),
          title: Text('ramesh'),
        ),
        body: TabBarView(children: [
          Center(child:Text('home')),
          Center(child:Text('email')),
          Center(child:Text('logout')),
          Center(child:Text('call')),
        ]),
      ),
    );
  }
}
