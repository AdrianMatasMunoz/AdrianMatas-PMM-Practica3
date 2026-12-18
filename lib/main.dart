import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/providers/steam_provider.dart';
import 'package:steam_db_app/routes/navigator_routes.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => SteamProvider())
    ],
    child: const MainApp(),
  ));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Material App",
      routes: NavigatorRoutes.routes,
      initialRoute: NavigatorRoutes.initialRoute,
    );
  }
}
