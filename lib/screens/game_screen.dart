import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/models/steam_app.dart';
import 'package:steam_db_app/providers/steam_provider.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  List<Widget> generateInfo(SteamApp? steamApp) {
    List<Widget> base = [
      FadeInImage(
        placeholder: AssetImage("assets/placeholder.png"),
        image: steamApp != null ? NetworkImage(steamApp.imageUrl) : AssetImage("assets/placeholder.png"),
        fit: BoxFit.fitWidth,
        width: double.infinity,
        
      ),
      Text(
        steamApp != null ? steamApp.name : "Juego no encontrado",
        style: TextStyle(
          fontWeight: .bold,
          fontSize: 32
        ),
      ),
    ];

    if(steamApp != null) {
      base.addAll([
        Text(
          steamApp.preu > 0 ? '${steamApp.preu}€' : "Gratis",
          style: TextStyle(
            fontWeight: .bold,
            color: Colors.lightGreen,
            fontSize: 24
          ),
        ),
        Text(
          steamApp.availablePlatforms.toString(),
          style: TextStyle(
            fontStyle: .italic,
            color: Colors.grey
          ),
        ),
        Text(
          "Generos: ${steamApp.genres.join(", ")}",
          style: TextStyle(
            fontStyle: .italic,
            color: Colors.grey
          ),
        ),
        Text(
          steamApp.description,
          style: TextStyle(
            fontWeight: .bold
          ),
        ),
        Text(
          "Fecha de lanzamiento: ${steamApp.releaseDate.day}/${steamApp.releaseDate.month}/${steamApp.releaseDate.year}",
          style: TextStyle(
            fontStyle: .italic,
            color: Colors.grey
          ),
        ),
        Text(
          "Desarrolladores:",
          style: TextStyle(
            fontWeight: .bold
          ),
        ),
      ]);
      base.addAll(steamApp.developers.map((e) => Text('- $e')));
    }

    return base;
  }

  @override
  Widget build(BuildContext context) {
    SteamApp? steamApp = Provider.of<SteamProvider>(context, listen: false).foundSteamApp;

    return Scaffold(
      appBar: AppBar(
        title: Text(steamApp != null ? steamApp.name : "Juego no encontrado"),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          mainAxisAlignment: .start,
          spacing: 10,
          children: generateInfo(steamApp)
        ),
      )
    );
  }
}