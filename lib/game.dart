import "dart:async";
import "dart:math";
import 'package:flutter/material.dart';
import "globals.dart";
import "active.dart";
import "available.dart";

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stupid Clicker Game'),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Color(0xff555555),
              ]),
        ),
        child: Column(
          children: [
            // STEP 3: Make this clickable to earn money
            InkWell(
              onTap: () {
                setState(() {
                  money += countModifier;
                });
                

              },
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: const NetworkImage(
                        "https://people.rit.edu/dxcigm/340/assets/images/coins.png"),
                    fit: BoxFit.cover,
                    onError: (exception, stackTrace) {
                      print(exception);
                    },
                  ),
                ),
              ),
            ),
            Text(
              'Money: \$$money',
              style: TextStyle(fontSize: 30),
            ),
            Text(
              'Modifier: $countModifier',
              style: TextStyle(fontSize: 30),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // STEP 5: Navigate to Active Abilities page
                ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //   context, 
                    //   MaterialPageRoute(
                    //     builder:(context) => ActiveAbilitiesPage(),
                    //   )
                    // );
                    Navigator.pushNamed(context,'/active');

                  },
                  child: const Icon(Icons.list),
                ),
                // STEP 4: Navigate to Store (Available Abilities) page
                ElevatedButton(
                  onPressed: () {

                    // Navigator.push(
                    //   context, 
                    //   MaterialPageRoute(builder:(context) {
                    //     return AvailableAbilitiesPage();
                    //   },)
                    // );
                    Navigator.pushNamed(context,'/available');
                  },
                  child: const Icon(Icons.store),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
