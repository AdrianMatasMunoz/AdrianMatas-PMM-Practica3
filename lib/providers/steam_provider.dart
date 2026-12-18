import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:steam_db_app/models/basic_steam_app.dart';
import 'package:http/http.dart' as http;

class SteamProvider extends ChangeNotifier {
  final String _baseUrl = "https://store.steampowered.com/";
  final String _basicSearch = "api/storesearch";
  final String _filteredSearch = "search/results";

  List<BasicSteamApp> steamFrontPage = [];
  List<BasicSteamApp> nameSearchResults = [];

  SteamProvider() {
    updateFrontPage();
  }

  void updateFrontPage() async{
    final apiResult = await http.get(Uri.https(
      _baseUrl, _basicSearch, {
        'l': 'spanish',
        'cc': 'es'
      }
    ));

    steamFrontPage = List<BasicSteamApp>.from(json.decode(apiResult.body)["items"].map((x) => BasicSteamApp.fromMap(x)));
    notifyListeners();
  }

  void updateGamesByNameSearch(String name) async{
    final apiResult = await http.get(Uri.https(
      _baseUrl, _basicSearch, {
        'l': 'spanish',
        'cc': 'es',
        'term': name
      }
    ));

    nameSearchResults = List<BasicSteamApp>.from(json.decode(apiResult.body)["items"].map((x) => BasicSteamApp.fromMap(x)));
    notifyListeners();
  }
}