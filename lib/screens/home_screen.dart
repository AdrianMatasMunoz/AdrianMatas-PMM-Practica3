import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Steam Database"),
        actions: [
          IconButton(
            onPressed: () {
              print("test");
            },
            icon: Icon(Icons.search)
          )
        ],
      ),
      /*body: ListView.builder(itemBuilder: (context, index) {
        
      }),*/
    );
  }
}