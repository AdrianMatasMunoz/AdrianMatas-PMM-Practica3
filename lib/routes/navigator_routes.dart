import 'package:flutter/cupertino.dart';
import 'package:steam_db_app/screens/screens.dart';

class NavigatorRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (_) => const HomeScreen(),
    "/game": (_) => const GameScreen()
  };
  static const String initialRoute = "/";
}