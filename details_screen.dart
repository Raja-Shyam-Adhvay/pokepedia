import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

class DetailsScreen extends StatefulWidget {

  final dynamic details;

  const DetailsScreen({super.key, required this.details});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: getColor(widget.details['type'][0]),
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white,)
                )
              ],
            ),

            Padding(
              padding: EdgeInsets.all(10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${widget.details['name']}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Container(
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
                    '${widget.details['type'][0]}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            Stack(
              children: [
                Container(
                  child: Positioned(
                    bottom: 0,
                    right: -20,
                    child: Image.asset(
                      'assets/images/pokeball.png',
                      width: 200.0,
                      height: 200.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Container(
                  width: width,
                  height: width * 0.5,
                  child: Align(
                    alignment: Alignment.center,
                    child: CachedNetworkImage(
                      imageUrl: '${widget.details['img']}',
                      width: 200,
                      height: 200,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30))
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Name',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),
                          Expanded(
                              flex: 7,
                              child: Text(
                                widget.details['name'],
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Height',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),
                          Expanded(
                              flex: 7,
                              child: Text(
                                widget.details['height'],
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Weight',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),
                          Expanded(
                              flex: 7,
                              child: Text(
                                widget.details['weight'],
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Spawn Time',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),
                          Expanded(
                              flex: 7,
                              child: Text(
                                widget.details['spawn_time'],
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Weakness',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),
                          Expanded(
                            flex: 7,
                            child: Text(
                              widget.details['weaknesses']?.join(", ") ?? "--",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                          Expanded(
                              flex: 3,
                              child: Text(
                                'Evolution',
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blueGrey
                                ),
                              )
                          ),

                          widget.details['next_evolution'] != null ?
                          Expanded(
                              flex: 7,
                              child: Text(
                                widget.details['next_evolution'].map((e) => e['name'] as String)
                                    .join(', ') ?? "--",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ): Expanded(
                              flex: 7,
                              child: Text(
                                "--",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                              )
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
