import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,

        title: Text('MK food court', style: TextStyle(color: Colors.black)),
        leading: Icon(Icons.home),
        actions: [Icon(Icons.menu)],
      ),
      body: Container(
        child: Row(
          children: [
             //IconButton(onPressed: () {}, icon: Icon(Icons.home)),
            Card(child: Text('Food Menu')),SizedBox(width: 2,),

            Card(child: Text('Discount')),SizedBox(width: 2),

            Card(child: Text('Deliver')),
            SizedBox(width: 2),
            Card(child: Text('Pickup')),
            SizedBox(width: 2),
            Card(child: Text('Riservation')),
            SizedBox(width: 2,),
            Icon(Icons.call),
            Image(image: AssetImage('images/mk2.png'),width: 10,height: 10,),SizedBox(width: 5,),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.home),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.deepOrangeAccent,
        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
            IconButton(onPressed: () {}, icon: Icon(Icons.home)),
          ],
        ),
      ),
    );
  }
}
