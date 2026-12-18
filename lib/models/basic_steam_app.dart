import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/models/platforms.dart';
import 'package:steam_db_app/providers/steam_provider.dart';

class BasicSteamApp {
  final int _id;
  final String _name;
  final Platforms _platforms;
  final double _preu;
  final String _image;

  factory BasicSteamApp.fromJson(String str) => BasicSteamApp.fromMap(json.decode(str));

  factory BasicSteamApp.fromMap(Map<String, dynamic> json) => BasicSteamApp(
    id: json["id"],
    name: json["name"],
    platforms: Platforms.fromMap(json["platforms"]),
    preu: json.containsKey("price") ? json["price"]["final"]/100 : 0,
    image: json["tiny_image"]
  );

  BasicSteamApp({required this._id, required this._name, required this._platforms, required this._preu, required this._image});
  
  int get appId {
    return _id;
  }

  String get name {
    return _name;
  }

  Platforms get availablePlatforms {
    return _platforms;
  }
  
  double get preu {
    return _preu;
  }

  String get imageUrl {
    return _image;
  }

  Widget getWidget(BuildContext context) {
    return GestureDetector(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Center(
          child: Card(
            clipBehavior: .hardEdge,
            shadowColor: Colors.indigo,
            color: Colors.white,
            elevation: 8,
            //margin: EdgeInsets.all(5),
            child: Column(
              mainAxisSize: .max,
              mainAxisAlignment: .center,
              spacing: 10,
              children: [
                FadeInImage(
                  placeholder: AssetImage("assets/placeholder.png"),
                  image: NetworkImage(_image),
                  width: double.infinity,
                  fit: BoxFit.cover
                ),
                /*Divider(
                  thickness: 1,
                ),*/
                Text(name,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                  overflow: .ellipsis,
                  softWrap: true,
                  maxLines: 4,
                )
              ],
            )
          ),
        ),
      ),
      onTap: () async{
        await Provider.of<SteamProvider>(context, listen: false).updateFoundSteamApp(_id);
        if(context.mounted) {
          await Navigator.of(context).pushNamed("/game");
        }
      },
    );
  }
}