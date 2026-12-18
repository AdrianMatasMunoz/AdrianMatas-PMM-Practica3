import 'dart:convert';

import 'package:steam_db_app/models/platforms.dart';

class BasicSteamApp {
  final int _id;
  final String _name;
  final Platforms _platforms;
  final double _preu;

  factory BasicSteamApp.fromJson(String str) => BasicSteamApp.fromMap(json.decode(str));

  factory BasicSteamApp.fromMap(Map<String, dynamic> json) => BasicSteamApp(
    id: json["id"],
    name: json["name"],
    platforms: Platforms.fromMap(json["platforms"]),
    preu: json.containsKey("price") ? json["price"]["final"]/100 : 0
  );

  BasicSteamApp({required this._id, required this._name, required this._platforms, required this._preu});
  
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
}