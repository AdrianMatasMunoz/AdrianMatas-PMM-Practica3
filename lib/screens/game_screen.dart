import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/models/steam_app.dart';
import 'package:steam_db_app/providers/steam_provider.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SteamApp? steamApp = Provider.of<SteamProvider>(context, listen: false).foundSteamApp;

    return Scaffold(
      appBar: AppBar(
        title: Text(steamApp != null ? steamApp.name : "Game Not Found"),
      ),
      body: Column(
        verticalDirection: .down,
        children: [
          FadeInImage(
            placeholder: AssetImage("assets/placeholder.png"),
            image: steamApp != null ? NetworkImage(steamApp.imageUrl) : AssetImage("assets/placeholder.png"),
            fit: BoxFit.fitWidth,
          ),
          Spacer(flex: 10,),
          Text(
            steamApp != null ? steamApp.name : "Game Not Found",
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 48
            ),
          )
        ],
      ),
    );
  }
}