import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset("asset/background.png", fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Column(

              children: [

                SizedBox(height: 100,),
                Stack(
                  fit: StackFit.loose,
                  clipBehavior: Clip.none,

                  children: [
                    
                      Container(
                      width: 300,
                      height: 300,
                      color: Colors.grey.shade100,
                      child: Center(child: Text("profil")),),
                      Positioned(
                        right: 30,
                        left: 30,
                        top: -30,
                      child: CircleAvatar(
                        backgroundColor: Colors.green,
                      child: Icon(Icons.person),
                    ),),
                    ],
                ),

              ],
            ),
          )),
      ],
    );
  }
}
