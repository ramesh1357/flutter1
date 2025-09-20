import 'package:flutter/material.dart';
import 'package:flutter_application_1/hello.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        child: Stack(
          children: [
            Stack(
              children: [
                Container(decoration: BoxDecoration(color: Colors.white)),
                Container(
                  height: 500,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(80),
                    ),
                  ),
                  child: Center(child: Image.asset("images/book.png")),
                ),
              ],
            ),
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: Container(
                width: 430,
                height: 410,
                decoration: BoxDecoration(color: Colors.white),
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: Container(
                width: 415,
                height: 350,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(70)),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Learning is Everything",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                    ),
                    Text(
                      " Learning with pleasure with Dear \n programmer,whenver you are.",
                    ),
                    SizedBox(height: 50,),
                    Material(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> Hello()));
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 15,horizontal: 80),
                          child: Text("Get start",style: TextStyle(color:Colors.white,fontWeight: FontWeight.bold),),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
