import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:steam_db_app/providers/steam_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SearchScreenState();
  }
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _searchController;
  late SteamProvider _steamProvider;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      _steamProvider.updateGamesByNameSearch(_searchController.text);
    });
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _steamProvider = Provider.of<SteamProvider>(context, listen: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Busqueda"),
      ),
      body: Column(
        children: [
          SearchBar(
            controller: _searchController,
          ),
          Expanded(
            child: 
              ListView.builder(
                itemBuilder: (context, index) {
                  return _steamProvider.nameSearchResults[index].getWidget(context);
                },
                itemCount: _steamProvider.nameSearchResults.length,
                padding: EdgeInsets.all(10)
              )
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}