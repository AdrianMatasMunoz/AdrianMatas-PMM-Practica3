import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/providers/steam_provider.dart';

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
    final provider = Provider.of<SteamProvider>(context);
    provider.updateFrontPage();

    return Scaffold(
      appBar: AppBar(
        title: Text("Steam Database"),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed("/search"),
            icon: Icon(Icons.search)
          )
        ],
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return provider.steamFrontPage[index].getWidget(context);
        },
        itemCount: provider.steamFrontPage.length,
        padding: EdgeInsets.all(10)
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}