import 'dart:convert';

import 'package:steam_db_app/models/basic_steam_app.dart';
import 'package:steam_db_app/models/platforms.dart';

class SteamApp extends BasicSteamApp {
  final String _description;
  final List<String> _developers;
  final List<String> _genres;
  final DateTime _releaseDate;

  static final Map<String, int> steamMonthToInt = {
    "JAN": DateTime.january,
    "FEB": DateTime.february,
    "MAR": DateTime.march,
    "APR": DateTime.april,
    "MAY": DateTime.may,
    "JUN": DateTime.june,
    "JUL": DateTime.july,
    "AUG": DateTime.august,
    "SEP": DateTime.september,
    "OCT": DateTime.october,
    "NOV": DateTime.november,
    "DEC": DateTime.december
  };

  static DateTime parseSteamDateFormat(String date) {
    List<String> splitDate = date.split(' ');
    return DateTime(int.parse(splitDate[2]), steamMonthToInt[splitDate[1]]!, int.parse(splitDate[0]));
  }

  SteamApp({
    required super.id, 
    required super.name,
    required super.platforms,
    required super.preu,
    required super.image,
    required this._description,
    required this._developers,
    required this._genres,
    required this._releaseDate
  });

  factory SteamApp.fromJson(String str) => SteamApp.fromMap(json.decode(str));

  factory SteamApp.fromMap(Map<String, dynamic> json) => SteamApp(
    id: json["steam_appid"],
    name: json["name"],
    platforms: Platforms.fromMap(json["platforms"]),
    preu: json.containsKey("price_overview") ? json["price_orverview"]["final"]/100 : 0,
    image: json["capsule_image"],
    description: json["short_description"],
    developers: json["developers"],
    genres: json["genres"].map((x) => x["description"]),
    releaseDate: parseSteamDateFormat(json["release_date"]["date"])
  );

  String get description {
    return _description;
  }

  List<String> get developers {
    return List.of(_developers);
  }

  List<String> get genres {
    return List.of(_genres);
  }

  DateTime get releaseDate {
    return _releaseDate.copyWith();
  }
}