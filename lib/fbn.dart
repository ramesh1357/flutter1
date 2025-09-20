import 'package:flutter/material.dart';


class Fbn extends StatefulWidget {
  const Fbn({super.key});

  @override
  State<Fbn> createState() => _FbnState();
}

class _FbnState extends State<Fbn> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  static const List<Widget> _widgetOptions = <Widget>[
    Text('style:optionStyle'),
    Text('home', style: optionStyle),
    Text('home', style: optionStyle),
    Text('home', style: optionStyle),
  ];
  
  

  void_onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Center(
      child: _widgetOptions.elementAt(_selectedIndex),
    ),
    bottomNavigationBar: BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
      ],
      currentIndex: _selectedIndex,
      onTap: void_onItemTapped, // also rename to follow Dart style
      selectedItemColor: Colors.brown,
    ),
  );
}

}
