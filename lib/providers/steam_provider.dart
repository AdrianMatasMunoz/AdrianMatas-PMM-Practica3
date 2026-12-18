import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:steam_db_app/models/basic_steam_app.dart';
import 'package:http/http.dart' as http;
import 'package:steam_db_app/models/steam_app.dart';

class SteamProvider extends ChangeNotifier {
  final String _baseUrl = "store.steampowered.com";
  final String _generalSearch = "/api/storesearch/";
  final String _specificSearch = "/api/appdetails";

  List<BasicSteamApp> steamFrontPage = [];
  List<BasicSteamApp> nameSearchResults = [];
  SteamApp? foundSteamApp;

  SteamProvider() {
    updateFrontPage();
  }

  Future<void> updateFrontPage() async{
    final apiResult = await http.get(Uri.https(
      _baseUrl, _generalSearch, {
        'l': 'spanish',
        'cc': 'es'
      }
    ));

    if(apiResult.body == "null") {
      steamFrontPage = [];
    } else {
      steamFrontPage = List<BasicSteamApp>.from(json.decode(apiResult.body)["items"].map((x) => BasicSteamApp.fromMap(x)));
    }
    notifyListeners();
  }

  Future<void> updateGamesByNameSearch(String name) async{
    final apiResult = await http.get(Uri.https(
      _baseUrl, _generalSearch, {
        'l': 'spanish',
        'cc': 'es',
        'term': name
      }
    ));

    if(apiResult.body == "null") {
      nameSearchResults = [];
    } else {
      nameSearchResults = List<BasicSteamApp>.from(json.decode(apiResult.body)["items"].map((x) => BasicSteamApp.fromMap(x)));
    }
    notifyListeners();
  }

  Future<void> updateFoundSteamApp(int id) async{
    final apiResult = await http.get(Uri.https(
      _baseUrl, _specificSearch, {
        'l': 'spanish',
        'cc': 'es',
        'appids': '$id'
      }
    ));

    if(apiResult.body == "null") {
      foundSteamApp = null;
    } else {
      foundSteamApp = SteamApp.fromJson(apiResult.body);
    }
    notifyListeners();
  }
}