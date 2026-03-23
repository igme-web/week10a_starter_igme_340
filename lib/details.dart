import 'package:flutter/material.dart';
import 'globals.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});


  @override
  Widget build(BuildContext context) {

    // final int index = ModalRoute.of(context)?.settings.arguments as int;
    final Map args = ModalRoute.of(context)?.settings.arguments as Map;

    String abilityName = args['name'];
    int abilityCost = args['cost'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ability Details'),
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
                Color.fromARGB(255, 255, 138, 138),
              ]),
        ),
        child: Column(children: [
          Text(
            "Ability: $abilityName", // STEP 15/17: Display ability name from arguments
            style: const TextStyle(fontSize: 30),
          ),
          Text(
            "Cost: $abilityCost", // STEP 15/17: Display ability cost from arguments
            style: const TextStyle(fontSize: 30),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context,"returned from ability $abilityName");
            }, // STEP 18: Return data when popping
            child: const Text('Go Back with Stuff'),
          ),
        ]),
      ),
    );
  }
}
