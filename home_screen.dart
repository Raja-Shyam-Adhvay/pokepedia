import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pokepedia/screens/details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var pokemon = [];

  @override
  void initState() {
    super.initState();
    if (mounted) {
      fetchData();
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset(
              'assets/images/pokeball.png',
              width: 250.0,
              height: 250.0,
              fit: BoxFit.fill,
              color: Colors.grey[400],
            ),
          ),
          Positioned(
            top: 30,
            left: 10,
            child: SafeArea(
              child: Text(
                'Pokepedia',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            height: height * 0.84,
            child:
            pokemon != null
                ? Container(
              width: width,
              height: height,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                ),
                itemCount: pokemon.length,
                itemBuilder: (context, index) {
                  var item = pokemon[index];
                  var type = item['type'][0];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) =>
                              DetailsScreen(details: item)));
                    },
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      elevation: 0,
                      color: getColor(type),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  '${item['name']}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white.withAlpha(100),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  child: Text(
                                    '${item['type'][0]}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            bottom: -20,
                            right: -20,
                            child: Image.asset(
                              'assets/images/pokeball.png',
                              width: 100.0,
                              height: 100.0,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Positioned(
                            bottom: -10,
                            right: -10,
                            child: CachedNetworkImage(
                              imageUrl: '${item['img']}',
                              width: 140,
                              height: 140,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
                : Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }

  void fetchData() async {
    var url = Uri.http(
      'raw.githubusercontent.com',
      '/Biuni/PokemonGO-Pokedex/master/pokedex.json',
    );
    print(url);
    await http
        .get(url)
        .then((response) {
      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);
        setState(() {
          pokemon = jsonData["pokemon"];
        });
        print(pokemon);
      }
    })
        .catchError((onError) {
      print(onError.toString());
    });
  }
}

Color getColor(String type) {
  return type == "Grass"
      ? Colors.greenAccent
      : type == "Fire"
      ? Colors.redAccent
      : type == "Water"
      ? Colors.blueAccent
      : type == "Electric"
      ? Colors.yellowAccent
      : type == "Rock"
      ? Colors.grey
      : type == "Ground"
      ? Colors.brown
      : type == "Psychic"
      ? Colors.indigo
      : type == "Fighthing"
      ? Colors.orange
      : type == "Bug"
      ? Colors.lightGreen
      : type == "Ghost"
      ? Colors.deepPurple
      : type == "Normal"
      ? Colors.black26
      : type == "Poison"
      ? Colors.deepPurple
      : Colors.pink;
}
