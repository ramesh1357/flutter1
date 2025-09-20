import 'package:flutter/material.dart';

class Fsilverbar extends StatefulWidget {
  const Fsilverbar({super.key});

  @override
  State<Fsilverbar> createState() => _FsilverbarState();
}

class _FsilverbarState extends State<Fsilverbar> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          centerTitle: true,
          title: Text(
            'MK Food Court',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          
          snap: true,
          floating: true,
          pinned: true,
          stretch: true,
          expandedHeight: 900,
          flexibleSpace: FlexibleSpaceBar(
            collapseMode: CollapseMode.pin,
            background: Image(
              image: AssetImage('images/mk2.png'),
              fit: BoxFit.fill,
            ),
          
          ),
          
        ),
        
        SliverFillRemaining(child: Center(child: Text('Mk food Court',style: TextStyle(color: Colors.white),),
            ),),
      ],
    );
  }
}
